"""Write the experiment's Lean modules into an empty directory for a pristine upstream src overlay."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
LEAN = HERE.parent
FAMILY = "Formalism/SharpRestriction/GenusPolyhedralBounds/RelativeIndexClassSets/TheoremZeroBundledOfLift.lean"
GEO = "Development/AutomorphicArithmetic/ThetaCorrespondence/ThetaPairLifts/ThirdPlaceSeries/GeoStOfPageSt.lean"


PINNED_SHA256 = {
    FAMILY: "1c46d19f2be248b613317d873e0320c6ac6b168f789a92101be0da2e446fc453",
    GEO: "9f0ae946b13c701229033cf9b659d93826f187287bd44b8b45c85229ac181f89",
}


def prepare(upstream, output, family_only, place_minors=False):
    output.mkdir(parents=True, exist_ok=True)
    if any(output.iterdir()):
        raise ValueError("Choose an empty output directory.")
    source_dir = output / "src"
    source_dir.mkdir()
    modules = ["FamilyExcessAdd", "ThetaScalar", "ThetaFamilyLengthInputs", "ThetaFamilyProducer", "ThetaFamilyComparison"]
    if not family_only:
        modules += ["ThetaDepthPairs", "ScalarDepth", "ScalarAmbient", "ScalarCompletion", "ScalarRamification",
                    "ScalarPassage", "ThetaDepth", "ThetaCoordinates", "ThetaRowInput", "ThetaFamilyRow",
                    "ThetaChosenInputs", "ThetaRunSelectors", "ThetaRowBound", "ThetaRunRows", "ThetaTieParameters",
                    "ThetaTieRows", "ThetaHypRows", "ThetaRowPackages", "ThetaPairAssembly", "ThetaProjectorAtTies"]
    if place_minors:
        modules += ["MinorLength", "ThetaMinorBounds", "MinorRunSelectors"]
    roots = ([LEAN / "minors"] if place_minors else []) + [HERE, LEAN, LEAN / "candidates"]
    for name in modules:
        filename = name + ".lean"
        source = next(p for root in roots if (p := root / filename).is_file())
        text = source.read_text()
        if name in ("ThetaScalar", "ScalarCompletion"):
            text = "import FamilyExcessAdd\n" + text
        if name == "ThetaFamilyProducer":
            text = text.replace(FAMILY[:-5].replace("/", "."), "ThetaFamilyLengthInputs")
            for lemma in ("lenBase_all", "lenPoleL_all"):
                text = text.replace(lemma, "family_" + lemma)
        if name == "ScalarRamification":
            text = "import ThetaDepthPairs\n" + text.replace("LatticeIndexBoundAtPairs O true", "DepthPairs O")
        if name == "ScalarPassage":
            text = text.split("variable {Bs :", 1)[0] + "end ScalarPassage\n"
        (source_dir / filename).write_text(text)
    patches = [(FAMILY, "family-interface.patch")]
    if not family_only:
        patches.append((GEO, "geometric-interface.patch"))
    for module, patch in patches:
        target = source_dir / module
        target.parent.mkdir(parents=True, exist_ok=True)
        original = (upstream / "src" / module).read_bytes()
        if sha256(original).hexdigest() != PINNED_SHA256[module]:
            raise ValueError(f"Upstream source differs from the measured release: {module}")
        target.write_bytes(original)
        subprocess.run(["patch", "-F", "0", "-p1", "-i", str(HERE / patch)], cwd=source_dir, check=True)
    config = (upstream / "lakefile.toml").read_text()
    (output / "lakefile.toml").write_text(
        config.rstrip() + '\n\n[[lean_lib]]\nname = "ThetaRowExperiment"\nroots = ' + json.dumps(modules) + '\n'
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("upstream", type=Path)
    cli.add_argument("output", type=Path)
    mode = cli.add_mutually_exclusive_group()
    mode.add_argument("--family-only", action="store_true")
    mode.add_argument("--place-minors", action="store_true")
    args = cli.parse_args()
    prepare(args.upstream, args.output, args.family_only, args.place_minors)
