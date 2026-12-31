#!/usr/bin/env bats

function setup() {
    bats_load_library functest
}

@test 'creates a Bar with the default values' {
    run kubectl get bar test1 --namespace default --output 'jsonpath={.spec.serviceAccount}'

    assert_success
    assert_output 'test-libchart-test'
}

@test 'creates a Bar in another namespace' {
    run kubectl get bar test2 --namespace kube-public --output 'jsonpath={.spec.serviceAccount}'

    assert_success
    assert_output 'my-test2-sa'
}

@test 'labels all resources of the release' {
    run kubectl get bars --all-namespaces --output name \
        --selector 'app.kubernetes.io/name=libchart-test,app.kubernetes.io/instance=test,app.kubernetes.io/managed-by=Helm'

    assert_success
    assert_line --regexp '/test1$'
    assert_line --regexp '/test2$'
}
