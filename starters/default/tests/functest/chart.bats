#!/usr/bin/env bats

function setup_file() {
    kubectl apply --filename "$BATS_TEST_DIRNAME/client.yaml"
    kubectl wait --for condition=Ready pod/allowed-client pod/denied-client --timeout 120s
}

function setup() {
    bats_load_library functest

    RELEASE='<CHARTNAME>'
}

# Send a request to the application from the client.
function request() {
    kubectl exec "$1" -- wget -q -T 3 -O - "http://$RELEASE$2"
}

@test 'runs the Pod' {
    run verify "there is 1 pod named '^$RELEASE-'"
    assert_success

    run verify "'status' is 'running' for pods named '^$RELEASE-'"
    assert_success
}

@test 'passes the Helm tests' {
    run helmfile --file "$BATS_TEST_DIRNAME/helmfile.yaml" --selector "name=$RELEASE" test
    assert_success
}

@test 'answers the requests of the allowed client' {
    # The endpoints and the policy can be applied a moment after the Pod is ready
    retry 30 request allowed-client /healthz
}

@test 'does not answer the requests of the denied client' {
    run request denied-client /healthz

    assert_failure
}

@test 'returns the metrics' {
    run retry 30 request denied-client :9797/metrics

    assert_success
    assert_line --regexp '^go_goroutines '
}

@test 'has a ServiceMonitor matching the Service' {
    selector=$(kubectl get servicemonitor "$RELEASE" --output json |
        jq --raw-output '.spec.selector.matchLabels | to_entries | map("\(.key)=\(.value)") | join(",")')

    run kubectl get services --selector "$selector" --output 'jsonpath={.items[*].metadata.name}'

    assert_success
    assert_output "$RELEASE"
}
