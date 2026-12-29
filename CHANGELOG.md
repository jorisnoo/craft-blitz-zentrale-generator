# Changelog

All notable changes to this project will be documented in this file.

## [1.0.5] - 2026-12-29

### Fixed

- Origin warming keeps a valid Blitz generator token through the last page of each request, including requests for a single page. Craft deletes a token on its final use, before Blitz reads it, and caps tokens at 255 uses. Each group of up to 250 URLs now has its own one-hour token with one spare use.

## [1.0.4] - 2026-11-19

### Fixed

- Edge warming now submits public URLs, including in `both` mode. Only origin warming receives a Blitz generator token, limited to one hour and the size of its batch.
- Warm URLs retain valid escapes and encode unsupported characters. Unsendable whitespace/control-character URIs are removed from cache storage without dropping the rest of the batch.
- Console progress counts pages accepted for warming. Invalid modes and missing environment settings fail before dispatch.
- The settings form no longer displays the resolved API key and respects read-only configuration. Replace any previously saved literal with an environment reference and rotate the exposed key.

## [1.0.3](https://github.com/jorisnoo/craft-blitz-zentrale-generator/releases/tag/1.0.3) (2026-09-27)

### Bug Fixes

- skip Blitz site URIs that cannot form valid URLs ([2bb0fc7](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/2bb0fc7daae837df81d5b557649a2ccf2d21673d))
## [1.0.2](https://github.com/jorisnoo/craft-blitz-zentrale-generator/releases/tag/1.0.2) (2026-07-14)

### Bug Fixes

- use Blitz generation URLs for cache invalidation on redirects ([d41b54e](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/d41b54e66cd31dc4f3ced877c53e98306726059a))
## [1.0.1](https://github.com/jorisnoo/craft-blitz-zentrale-generator/releases/tag/1.0.1) (2026-07-14)

### Bug Fixes

- fail queue job on Zentrale API errors ([b1a2681](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/b1a2681dd02d4f93e569c758b782cdab0d264e98))

### Chores

- **deps:** bump actions/checkout from 6 to 7 ([cbfec54](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/cbfec540caae338a8a731304f228c4cf34abb76e))

## [1.0.0](https://github.com/jorisnoo/craft-blitz-zentrale-generator/releases/tag/1.0.0) (2026-05-12)

### Code Refactoring

- make generateUrisWithProgress public ([866a608](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/866a608ac6513d05691d52c848e05f6e03eeda07))
- simplify configuration by removing config.php ([ce93f75](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/ce93f759647979ae097628925d92b03ad4e70eb6))
- read Zentrale API URL from ZENTRALE_API_URL env var ([e83bf37](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/e83bf37bcd7e4f766832b4e0c6bafb34bb9a9b77))
- set sensible defaults and simplify Zentrale configuration ([694f72b](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/694f72be3c53dfbc4f260adcf04f1f63f01280bd))
- remove module class and consolidate config loading into generator ([7267ab3](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/7267ab3e8661635205f99d7c74bdeaa62c7c047c))
- convert plugin to standalone module library ([71705f5](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/71705f5e3cd4f7541427b5a38819d8d96945635a))

### Documentation

- add README with installation and configuration guide ([5d92e68](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/5d92e68dbc44ae7357ae8799ce5e8cccd671c204))

### Chores

- add project configuration and GitHub workflows ([eb12843](https://github.com/jorisnoo/craft-blitz-zentrale-generator/commit/eb128432411bc8398fe5a74ca226ea7a5209aa8d))
