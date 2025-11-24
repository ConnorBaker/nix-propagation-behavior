# nix-propagation-behavior

Behavior of a hook propagated by a package (the propagator) when used by a package depending on the propagator (the user).

| __structuredAttrs | strictDeps |    hook    |         propagated by          |      used in      | sourced | hostOffset | targetOffset |
| :---------------: | :--------: | :--------: | :----------------------------: | :---------------: | :-----: | :--------: | :----------: |
|       true        |    true    | sampleHook |  propagated-build-build-deps   |  depsBuildBuild   |  false  |     -      |      -       |
|       true        |    true    | sampleHook |  propagated-build-build-deps   | nativeBuildInputs |  false  |     -      |      -       |
|       true        |    true    | sampleHook |  propagated-build-build-deps   |  depsBuildTarget  |  false  |     -      |      -       |
|       true        |    true    | sampleHook |  propagated-build-build-deps   |   depsHostHost    |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |  propagated-build-build-deps   |    buildInputs    |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |  propagated-build-build-deps   | depsTargetTarget  |  true   |     0      |      0       |
|       true        |    true    | sampleHook | propagated-native-build-inputs |  depsBuildBuild   |  false  |     -      |      -       |
|       true        |    true    | sampleHook | propagated-native-build-inputs | nativeBuildInputs |  false  |     -      |      -       |
|       true        |    true    | sampleHook | propagated-native-build-inputs |  depsBuildTarget  |  false  |     -      |      -       |
|       true        |    true    | sampleHook | propagated-native-build-inputs |   depsHostHost    |  true   |     -1     |      0       |
|       true        |    true    | sampleHook | propagated-native-build-inputs |    buildInputs    |  true   |     -1     |      0       |
|       true        |    true    | sampleHook | propagated-native-build-inputs | depsTargetTarget  |  true   |     0      |      1       |
|       true        |    true    | sampleHook |    propagated-build-target     |  depsBuildBuild   |  false  |     -      |      -       |
|       true        |    true    | sampleHook |    propagated-build-target     | nativeBuildInputs |  false  |     -      |      -       |
|       true        |    true    | sampleHook |    propagated-build-target     |  depsBuildTarget  |  false  |     -      |      -       |
|       true        |    true    | sampleHook |    propagated-build-target     |   depsHostHost    |  true   |     -1     |      0       |
|       true        |    true    | sampleHook |    propagated-build-target     |    buildInputs    |  true   |     -1     |      1       |
|       true        |    true    | sampleHook |    propagated-build-target     | depsTargetTarget  |  true   |     0      |      1       |
|       true        |    true    | sampleHook |   propagated-host-host-deps    |  depsBuildBuild   |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |   propagated-host-host-deps    | nativeBuildInputs |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |   propagated-host-host-deps    |  depsBuildTarget  |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |   propagated-host-host-deps    |   depsHostHost    |  true   |     0      |      0       |
|       true        |    true    | sampleHook |   propagated-host-host-deps    |    buildInputs    |  true   |     0      |      0       |
|       true        |    true    | sampleHook |   propagated-host-host-deps    | depsTargetTarget  |  true   |     1      |      1       |
|       true        |    true    | sampleHook |    propagated-build-inputs     |  depsBuildBuild   |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook |    propagated-build-inputs     | nativeBuildInputs |  true   |     -1     |      0       |
|       true        |    true    | sampleHook |    propagated-build-inputs     |  depsBuildTarget  |  true   |     -1     |      1       |
|       true        |    true    | sampleHook |    propagated-build-inputs     |   depsHostHost    |  true   |     0      |      0       |
|       true        |    true    | sampleHook |    propagated-build-inputs     |    buildInputs    |  true   |     0      |      1       |
|       true        |    true    | sampleHook |    propagated-build-inputs     | depsTargetTarget  |  true   |     1      |      1       |
|       true        |    true    | sampleHook | propagated-target-target-deps  |  depsBuildBuild   |  true   |     -1     |      -1      |
|       true        |    true    | sampleHook | propagated-target-target-deps  | nativeBuildInputs |  true   |     0      |      0       |
|       true        |    true    | sampleHook | propagated-target-target-deps  |  depsBuildTarget  |  true   |     1      |      1       |
|       true        |    true    | sampleHook | propagated-target-target-deps  |   depsHostHost    |  true   |     0      |      0       |
|       true        |    true    | sampleHook | propagated-target-target-deps  |    buildInputs    |  true   |     1      |      1       |
|       true        |    true    | sampleHook | propagated-target-target-deps  | depsTargetTarget  |  true   |     1      |      1       |
