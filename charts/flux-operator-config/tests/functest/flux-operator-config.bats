#!/usr/bin/env bats

function setup_file() {
    helm upgrade --install flux-operator-config "$CHART_DIR" \
        --namespace flux-system \
        --set sync.url=https://git.example.com/test.git
}

function setup() {
    bats_load_library helm-functest
}

@test 'installs the Flux controllers' {
    for name in source-controller kustomize-controller helm-controller; do
        retry 120 kubectl get deployment "$name" --namespace flux-system
        wait_rollout "deployment/$name" flux-system 120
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
    run kubectl auth can-i delete helmreleases.helm.toolkit.fluxcd.io \
        --as test --as-group flux-admins --all-namespaces

    assert_success

    run kubectl auth can-i delete helmreleases.helm.toolkit.fluxcd.io \
        --as test --all-namespaces

    assert_failure
}
