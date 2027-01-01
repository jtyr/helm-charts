#!/usr/bin/env bats

function setup_file() {
    kubectl apply --filename "$BATS_TEST_DIRNAME/weather.yaml"
    kubectl rollout status deployment/weather --timeout 120s
}

function setup() {
    bats_load_library functest
}

function metrics_contain() {
    service_get pronestheus:http metrics | grep --fixed-strings --line-regexp "$1"
}

@test 'passes the Helm tests' {
    run helmfile --file "$BATS_TEST_DIRNAME/helmfile.yaml" --selector name=pronestheus test
    assert_success
}

@test 'returns metrics of the weather' {
    retry 60 metrics_contain 'nest_weather_up 1'
    metrics_contain 'nest_weather_humidity_percent 88'
}

@test 'reports that the Nest API is not available' {
    metrics_contain 'nest_up 0'
}

@test 'has a ServiceMonitor matching the Service' {
    selector=$(kubectl get servicemonitor pronestheus --output json |
        jq --raw-output '.spec.selector.matchLabels | to_entries | map("\(.key)=\(.value)") | join(",")')

    run kubectl get services --selector "$selector" --output 'jsonpath={.items[*].metadata.name}'

    assert_success
    assert_output 'pronestheus'
}
