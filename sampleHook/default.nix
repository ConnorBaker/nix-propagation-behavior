{
  arrayUtilities,
  makeSetupHook,
}:
makeSetupHook {
  name = "sampleHook";
  propagatedBuildInputs = [
    arrayUtilities.getRunpathEntries
  ];
} ./sampleHook.bash
