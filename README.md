# setup-swift-and-llvm

A GitHub Action that installs the Swift toolchain and the LLVM build used by
[Hylo](https://github.com/hylo-lang) projects, on Linux, macOS and Windows (x64 and arm64).

On Windows, it also installs and selects MSVC 14.44 and Windows SDK 10.0.26100.0, if they are not
already present, because the default Swift toolchain does not work with the versions that the
GitHub-hosted runners select by default:

- MSVC 14.52+ (VS 2026's default) requires Clang 22, but Swift 6.3.2 ships Clang 21 (STL1000).
- Swift's `ucrt.modulemap` targets SDK 10.0.26100.0; with 10.0.22621.0, manifests fail with
  "missing required modules: '_complex', 'ucrt'".

LLVM is installed with [hylo-lang/get-llvm](https://github.com/hylo-lang/get-llvm), and is added
to `PATH` and `PKG_CONFIG_PATH`.

Disclaimer: developed using AI, with careful manual and AI-assisted review.

## Usage

```yaml
- uses: hylo-lang/setup-swift-and-llvm@v1
  with:
    llvm-build-config: MinSizeRel # or Debug
```

Prefer pinning the action to a commit, and let Dependabot keep it up to date:

```yaml
- uses: hylo-lang/setup-swift-and-llvm@<commit> # v1.0.0
```

## Inputs

| Name                 | Required | Default         | Description                                                                         |
|----------------------|----------|-----------------|-------------------------------------------------------------------------------------|
| `llvm-build-config`  | yes      |                 | The configuration of the LLVM build (`MinSizeRel` or `Debug`).                      |
| `swift-version`      | no       | `6.3.2`         | The version of Swift to install.                                                    |
| `llvm-version`       | no       | `23.1.0`        | The version of LLVM to install.                                                     |
| `llvm-build-release` | no       | `llvm-23.1.0-1` | The release of [hylo-lang/llvm-build](https://github.com/hylo-lang/llvm-build) to install LLVM from. |

## Outputs

| Name                        | Description                                                    |
|-----------------------------|----------------------------------------------------------------|
| `llvm-root-directory`       | The root directory of the installed LLVM.                      |
| `llvm-bin-directory`        | The bin directory of the installed LLVM.                       |
| `llvm-lib-directory`        | The lib directory of the installed LLVM.                       |
| `llvm-pkg-config-directory` | The directory containing `llvm.pc` of the installed LLVM.      |
| `llvm-cmake-directory`      | The directory containing `LLVMConfig.cmake` of the installed LLVM. |
| `lld-cmake-directory`       | The directory containing `LLDConfig.cmake` of the installed LLVM.  |

## Testing

[The test workflow](.github/workflows/test.yml) runs the action on every supported runner, for both
LLVM build configurations. It then builds [a package](Tests/CxxInteropSmokeTest) in which Swift
calls, through C++ interop, C++ code that uses LLVM's C and C++ APIs. That checks that the C++
standard library, the selected MSVC and Windows SDK, and LLVM's headers and libraries work together.

## Releasing

Tag the release `vX.Y.Z`, create a GitHub release from it, and move the `vX` tag to the same commit.
