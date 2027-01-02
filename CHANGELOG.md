# Changelog

## [2.8.0](https://github.com/liara-engine/.github/compare/v2.7.0...v2.8.0) (2027-01-02)


### Features

* **workflow:** release an artifact named differently from its repository ([#65](https://github.com/liara-engine/.github/issues/65)) ([1ae6b7e](https://github.com/liara-engine/.github/commit/1ae6b7ee031dbd2712661ebd7ea62bfc557194e3))

## [2.7.0](https://github.com/liara-engine/.github/compare/v2.6.0...v2.7.0) (2027-01-01)


### Features

* **workflow:** fill the vcpkg cache from the default branch ([#63](https://github.com/liara-engine/.github/issues/63)) ([5ac613c](https://github.com/liara-engine/.github/commit/5ac613c15702052bb17d58b39349fcead1149fc5))

## [2.6.0](https://github.com/liara-engine/.github/compare/v2.5.0...v2.6.0) (2027-01-01)


### Features

* **workflow:** refuse a manifest that declares the v1 schema ([#61](https://github.com/liara-engine/.github/issues/61)) ([adb4106](https://github.com/liara-engine/.github/commit/adb4106c88ddc3a7eb038af345ebd2afb5c6bdb6))

## [2.5.0](https://github.com/liara-engine/.github/compare/v2.4.0...v2.5.0) (2026-12-31)


### Features

* **workflow:** run the GPU and display tests on Windows ([#59](https://github.com/liara-engine/.github/issues/59)) ([b1dbbf0](https://github.com/liara-engine/.github/commit/b1dbbf03d5db03f417fb7a13ccdf7ec2256efdc9))

## [2.4.0](https://github.com/liara-engine/.github/compare/v2.3.0...v2.4.0) (2026-12-30)


### Features

* **workflow:** handle pre-releases of a module and of the ABI ([#57](https://github.com/liara-engine/.github/issues/57)) ([485334a](https://github.com/liara-engine/.github/commit/485334a439d3ca89921257ada0a7a4c848164b43))

## [2.3.0](https://github.com/liara-engine/.github/compare/v2.2.1...v2.3.0) (2026-12-30)


### Features

* **workflow:** check the versions of a manifest's artifacts ([#55](https://github.com/liara-engine/.github/issues/55)) ([9a3e5ca](https://github.com/liara-engine/.github/commit/9a3e5ca674aeeee75c166951c79dd210cce53ac5))

## [2.2.1](https://github.com/liara-engine/.github/compare/v2.2.0...v2.2.1) (2026-11-13)


### Bug Fixes

* **deps:** correct installation command for Vulkan validation layers ([d83e0bb](https://github.com/liara-engine/.github/commit/d83e0bbcdf4084a529ec13cd019b88283c2cb952))

## [2.2.0](https://github.com/liara-engine/.github/compare/v2.1.3...v2.2.0) (2026-11-13)


### Features

* **test:** add Vulkan validation layers installation option for testing ([32757fb](https://github.com/liara-engine/.github/commit/32757fb27ff6356f6ec48734053fc358b4d8df14))

## [2.1.3](https://github.com/liara-engine/.github/compare/v2.1.2...v2.1.3) (2026-10-31)


### Bug Fixes

* **deps:** add additional dependencies for SDL3 build ([19ba6ee](https://github.com/liara-engine/.github/commit/19ba6eeb40a4d13d7dd2b8e6605780bfdd26422c))

## [2.1.2](https://github.com/liara-engine/.github/compare/v2.1.1...v2.1.2) (2026-10-31)


### Bug Fixes

* **deps:** add libxi-dev to SDL3 build dependencies ([1a421b2](https://github.com/liara-engine/.github/commit/1a421b230c6d630dc983e6653fbe7aa65636d3fc))

## [2.1.1](https://github.com/liara-engine/.github/compare/v2.1.0...v2.1.1) (2026-10-31)


### Bug Fixes

* **deps:** add libxcursor-dev to SDL3 build dependencies ([36d8e3f](https://github.com/liara-engine/.github/commit/36d8e3f2dc58d4ace3de353e096fbfb91b041ceb))

## [2.1.0](https://github.com/liara-engine/.github/compare/v2.0.7...v2.1.0) (2026-09-28)


### Features

* sibling branches ([#47](https://github.com/liara-engine/.github/issues/47)) ([af81101](https://github.com/liara-engine/.github/commit/af81101abc91f7a3cb202bb9ad2f88df3b7aa677))

## [2.0.7](https://github.com/liara-engine/.github/compare/v2.0.6...v2.0.7) (2026-09-25)


### Bug Fixes

* **abi:** refine private macro exclusion logic for ABI in function headers ([b3d791d](https://github.com/liara-engine/.github/commit/b3d791dfa67c90f64369b6314f70a33d01067ef5))

## [2.0.6](https://github.com/liara-engine/.github/compare/v2.0.5...v2.0.6) (2026-09-25)


### Bug Fixes

* **abi:** exclude private macros from ABI when header ends with _functions.h ([4e05c32](https://github.com/liara-engine/.github/commit/4e05c326033e49dc3ee8855c9fe0a016d63ecf72))
* **action:** update clang version to 20 in toolchain installation ([4d551a4](https://github.com/liara-engine/.github/commit/4d551a41ddb0a5bd7016ab8f424e8a10349ad2a0))

## [2.0.5](https://github.com/liara-engine/.github/compare/v2.0.4...v2.0.5) (2026-09-19)


### Bug Fixes

* **action:** enhance ABI resolution logic and improve error handling ([5544f93](https://github.com/liara-engine/.github/commit/5544f936ba0bca5a05142de66582521dd9b2d44f))

## [2.0.4](https://github.com/liara-engine/.github/compare/v2.0.3...v2.0.4) (2026-09-02)


### Bug Fixes

* **action:** adjust sparse-checkout to only include tools directory ([f38bad5](https://github.com/liara-engine/.github/commit/f38bad5cab3202a428009af5935e8e5a4d8d7650))

## [2.0.3](https://github.com/liara-engine/.github/compare/v2.0.2...v2.0.3) (2026-09-02)


### Bug Fixes

* **action:** merge content-addressed store into site root during deployment ([cc085d9](https://github.com/liara-engine/.github/commit/cc085d960e6027f96d3d380719a26174b2303b71))

## [2.0.2](https://github.com/liara-engine/.github/compare/v2.0.1...v2.0.2) (2026-09-02)


### Bug Fixes

* **action:** add site-wide search index rebuilding step ([dcf0ebe](https://github.com/liara-engine/.github/commit/dcf0ebe5fb96c5cabb1e7851af8e1eaaee246c90))

## [2.0.1](https://github.com/liara-engine/.github/compare/v2.0.0...v2.0.1) (2026-09-02)


### Bug Fixes

* **action:** update sparse-checkout to include modules-registry.json ([df0e569](https://github.com/liara-engine/.github/commit/df0e569023c7f6e3e0ec8dc539d01edb2cfcf7d7))

## [2.0.0](https://github.com/liara-engine/.github/compare/v1.2.0...v2.0.0) (2026-09-02)


### ⚠ BREAKING CHANGES

* **docs:** move all workflows to the astro/starlight pipeline

### Features

* **docs:** move all workflows to the astro/starlight pipeline ([256d1d1](https://github.com/liara-engine/.github/commit/256d1d19669f0cc28ae11ec885114dc01c1cfd48))

## [1.2.0](https://github.com/liara-engine/.github/compare/v1.1.5...v1.2.0) (2026-09-02)


### Features

* **docs:** streamline documentation publishing workflow and add git-publish script ([e2e3a49](https://github.com/liara-engine/.github/commit/e2e3a490601a85ac45e1e8f4f672d571cd76cb1a))

## [1.1.5](https://github.com/liara-engine/.github/compare/v1.1.4...v1.1.5) (2026-09-01)


### Bug Fixes

* **build:** update cross-language flag for Windows debug configuration ([fad35f0](https://github.com/liara-engine/.github/commit/fad35f0867808d3bf23e7b42f311449cb75f29ed))

## [1.1.4](https://github.com/liara-engine/.github/compare/v1.1.3...v1.1.4) (2026-08-07)


### Bug Fixes

* **build:** add static flags for Liara renderer and core in ABI files ([a6f4bfd](https://github.com/liara-engine/.github/commit/a6f4bfd65a48306013ce0430cd1efc636317e3c2))

## [1.1.3](https://github.com/liara-engine/.github/compare/v1.1.2...v1.1.3) (2026-08-06)


### Bug Fixes

* **reusable-release-artifacts:** update base naming logic for module versions ([46368ab](https://github.com/liara-engine/.github/commit/46368ab0d9fc9087472f7e4fe14cc6310913eb71))

## [1.1.2](https://github.com/liara-engine/.github/compare/v1.1.1...v1.1.2) (2026-08-06)


### Bug Fixes

* **reusable-release-artifacts:** add optional tag_name input for release artifacts ([7e39791](https://github.com/liara-engine/.github/commit/7e39791ca38403401bf05b8300d314f1c5200a44))

## [1.1.1](https://github.com/liara-engine/.github/compare/v1.1.0...v1.1.1) (2026-08-05)


### Bug Fixes

* **reusable-release-artifacts:** Windows configuration handling in build script ([f81a24f](https://github.com/liara-engine/.github/commit/f81a24fb15edbd411ff929f4b0d1fcbfd81c3be3))

## [1.1.0](https://github.com/liara-engine/.github/compare/v1.0.0...v1.1.0) (2026-08-05)


### Features

* **artefacts:** add reusable release artifacts workflow for packaging and publishing binaries ([f82fd8c](https://github.com/liara-engine/.github/commit/f82fd8c03bfe8399ab3fd43b08aab65e145be580))

## [1.0.0](https://github.com/liara-engine/.github/compare/v0.4.1...v1.0.0) (2026-08-05)


### ⚠ BREAKING CHANGES

* **ci:** add new reusable actions for CI and modernize ABI actions ([#24](https://github.com/liara-engine/.github/issues/24))

### Features

* **ci:** add new reusable actions for CI and modernize ABI actions ([#24](https://github.com/liara-engine/.github/issues/24)) ([40b2a0f](https://github.com/liara-engine/.github/commit/40b2a0f2dee9e6b0647bb6d16c97d43a54e65684))

## [0.4.1](https://github.com/liara-engine/.github/compare/v0.4.0...v0.4.1) (2026-07-23)


### Bug Fixes

* **abi:** add support for additional include directories in reusable-abi-interface-rules.yml ([761a489](https://github.com/liara-engine/.github/commit/761a4892a69f4f6e4e15522f538a4ff34ed32138))

## [0.4.0](https://github.com/liara-engine/.github/compare/v0.3.5...v0.4.0) (2026-07-23)


### Features

* **abi:** add support for additional include directories in compilation in reusable-abi-header-portability.yml ([e48ad19](https://github.com/liara-engine/.github/commit/e48ad19edd29a64a5245f53b307f5b65bc8c42a0))
* **abi:** add support for additional include directories in reusable-abi-layout-freeze.yml ([143fd72](https://github.com/liara-engine/.github/commit/143fd720937e03d5b3f3d23c3c4d2286de6e6e17))


### Bug Fixes

* **deploy:** update default output branch from gh-pages to cloudflare-pages ([174b309](https://github.com/liara-engine/.github/commit/174b30924f428e2747377ddf89144e56a70ab6e6))

## [0.3.5](https://github.com/liara-engine/.github/compare/v0.3.4...v0.3.5) (2026-07-18)


### Bug Fixes

* **abi:** include handling for _handle_t suffix in pointer checks ([798c3ee](https://github.com/liara-engine/.github/commit/798c3ee1bdc372f272f8f2d1d257485b20609448))

## [0.3.4](https://github.com/liara-engine/.github/compare/v0.3.3...v0.3.4) (2026-07-17)


### Bug Fixes

* **abi:** skip processing for LIARA_ABI_VERSION_ enum constants in diff ([6bef516](https://github.com/liara-engine/.github/commit/6bef516cedd68da61c2d8ad4b366f59b074d8200))

## [0.3.3](https://github.com/liara-engine/.github/compare/v0.3.2...v0.3.3) (2026-07-17)


### Bug Fixes

* **abi:** skip processing for LIARA_ABI_VERSION_ enums in diff ([b33207c](https://github.com/liara-engine/.github/commit/b33207ce94fa791eebdcbf5278153976f52a63e7))

## [0.3.2](https://github.com/liara-engine/.github/compare/v0.3.1...v0.3.2) (2026-07-17)


### Bug Fixes

* **abi:** exclude LIARA_ABI_VERSION_ macros from snapshot processing ([2fb3932](https://github.com/liara-engine/.github/commit/2fb3932b1c02ba4fb657fc460472d97a68a12465))

## [0.3.1](https://github.com/liara-engine/.github/compare/v0.3.0...v0.3.1) (2026-07-17)


### Bug Fixes

* **abi:** allow exclusion of LIARA_ABI_VERSION_ macros in snapshot ([8d48ee6](https://github.com/liara-engine/.github/commit/8d48ee6c2dbcc2ea42fb93bbac1c1f4d6dea8ccf))

## [0.3.0](https://github.com/liara-engine/.github/compare/v0.2.0...v0.3.0) (2026-07-17)


### Features

* **abi:** ABI CI tools ([#8](https://github.com/liara-engine/.github/issues/8)) ([1fb4e77](https://github.com/liara-engine/.github/commit/1fb4e7761b8cf2764ea6746f72a8c9d5470d2003))


### Bug Fixes

* **docs:** update documentation hub link in README ([bdcc94f](https://github.com/liara-engine/.github/commit/bdcc94f282b62a60b5e2e2cb824185bec1bf627c))

## [0.2.0](https://github.com/liara-engine/.github/compare/v0.1.1...v0.2.0) (2026-07-11)


### Features

* **tags:** add workflows for managing preview tags on pull requests ([a13824b](https://github.com/liara-engine/.github/commit/a13824bd0578adbdabc726fe7d48c920a3e415d3))
* **validate-manifest:** add workflow for validating JSON manifest files ([47002d3](https://github.com/liara-engine/.github/commit/47002d368cc09112b0f38efefb71f8cb1242e44d))


### Bug Fixes

* **cleanup-preview-tags:** add missing checkout step ([53efcb9](https://github.com/liara-engine/.github/commit/53efcb9b37cf2c9e0f2b251538253060fa20177f))
* **commitlint:** rename workflow and update runner version to ubuntu-24.04 ([df66418](https://github.com/liara-engine/.github/commit/df66418a9e1f6e33db98a7dc7bc920535759fb37))
* **preview-tags:** add sticky comment for preview tag creation on pull requests ([5a494a4](https://github.com/liara-engine/.github/commit/5a494a49bb9f68cdf49bda8f713fe4b47b9d6764))
* **preview-tags:** update permissions to allow write access for pull requests ([a32a077](https://github.com/liara-engine/.github/commit/a32a077b532ad603884375e8029576bc9ccbfbb4))

## [0.1.1](https://github.com/liara-engine/.github/compare/v0.1.0...v0.1.1) (2026-06-18)


### Bug Fixes

* **release-please:** update runner version to ubuntu-24.04 and adjust permissions ([feb1840](https://github.com/liara-engine/.github/commit/feb1840a9f3750dcd88b0d5dd1066089f5e2ef6a))
* **release-please:** use the correct name for tag ([0bce758](https://github.com/liara-engine/.github/commit/0bce758d3593b7b29b5a37f76aba4dc5559c9e46))

## [0.1.0](https://github.com/liara-engine/.github/compare/v0.0.9...v0.1.0) (2026-06-18)


### Features

* **clean-ghcr:** refactor workflow to be reusable with input parameters ([397d8ad](https://github.com/liara-engine/.github/commit/397d8adcdba24b3909ed65f81b8260da0dd3de8f))
* **commitlint:** add commitlint configuration and reusable workflow ([7f090f7](https://github.com/liara-engine/.github/commit/7f090f7f4b68c90f2df91f60983785f1f509e703))
* **commitlint:** add commitlint workflow for pull requests and rename release workflow ([185c578](https://github.com/liara-engine/.github/commit/185c578b96733c4f1c3876bdf52c1aead772a947))
* **commitlint:** enhance reusable commitlint workflow with detailed results reporting ([5971dd4](https://github.com/liara-engine/.github/commit/5971dd4e2c15426d0415d6acdc0ce78050d32603))
* **release:** add release-please configuration and workflow ([87fd6e9](https://github.com/liara-engine/.github/commit/87fd6e921c95b895580a7f512ccdd990661b6c6c))
* **workflow:** add scheduled job to clean untagged container images ([6ffb447](https://github.com/liara-engine/.github/commit/6ffb447e9d5ba6a01af30110a20960dad30ce5fd))


### Bug Fixes

* **commitlint:** correct variable name from result to results in reusable commitlint workflow ([9169f2d](https://github.com/liara-engine/.github/commit/9169f2d3433400c2a29bf4d1793886b8df2209b7))
* **commitlint:** update commitlint workflow to use path for comment file ([b2c5cf9](https://github.com/liara-engine/.github/commit/b2c5cf92c074e353d81f0d9de43c387d60f2ce4c))
* **release:** update commitlint workflow reference to reusable-deploy-docs ([ad3eb4a](https://github.com/liara-engine/.github/commit/ad3eb4a5ac488939c887ce45db76f3c2e99a2164))
* **release:** update token reference in release workflow to use ORG_RELEASE_PLEASE_TOKEN ([d6a7b69](https://github.com/liara-engine/.github/commit/d6a7b69a3d99c2e5b3f93d92d7a993bd189f64c0))
* **workflow:** update package listing command in clean-ghcr.yml ([c45b6f5](https://github.com/liara-engine/.github/commit/c45b6f517a04f29dab8af7af1ced2b67025a7378))
