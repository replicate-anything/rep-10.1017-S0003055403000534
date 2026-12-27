# Fearon & Laitin (2003) — Ethnicity, Insurgency, and Civil War

Folder-backed replication materials for [10.1017/S0003055403000534](https://doi.org/10.1017/S0003055403000534).

## Run

From this study folder. Display uses baked files in `outputs/` (for example `outputs/tab_1.html`):

```r
library(replicateEverything)
run_replication("local", "tab_1", format = TRUE)
```

## Layout

```
replication.yml
data/
code/
outputs/
truth/
tests/substantive/
tests/testthat/
```

The [registry](https://github.com/replicate-anything/registry) holds a lightweight stub at `studies/10.1017S0003055403000534.yml` that points here (no `registry/` materials are stored in this repo).

## Bake display artifacts

From this repository root:

```r
replicateEverything::build_study_outputs(".", install_deps = TRUE)
```

### Stata Table 1

Original Stata code is in `code/mkreptable1.do` (from Fearon & Laitin’s replication archive). The runner `code/tab_1.do` writes `outputs/staging/tab_1_stata.log`; format with:

```r
Rscript scripts/build_stata_artifacts.R
```

`replication.yml` lists both `tab_1` (R) and `tab_1_stata` under `group: tab_1` so Shiny shows R and Stata icons for Table 1.

## Tests

```r
testthat::test_dir("tests/testthat")
```

## Validate, then sync to registry

Contributor validates (optionally baking outputs); a maintainer with a local
registry checkout writes the stub — this repo never holds registry files:

```r
options(replicateEverything.registry_root = "../registry")
replicateEverything::check_and_bake_study(".", build_artifacts = FALSE)
replicateEverything::sync_study_to_registry(".")
```

See `vignette("folder-replication-checklist", package = "replicateEverything")`.

Stata Table 1: `run_replication("local", "tab_1_stata", format = TRUE)`. Maintainer footnote: from a monorepo checkout, set `options(replicateEverything.registry_root = "../registry", replicateEverything.use_sibling_packages = TRUE)` before registry sync.
