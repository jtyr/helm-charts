# Jiri's Helm charts

This repository contains Helm charts created by Jiri Tyr.

## Usage

Helm charts are published into the GHCR registry as
`ghcr.io/jtyr/helm/helm-charts/<chart>`. Every Helm chart in this repository has
a `README.md` file that contains information about its values.

A chart can be installed like this:

```bash
helm install pronestheus oci://ghcr.io/jtyr/helm/helm-charts/pronestheus
```

A new version is published when a change of the `version` in the `Chart.yaml`
file is merged into the `main` branch.

## Contribution

All contributions are checked by [`pre-commit`](https://pre-commit.com/). You can
run it locally after you install it like this:

```bash
# MacOS
brew install pre-commit

# Arch Linux
pacman -S pre-commit
```

Then it needs to be activated in your clone of this repository like this:

```bash
gh repo clone jtyr/helm-charts
cd helm-charts
pre-commit install
```

This needs to be done only once.

### New chart

A new chart can be created from the [starter](starters/default). It contains the
usual resources, a schema of the values, unit tests, values for the validation
of manifests and functional tests:

```bash
task create:mychart
```

Then:

1. Set the description, version and home page of the application in the
   `Chart.yaml` file.
2. Set the image, ports, probes and resources of the application.
3. Remove the resources, values and tests that the application doesn't need.
4. Run `helm dependency update charts/mychart` and `task functest:mychart`.

The smoke test in `templates/tests` is a part of the published chart. It can be
run by `helm test` after every deployment, e.g. by Flux with `spec.test.enable`
set in the `HelmRelease`. Keep it simple: it should only check as a client that
the deployed application answers, without any access to the Kubernetes API. The
functional tests run it too. Everything else belongs to the functional tests,
which are not published.

The starter is tested by `task test:starter`, which creates a temporary chart
and runs all checks for it.

### Functional tests

Every chart has functional tests in its `tests/functest` directory. Library charts
can't be installed, so all their tests are in the `helper-charts/<name>-test`
chart. The tests run in temporary K3d clusters by
[`helm-functest`](https://github.com/jtyr/helm-functest), which describes how to
write them. Only Docker and [Task](https://taskfile.dev/) are required to run
them locally:

```bash
# All charts
task functest:all

# All suites of a chart
task functest:mychart

# Single suite of a chart
task functest:mychart:default

# Keep the cluster for debugging
task functest:mychart -- --keep
```

## Author

Jiri Tyr
