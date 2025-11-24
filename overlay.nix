final: _: {
  dependencyPropagationExamples =
    let
      inherit (final)
        emptyDirectory
        generateSplicesForMkScope
        lib
        makeScopeWithSplicing'
        stdenv
        ;

      mapCartesianProductToAttrs = f: configs: lib.listToAttrs (lib.mapCartesianProduct f configs);

      offsets = [
        # Build
        "buildBuild"
        "buildHost"
        "buildTarget"
        # Host
        "hostHost"
        "hostTarget"
        # Target
        "targetTarget"
      ];

      offsetToDepArrayName = {
        buildBuild = "depsBuildBuild";
        buildHost = "nativeBuildInputs";
        buildTarget = "depsBuildTarget";
        hostHost = "depsHostHost";
        hostTarget = "buildInputs";
        targetTarget = "depsTargetTarget";
      };

      # offsetToPropagatedDepArrayName = {
      #   buildBuild = "depsBuildBuildPropagated";
      #   buildHost = "propagatedNativeBuildInputs";
      #   buildTarget = "depsBuildTargetPropagated";
      #   hostHost = "depsHostHostPropagated";
      #   hostTarget = "propagatedBuildInputs";
      #   targetTarget = "depsTargetTargetPropagated";
      # };

      offsetToPropagatedDepFile = {
        buildBuild = "propagated-build-build-deps";
        buildHost = "propagated-native-build-inputs";
        buildTarget = "propagated-build-target-deps";
        hostHost = "propagated-host-host-deps";
        hostTarget = "propagated-build-inputs";
        targetTarget = "propagated-target-target-deps";
      };
    in
    makeScopeWithSplicing' {
      otherSplices = generateSplicesForMkScope [ "dependencyPropagationExamples" ];
      f =
        _:
        let
          # NOTE: Cannot use finalExamples.callPackage because the attribute names of finalExamples depend on the name
          # of the hook, which results in infinite recursion.
          sampleHook = final.callPackage ./sampleHook { };

          # Create a package which propagates the hook.
          # TODO: This one sources the hook, which isn't what we want. We want ONLY to propagate the hook.
          # mkHookPropagator =
          #   { hook, propagatedDepArrayName }:
          #   stdenv.mkDerivation {
          #     __structuredAttrs = true;
          #     strictDeps = true;
          #     name = "propagate-${hook.name}-with-${propagatedDepArrayName}";
          #     src = null;
          #     ${propagatedDepArrayName} = [ hook ];
          #   };

          mkHookPropagator =
            { hook, offset }:
            let
              propagatedDepFile = offsetToPropagatedDepFile.${offset};
            in
            stdenv.mkDerivation {
              __structuredAttrs = true;
              strictDeps = true;
              name = "propagate-${hook.name}-with-${propagatedDepFile}";
              src = emptyDirectory;
              postFixup =
                let
                  resolvedHook = lib.getDev hook.__spliced.${offset} or hook;
                in
                ''
                  nixLog "installing ${hook.outPath} (resolved to ${resolvedHook}) to ${propagatedDepFile}"
                  mkdir -p "''${out:?}/nix-support"
                  printWords >>"''${out:?}/nix-support/${propagatedDepFile}" \
                    "${resolvedHook}"
                '';
            };

          # Packages which propagate the hook (propagators)
          hookPropagators =
            mapCartesianProductToAttrs
              (
                args:
                let
                  hookPropagator = mkHookPropagator args;
                in
                {
                  inherit (hookPropagator) name;
                  value = hookPropagator;
                }
              )
              {
                # NOTE: Cannot index through finalExamples because then the attribute names of finalExamples
                # would depend on finalExamples.
                hook = [ sampleHook ];
                offset = offsets;
              };

          # Create a package which uses the propagator.
          mkHookUser =
            { offset, propagator }:
            let
              depArrayName = offsetToDepArrayName.${offset};
            in
            stdenv.mkDerivation {
              __structuredAttrs = true;
              strictDeps = true;
              name = "use-${propagator.name}-in-${depArrayName}";
              src = emptyDirectory;
              ${depArrayName} = [ propagator ];
            };

          # Packages which use the hook propagator.
          hookUsers =
            mapCartesianProductToAttrs
              (
                args:
                let
                  hookUser = mkHookUser args;
                in
                {
                  inherit (hookUser) name;
                  value = hookUser;
                }
              )
              {
                offset = offsets;
                propagator = lib.attrValues hookPropagators;
              };
        in
        {
          inherit sampleHook;
        }
        // hookPropagators
        // hookUsers;
    };
}
