"""Archived Pi 5 results for selected packages without a current harness record."""

from pathlib import Path


_ROOT = Path(__file__).resolve().parent.parent

# Each entry pins a full assembly SHA-256 to its implementation directory.
# Values after the digest are median cycles/call, samples per run, calls per
# sample, correctness cases and an optional comparison method. All runs
# used Cortex-A76 CPU 1.
_PI5 = {
    # Historical Pi 5 archive tables in the field packages. For 326-bit Fp2
    # modmul/batch4 the score is the median of five balanced run medians.
    "aarch64/gf/17t2p664m1/fp/modmadd": (
        "dd784436c193da1995616dc9066ddf4273dffcb17afc07c3e438dd1112655b8a",
        578.605, 51, 1_000_000, 2_469_607,
    ),
    "aarch64/gf/17t2p664m1/fp/modmul": (
        "972c22a8262d11a2cab8e706cf8fa666e47bd889dfe2914807e0d9126c288f2b",
        568.718, 51, 1_000_000, 2_458_542,
    ),
    "aarch64/gf/17t2p664m1/fp/modmul_u64": (
        "e8ad37a6cbeef6660fc331af3cf8ed874818b5b39c2b4ad153f6cc8d1f571ea5",
        143.000, 51, 1_000_000, 2_050_482,
    ),
    "aarch64/gf/17t2p664m1/fp/modsqr": (
        "6cf0d9d4f8f9fd639773ac8aad86e7507653d47de30f29e8bffabfc2e372e629",
        567.304, 51, 1_000_000, 2_008_335,
    ),
    "aarch64/gf/17t2p664m1/fp2/modmul/batch4": (
        "13061794297bdad25cb55e48acdfa640896caee758c32767da6c8ba1f43b3fbd",
        6847.815, 51, 1_000_000, 2_458_543,
    ),
    "aarch64/gf/17t2p664m1/fp2/modmul/single": (
        "323ce1dfb57cb7624e009fbb049be19bfc669f6a2f603916e1bb762dc0cb9a3b",
        1698.863, 51, 1_000_000, 2_458_543,
    ),
    "aarch64/gf/17t2p664m1/fp2/montmul/ucano_ucano/single": (
        "be5ba43a91fe4f40aa541055eca890d0c4214f7b4339d6d266c13c34a0147ff1",
        1417.278, 51, 1_000_000, 2_452_939,
    ),
    "aarch64/gf/27t2p500m1/fp/modmadd": (
        "1e3f3f6f49ae9776d7a6c1ffbbb9f38ca0a56a171f4a0c4c062d356475a251b6",
        373.733, 51, 1_000_000, 2_281_871,
    ),
    "aarch64/gf/27t2p500m1/fp/modmul": (
        "6ad22c457f887f3a2096666f630b18dda9acac6c9348f734012096398fb809ba",
        238.856, 51, 1_000_000, 2_314_246,
    ),
    "aarch64/gf/27t2p500m1/fp/modmul_u64": (
        "6ef0e0c8ae124191293d58393c8c153ed7b6bbee9fb82773589eb165cad31e78",
        99.836, 51, 1_000_000, 2_044_474,
    ),
    "aarch64/gf/27t2p500m1/fp/modsqr": (
        "f86c9c13400ca37fac7745477de3294e219667613020ae9449adc1a2fab8320a",
        364.438, 51, 1_000_000, 2_012_659,
    ),
    "aarch64/gf/27t2p500m1/fp2/modmul/batch4": (
        "fec9b3f96c403517f653ef610fea1f8127c4c6b7f596c8eac77212bde7ce8b0a",
        2747.655, 31, 200_000, 2_314_247,
    ),
    "aarch64/gf/27t2p500m1/fp2/modmul/single": (
        "e5d8b0cc8964e61213c2141af50704498d4e986ede1fb91d6d12730d1e564cec",
        708.102, 51, 1_000_000, 2_314_247, "first-candidate",
    ),
    "aarch64/gf/27t2p500m1/fp2/montmul/ucano_ucano/single": (
        "1d82a2c6d542bff74f833a5ba33415eb02de37c5e0cac6e5c8a4fc3f403972a4",
        839.325, 51, 1_000_000, 2_260_403,
    ),
    "aarch64/gf/3t2p324m1/fp/modmadd": (
        "f234d0cd6b3402def4d40a256bddefba7c3fc95e7f234b06e63f7dcec877d1a0",
        157.630, 51, 1_000_000, 2_161_412, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp/modmul": (
        "936176690c33b20515110af12c5c42bea8cea2e95f044ac2304465289a317950",
        158.217, 51, 1_000_000, 2_111_812, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp/modmul_u64": (
        "b7f548999cb5bbb10b1a4d14fed3ddf5cc6bd75822f6574c49831fa89495f496",
        41.025, 51, 1_000_000, 2_023_220, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp/modsqr": (
        "547f8ea8dd9091a6718b69fef7c46148c5eccf18affec28adf364921ab75023e",
        131.148, 51, 1_000_000, 2_001_422, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp2/modmul/batch4": (
        "3b4155442443251bfa1eb78ae298fe5c5225bd5ab1ec82e2bcb73ea381f1db8f",
        1373.118, 31, 200_000, 2_114_578, "balanced-five",
    ),
    "aarch64/gf/3t2p324m1/fp2/modmul/single": (
        "a3cf9ddc882792b715735ca483e64b02bf3a92dbca9912c14b616efd495cce11",
        372.256, 51, 1_000_000, 2_115_493, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp2/montmul/ucano_ucano/single": (
        "5a8274e0215104eae47a6f5d13e2ae8923454a3d6a6fef46e9800a8e5dcfb9ab",
        288.440, 51, 1_000_000, 2_115_497, "bracketed",
    ),
    "aarch64/gf/3t2p324m1/fp2/montmul/ulazy384_ucano/single": (
        "b1dd7a8ce7c25e8aded9e6264bc6aaf918cbfec4d6dbef8052fd122cbb52a5d2",
        372.739, 51, 1_000_000, 2_260_358,
    ),
    # gen-readme-pi5.csv records for the prior harnesses of these five packages.
    "aarch64/gf/17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4": (
        "8b71fb5edbbaab6fa145b3876701e85e10aa79755b001c478b2127143997b95d",
        3723.349, 31, 32_768, 138_161,
    ),
    "aarch64/gf/17t2p664m1/fp2/montmul/ulazy2p_ucano/single": (
        "0b365bb5efbfb2e108ab7fb50aeb950f5386d06b41879cf3aa37b9f1a80d77cb",
        944.935, 31, 32_768, 489_862,
    ),
    "aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4": (
        "774a72ca7e55c076bb8a686da8420ebde35de9886aee7f9949db11a5175f3eeb",
        2222.238, 31, 32_768, 89_863,
    ),
    "aarch64/gf/3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4": (
        "21c85092e4a203a25e95a336b7ba7ed81faea1811402479d59cec2f797ec6d7f",
        989.545, 31, 32_768, 52_415,
    ),
    "aarch64/gf/3t2p324m1/fp2/montmul/ulazy2p_ucano/single": (
        "ef1c39b050bc0ff737a4c7d441a5d5f8e0af387d0b6d75ad24465e7c45e6762a",
        255.016, 31, 32_768, 144_540,
    ),
    # The 768-bit package reported the higher of two standalone run medians.
    "aarch64/mull/768bits": (
        "42cbc21e06284b16ebb01b0b282315933703f25758be67f92d05c80c58494aa1",
        197.141, 51, 1_000_000, 2_592_940,
    ),
}


def archived_measurement(implementation: Path, architecture: str, sha256: str) -> dict | None:
    """Look up an exact archive using an absolute or repository-relative path."""
    if architecture != "cortex-a76":
        return None
    if implementation.is_relative_to(_ROOT):
        implementation = implementation.relative_to(_ROOT)
    row = _PI5.get(implementation.as_posix())
    if row is None or row[0] != sha256:
        return None
    _, median, repetitions, calls, cases, *comparison = row
    record = {
        "median_cycles": median,
        "repetitions": repetitions,
        "calls": calls,
        "correctness_cases": cases,
        "cpu": 1,
    }
    if comparison:
        record["comparison"] = comparison[0]
    return record
