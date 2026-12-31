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

### Functional tests

Every chart has functional tests in its `tests/functest` directory. They run in
temporary K3d clusters by
[`helm-functest`](https://github.com/jtyr/helm-functest), which describes how to
write them. Only Docker and [Task](https://taskfile.dev/) are required to run
them locally:

```bash
# All suites of a chart
task functest CHART=pronestheus

# Keep the cluster for debugging
task functest CHART=pronestheus -- --keep
```

Use `SUITE=<name>` to run a single suite if the chart has more of them.

## Author

Jiri Tyr
