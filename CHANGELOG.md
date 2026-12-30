cookbook-memcached CHANGELOG
===============

## 2.0.5

  - Miguel Negrón
    - [64658e7] Merge pull request #41 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [5028dec] Add the cookbook dependencies and the installed packages to the SBOM

## 2.0.4

  - Miguel Negrón
    - [d4e5c97] Merge pull request #40 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [c0bd05a] Update the pinned actions to their Node 24 versions

## 2.0.3

  - Miguel Negrón
    - [2304cc9] Merge pull request #36 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [f736e85] Pin the CI tools and restrict the workflow token

## 2.0.2

  - Miguel Negrón
    - [d9f7bf3] Merge pull request #35 from redBorder/feature/sbom
  - manegron
    - [d9f7bf3] Generate the SBOM and the vulnerability report of each release

## 2.0.1

  - Miguel Negrón
    - [e88cdc2] Merge pull request #34 from redBorder/improvement/restart_on_failure
  - manegron
    - [e88cdc2] Merge pull request #34 from redBorder/improvement/restart_on_failure
    - [65e7a80] Restart memcached when it dies

## 2.0.0

  - Miguel Negrón
    - [b0a28f8] Merge pull request #33 from redBorder/improvement/#27292_remove_consul
  - manegron
    - [b0a28f8] Merge pull request #33 from redBorder/improvement/#27292_remove_consul
    - [252516a] Remove consul dependencies

## 1.0.10

  - manegron
    - [f37bd6c] Upload cookbook only if opscode-erchef is active

## 1.0.9

  - jnavarrorb
    - [04bdfbe] Remove executable permissions on non-executable files

## 1.0.8

  - nilsver
    - [21d8a16] remove flush cache

## 1.0.7

  - Miguel Negrón
    - [33c4787] Add pre and postun to clean the cookbook
    - [e987e2a] Update README.md
  - Miguel Negrón
    - [e987e2a] Update README.md

## 1.0.6

  - [Miguel Negrón]
    - Refactor by mainly linting

## 1.0.5

- [Miguel Negrón] 
  - Added maxitemsize as option

## 1.0.4

- [Miguel Negrón] 
  - Remove logdir as is not needed
  - Refactor the way we handle options in the service
  - From [davidredborder] change verbosity of log output

## 0.0.2

- [ejimenez] 
  - f7547e Add/remove memcached service

## 0.0.1

- [ejimenez] - Skel creation
