#!/usr/bin/env bats

function setup() {
    bats_load_library helm-functest
}

@test 'creates the issuers' {
    run kubectl get clusterissuers --output 'jsonpath={.items[*].metadata.name}'

    assert_success
    assert_output 'letsencrypt-prod letsencrypt-staging'
}

@test 'uses the Cloudflare token for the DNS challenge' {
    run kubectl get clusterissuer letsencrypt-prod \
        --output 'jsonpath={.spec.acme.solvers[0].dns01.cloudflare.apiTokenSecretRef}'

    assert_success
    assert_output '{"key":"api-token","name":"cloudflare-api-token"}'
}

@test 'creates the wildcard certificate' {
    run kubectl get certificate wildcard-tls --namespace traefik \
        --output 'jsonpath={.spec.issuerRef.name} {.spec.secretName} {.spec.dnsNames}'

    assert_success
    assert_output 'letsencrypt-staging wildcard-tls ["*.example.com"]'
}

@test 'has the resources validated by the webhook' {
    run kubectl patch certificate wildcard-tls --namespace traefik \
        --type merge --patch '{"spec": {"duration": "1m"}}'

    assert_failure
    assert_output --partial 'webhook'
}
