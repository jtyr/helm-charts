#!/usr/bin/env bash

set -euo pipefail

# Run the functional tests of the chart. The repository is mounted to the same
# path as K3d passes the paths to the Docker daemon of the host.
function functest() {
    local socket='/var/run/docker.sock'
    local args=()

    if [[ -n ${SUITE:-} ]]; then
        args+=(--suite "$SUITE")
    fi

    docker run --rm --network host \
        --user "$(id --user):$(stat --format %g "$socket")" \
        --volume "$socket:$socket" \
        --volume "$PWD:$PWD" \
        --workdir "$PWD" \
        --env CI \
        --env GITHUB_ACTIONS \
        "$IMAGE" "${args[@]}" "$@" "charts/$CHART"
}

# Run the functional tests of all charts. A failure doesn't stop the others.
function functest_all() {
    local file
    local failed=()

    for file in charts/*/Chart.yaml; do
        CHART=$(basename "$(dirname "$file")")

        if ! functest --auto "$@"; then
            failed+=("$CHART")
        fi
    done

    if [[ ${#failed[@]} -gt 0 ]]; then
        echo "Failed charts: ${failed[*]}" >&2
        exit 1
    fi
}

function main() {
    local cmd=${1:-}

    case $cmd in
        functest) functest "${@:2}" ;;
        functest-all) functest_all "${@:2}" ;;
        *)
            echo "Usage: $0 {functest|functest-all}" >&2
            exit 1
            ;;
    esac
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
    main "$@"
fi
