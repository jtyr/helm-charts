#!/usr/bin/env bats

function setup() {
    bats_load_library helm-functest
}

# Print an HTTPRoute with the given type of the path match.
function http_route() {
    cat << END
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: test
spec:
  parentRefs:
    - name: test
  rules:
    - matches:
        - path:
            type: $1
            value: /
      backendRefs:
        - name: test
          port: 80
END
}

@test 'establishes all CRDs' {
    crds=$(kubectl get crd --output name | grep '\.gateway\.networking\.k8s\.io$')
    [[ $(wc --lines <<< "$crds") -ge 10 ]]

    while read -r crd; do
        kubectl wait --for condition=Established --timeout 60s "$crd"
    done <<< "$crds"
}

@test 'accepts a valid HTTPRoute' {
    run kubectl apply --filename - <<< "$(http_route PathPrefix)"

    assert_success
}

@test 'rejects an invalid HTTPRoute' {
    run kubectl apply --filename - <<< "$(http_route Invalid)"

    assert_failure
    assert_output --partial 'Unsupported value: "Invalid"'
}
