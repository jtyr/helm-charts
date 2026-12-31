#!/usr/bin/env bats

function setup_file() {
    helm upgrade --install flux-operator-config "$CHART_DIR" \
        --namespace flux-system \
        --set sync.url=https://git.example.com/test.git
}

function setup() {
    bats_load_library functest

    export DETIK_CLIENT_NAMESPACE='flux-system'
}

@test 'installs the Flux controllers' {
    for name in source-controller kustomize-controller helm-controller; do
        run try "at most 60 times every 2s to get deployments named '^$name$' and verify that '.status.readyReplicas' is '1'"
        assert_success
    done
}

@test 'configures the synchronization' {
    run retry 60 kubectl get gitrepository flux-system --namespace flux-system \
        --output 'jsonpath={.spec.url} {.spec.ref.name} {.spec.secretRef.name}'

    assert_success
    assert_output 'https://git.example.com/test.git refs/heads/main flux-system'
}

@test 'enables the decryption by SOPS' {
    run retry 60 kubectl get kustomization flux-system --namespace flux-system \
        --output 'jsonpath={.spec.path} {.spec.decryption.provider} {.spec.decryption.secretRef.name}'

    assert_success
    assert_output 'gitops sops sops-age'
}

@test 'gives access to the admins' {
    for verb in get reconcile suspend resume; do
        run kubectl auth can-i "$verb" helmreleases.helm.toolkit.fluxcd.io \
            --as test --as-group flux-admins --all-namespaces
        assert_success
    done

    run kubectl auth can-i restart deployments.apps \
        --as test --as-group flux-admins --all-namespaces
    assert_success
}

@test 'does not give full access to the admins' {
    run kubectl auth can-i delete helmreleases.helm.toolkit.fluxcd.io \
        --as test --as-group flux-admins --all-namespaces
    assert_failure

    run kubectl auth can-i update secrets \
        --as test --as-group flux-admins --all-namespaces
    assert_failure
}

@test 'does not give access to other users' {
    run kubectl auth can-i get helmreleases.helm.toolkit.fluxcd.io \
        --as test --all-namespaces
    assert_failure
}
