# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.2.7] - 2026-12-22

### Changed

- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.2.3` to `1.2.4`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.4)

## [1.2.6] - 2026-12-15

### Changed

- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.2.2` to `1.2.3`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.3)

## [1.2.5] - 2026-12-14

### Changed

- Updated [`nginx/nginx`](https://github.com/nginx/nginx) from [`1.31.10` to `1.31.11`](https://github.com/nginx/nginx/releases/tag/1.31.11)

## [1.2.4] - 2026-12-03

### Changed

- Updated [`nginx/nginx`](https://github.com/nginx/nginx) from [`1.31.6` to `1.31.10`](https://github.com/nginx/nginx/releases/tag/1.31.10)

## [1.2.3] - 2026-12-03

### Fixed

- `ci_image_test.sh` reads the expected Nginx version from `buildah.sh` instead of a
  hard-coded value, so a version bump (such as a Renovate update) is smoke-tested as built
  rather than failing on the old version.

## [1.2.2] - 2026-11-25

### Security

- Bumped `micro-root` base image to `1.2.2` (RHEL 9.9), picking up the fixed `glibc`/`libgcc` packages. The fresh `grep`/`procps-ng`/`sed`/`systemd` package install also pulls current RHEL 9.9 `openssl`/`expat`/`util-linux`/`ca-certificates`/`xz-libs`, clearing the remaining CVEs tracked in ZA-881.

## [1.2.1] - 2026-10-22

### Changed

- Switched the `micro-root` base image Renovate annotation from `gitlab-tags` to `github-tags`
  (`grootan-devops/micro-root`), so Renovate can track new base image releases again.

## [1.2.0] - 2026-10-22

### Changed

- Updated CI library to `1.6.0`
- Moved image test to ci library

## [1.1.1] - 2026-09-23

### Changed

- Use the fully qualified `docker.io/grootantech/micro-root` reference so Buildah does not require interactive short-name resolution.

## [1.1.0] - 2026-09-22

### Changed

- Pinned the GitHub Actions build, verification, and release workflows to `github-ci-library` 1.0.0.

## [1.0.0] - 2026-09-22

### Added

- Initial Nginx 1.31.6 Buildah image based on micro-root 1.5.1.
- GitHub Actions build, smoke-test, security-scan, and release workflows.
