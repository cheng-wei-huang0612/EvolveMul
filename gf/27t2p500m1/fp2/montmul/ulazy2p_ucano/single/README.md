# fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[16],
    const uint64_t a[16],
    const uint64_t b[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__9.opt.02998e12d1ab9327.s`](opt/__9.opt.02998e12d1ab9327.s) | **564.988** |
| Apple M4 P-core | [`__25.opt.089be702c60e6075.s`](opt/__25.opt.089be702c60e6075.s) | **159.991** |
| Apple M4 E-core | [`__23.opt.188b4d9380c6b47f.s`](opt/__23.opt.188b4d9380c6b47f.s) | **299.115** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.e3837eed088d7eea.s`](opt/__0.opt.e3837eed088d7eea.s) | 843.511 | 309.930942 | 660.631 |
| [`__0.opt.655a78513a769fb9.s`](opt/__0.opt.655a78513a769fb9.s) | — | 308.867987 | 673.552 |
| [`__1.opt.7fc2ca3ddd63f2a6.s`](opt/__1.opt.7fc2ca3ddd63f2a6.s) | 776.705 | 281.017299 | 598.103 |
| [`__1.opt.479b4fe30ec9fab6.s`](opt/__1.opt.479b4fe30ec9fab6.s) | — | 278.235234 | 602.971 |
| [`__2.opt.92ab2bf5843eb8e7.s`](opt/__2.opt.92ab2bf5843eb8e7.s) | 653.301 | 207.752027 | 398.397 |
| [`__2.opt.37a97fe564fa5b2f.s`](opt/__2.opt.37a97fe564fa5b2f.s) | — | 206.857383 | 405.887 |
| [`__3.opt.3a973fed60a8a208.s`](opt/__3.opt.3a973fed60a8a208.s) | — | 197.027849 | 353.392 |
| [`__3.opt.6cd00e03b9dd5fa4.s`](opt/__3.opt.6cd00e03b9dd5fa4.s) | 595.411 | 195.792633 | 322.938 |
| [`__3.opt.9257eaf98472af81.s`](opt/__3.opt.9257eaf98472af81.s) | 603.639 | 195.152446 | 331.549 |
| [`__4.opt.a43c785c222c4a9e.s`](opt/__4.opt.a43c785c222c4a9e.s) | 581.060 | 192.969566 | 329.216 |
| [`__4.opt.6ae5960d211e784a.s`](opt/__4.opt.6ae5960d211e784a.s) | 599.597 | 190.964217 | 360.258 |
| [`__4.opt.5a9b9f1ea1c414b8.s`](opt/__4.opt.5a9b9f1ea1c414b8.s) | — | 192.646246 | 349.513 |
| [`__5.opt.d2274467f8b8265c.s`](opt/__5.opt.d2274467f8b8265c.s) | — | 192.948456 | 339.322 |
| [`__5.opt.3cc387a2118af193.s`](opt/__5.opt.3cc387a2118af193.s) | 572.428 | 191.147120 | 337.717 |
| [`__6.opt.32c7c68ac664715e.s`](opt/__6.opt.32c7c68ac664715e.s) | — | 190.103337 | 339.587 |
| [`__6.opt.1903cd9ff3afd3f7.s`](opt/__6.opt.1903cd9ff3afd3f7.s) | 567.647 | 194.009759 | 315.408 |
| [`__7.opt.4b01828376be6810.s`](opt/__7.opt.4b01828376be6810.s) | 569.437 | 194.054264 | 309.502 |
| [`__7.opt.7b8db5a2c7ae0f8d.s`](opt/__7.opt.7b8db5a2c7ae0f8d.s) | — | 189.680283 | 338.421 |
| [`__8.opt.9ad3c5d867c3a8fa.s`](opt/__8.opt.9ad3c5d867c3a8fa.s) | — | 903.119741 | 1251.731 |
| [`__8.opt.70b0f49d74e3cd69.s`](opt/__8.opt.70b0f49d74e3cd69.s) | 573.191 | 904.762684 | 1257.517 |
| [`__9.opt.02998e12d1ab9327.s`](opt/__9.opt.02998e12d1ab9327.s) | 564.988 | 188.888848 | 314.029 |
| [`__9.opt.528542009a802a09.s`](opt/__9.opt.528542009a802a09.s) | — | 187.798720 | 337.990 |
| [`__10.opt.5af10da4ac342542.s`](opt/__10.opt.5af10da4ac342542.s) | 587.720 | 223.611270 | 359.678 |
| [`__10.opt.8cfb7db4763b53c6.s`](opt/__10.opt.8cfb7db4763b53c6.s) | — | 223.746042 | 375.563 |
| [`__11.opt.09fb45cccd02b12e.s`](opt/__11.opt.09fb45cccd02b12e.s) | — | 288.977491 | 515.389 |
| [`__11.opt.7137dbf31d02e085.s`](opt/__11.opt.7137dbf31d02e085.s) | 743.903 | 286.934908 | 449.806 |
| [`__12.opt.e026a05970c253e7.s`](opt/__12.opt.e026a05970c253e7.s) | — | 313.144218 | 527.865 |
| [`__12.opt.e246afc7760f5253.s`](opt/__12.opt.e246afc7760f5253.s) | 705.964 | 306.018207 | 483.305 |
| [`__13.opt.d43fef7f8a0c36da.s`](opt/__13.opt.d43fef7f8a0c36da.s) | 890.497 | 300.144020 | 492.361 |
| [`__13.opt.3baea3ae59017bfe.s`](opt/__13.opt.3baea3ae59017bfe.s) | — | 303.082248 | 537.722 |
| [`__14.opt.aa673f55cb2aef91.s`](opt/__14.opt.aa673f55cb2aef91.s) | 660.361 | 247.602183 | 371.136 |
| [`__14.opt.85c3b0219c3faf57.s`](opt/__14.opt.85c3b0219c3faf57.s) | — | 248.487932 | 382.192 |
| [`__15.opt.79cfd0c3fbcde173.s`](opt/__15.opt.79cfd0c3fbcde173.s) | 623.428 | 212.753546 | 329.647 |
| [`__15.opt.34012f98eee5c04d.s`](opt/__15.opt.34012f98eee5c04d.s) | — | 213.532819 | 336.866 |
| [`__16.opt.89627a0bee3ba8d0.s`](opt/__16.opt.89627a0bee3ba8d0.s) | — | 190.458273 | 344.286 |
| [`__16.opt.10e4fbfb910c714c.s`](opt/__16.opt.10e4fbfb910c714c.s) | 569.879 | 191.853273 | 310.274 |
| [`__17.opt.276288771a4992db.s`](opt/__17.opt.276288771a4992db.s) | — | 229.285521 | 361.373 |
| [`__17.opt.640c6895a882721e.s`](opt/__17.opt.640c6895a882721e.s) | 646.299 | 227.388166 | 353.654 |
| [`__18.opt.02b97294f6354cf8.s`](opt/__18.opt.02b97294f6354cf8.s) | 565.171 | 187.786214 | 309.963 |
| [`__18.opt.2bf901cf9eb8b7a0.s`](opt/__18.opt.2bf901cf9eb8b7a0.s) | — | 187.874236 | 338.817 |
| [`__19.opt.da739b2c47409f3e.s`](opt/__19.opt.da739b2c47409f3e.s) | 565.837 | 186.979737 | 307.960 |
| [`__19.opt.13288257839c6acb.s`](opt/__19.opt.13288257839c6acb.s) | — | 183.047058 | 358.653 |
| [`__19.opt.2c698e57b944faab.s`](opt/__19.opt.2c698e57b944faab.s) | — | 182.687534 | 306.603 |
| [`__20.opt.663e68424447906d.s`](opt/__20.opt.663e68424447906d.s) | — | 178.447927 | 305.202 |
| [`__20.opt.cd9d0a95c62b2b15.s`](opt/__20.opt.cd9d0a95c62b2b15.s) | — | 178.051336 | 305.075 |
| [`__20.opt.470f2f3eeb710cb1.s`](opt/__20.opt.470f2f3eeb710cb1.s) | — | 178.367542 | 357.936 |
| [`__21.opt.1db1a46993b6f203.s`](opt/__21.opt.1db1a46993b6f203.s) | — | 174.141171 | 323.182 |
| [`__21.opt.6ee6259954980c3d.s`](opt/__21.opt.6ee6259954980c3d.s) | — | 175.519580 | 301.932 |
| [`__22.opt.27d7eaa8cf0c3623.s`](opt/__22.opt.27d7eaa8cf0c3623.s) | — | 165.956686 | 316.840 |
| [`__22.opt.923c02659e277bf1.s`](opt/__22.opt.923c02659e277bf1.s) | — | 174.326281 | 352.883 |
| [`__23.opt.d220ab6f99ff3752.s`](opt/__23.opt.d220ab6f99ff3752.s) | — | 164.850016 | 332.779 |
| [`__23.opt.188b4d9380c6b47f.s`](opt/__23.opt.188b4d9380c6b47f.s) | — | 161.731223 | 299.115 |
| [`__24.opt.38234099dd50d85d.s`](opt/__24.opt.38234099dd50d85d.s) | — | 169.169504 | 357.749 |
| [`__24.opt.876b6ee32b4115fc.s`](opt/__24.opt.876b6ee32b4115fc.s) | — | 161.311019 | 318.886 |
| [`__25.opt.089be702c60e6075.s`](opt/__25.opt.089be702c60e6075.s) | — | 159.991 | 321.327 |
