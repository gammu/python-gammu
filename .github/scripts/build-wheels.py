# Copyright (c) 2026 Gammu contributors
#
# /// script
# requires-python = ">=3.11"
# dependencies = ["cibuildwheel==4.3.5"]
# ///

import subprocess  # ruff: ignore[suspicious-subprocess-import]
import sys
from pathlib import Path, PurePosixPath
from zipfile import ZipFile

PLATFORM_TAGS = {
    "macosx": "macosx_11_0",
    "manylinux": "manylinux_2_28",
    "musllinux": "musllinux_1_2",
}


def expected_tags(identifier: str) -> tuple[str, str, str]:
    python_tag, platform = identifier.split("-", 1)
    platform_family, architecture = platform.split("_", 1)
    return python_tag, python_tag, f"{PLATFORM_TAGS[platform_family]}_{architecture}"


def check_wheels(wheelhouse: Path, identifiers: list[str]) -> None:
    missing = {expected_tags(identifier) for identifier in identifiers}
    for wheel in sorted(wheelhouse.glob("*.whl")):
        _, python_tag, abi_tag, platform_tags = wheel.stem.rsplit("-", 3)
        matches = {
            (python_tag, abi_tag, platform_tag)
            for platform_tag in platform_tags.split(".")
        } & missing
        if len(matches) != 1:
            msg = f"Unexpected or duplicate wheel: {wheel.name}"
            raise SystemExit(msg)
        missing.difference_update(matches)

        with ZipFile(wheel) as archive:
            for name in archive.namelist():
                parts = PurePosixPath(name).parts
                if name.endswith(".dylib") or any(
                    part.endswith(".libs") for part in parts[:-1]
                ):
                    msg = f"Unexpected bundled shared library in {wheel.name}: {name}"
                    raise SystemExit(msg)

    if missing:
        missing_tags = ", ".join("-".join(tags) for tags in sorted(missing))
        msg = f"Missing wheels: {missing_tags}"
        raise SystemExit(msg)


def main() -> None:
    wheelhouse = Path("wheelhouse")
    command = [sys.executable, "-m", "cibuildwheel", "--output-dir", str(wheelhouse)]
    identifiers = subprocess.check_output(  # ruff: ignore[subprocess-without-shell-equals-true]
        [*command, "--print-build-identifiers"], text=True
    ).splitlines()
    if not identifiers:
        msg = "cibuildwheel selected no builds"
        raise SystemExit(msg)
    subprocess.run(command, check=True)  # ruff: ignore[subprocess-without-shell-equals-true]
    check_wheels(wheelhouse, identifiers)


if __name__ == "__main__":
    main()
