#!/usr/bin/env bats

function setup_file() {
    kubectl apply --filename "$BATS_TEST_DIRNAME/metrics-client.yaml"
    kubectl wait --for condition=Ready pod/metrics-client --timeout 120s
}

function setup() {
    bats_load_library functest
}

function config_contains() {
    kubectl get configmap ksm-config --output 'jsonpath={.data.config\.yaml}' |
        grep --fixed-strings "$1"
}

function config_does_not_contain() {
    local config

    config=$(kubectl get configmap ksm-config --output 'jsonpath={.data}') || return 1

    [[ $config != *"$1"* ]]
}

# Print the HTTP status of the metrics, optionally with a token of the client.
function metrics_status() {
    # shellcheck disable=SC2016
    kubectl exec metrics-client -- sh -c '
        curl --silent --insecure --output /dev/null --write-out "%{http_code}" \
            ${1:+--header "Authorization: Bearer $(cat /var/run/secrets/kubernetes.io/serviceaccount/token)"} \
            https://crsm-operator:8443/metrics' sh "$@"
}

function metrics_are_available() {
    [[ $(metrics_status token) == 200 ]]
}

@test 'passes the Helm tests' {
    run helmfile --file "$BATS_TEST_DIRNAME/helmfile.yaml" --selector name=crsm-operator test
    assert_success
}

@test 'adds the resource into the ConfigMap' {
    kubectl apply --filename "$BATS_TEST_DIRNAME/foo.yaml"

    retry 60 config_contains 'group: myteam.io'
}

@test 'reports the resource as ready' {
    kubectl wait --for condition=Ready customresourcestatemetrics/foo --timeout 60s
}

@test 'removes the resource from the ConfigMap' {
    kubectl delete --filename "$BATS_TEST_DIRNAME/foo.yaml" --timeout 60s

    retry 60 config_does_not_contain 'myteam.io'
}

@test 'returns the metrics only to authorized clients' {
    retry 60 metrics_are_available

    run metrics_status

    assert_success
    assert_output '401'
}

@test 'has a ServiceMonitor matching the Service' {
    selector=$(kubectl get servicemonitor crsm-operator --output json |
        jq --raw-output '.spec.selector.matchLabels | to_entries | map("\(.key)=\(.value)") | join(",")')

    run kubectl get services --selector "$selector" --output 'jsonpath={.items[*].metadata.name}'

    assert_success
    assert_output 'crsm-operator'
}
