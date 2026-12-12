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
| Cortex-A76 | [`__9.opt.02998e12d1ab9327.s`](opt/__9.opt.02998e12d1ab9327.s) | **564.547** |
| Apple M4 P-core | [`__25.opt.089be702c60e6075.s`](opt/__25.opt.089be702c60e6075.s) | **160.512** |
| Apple M4 E-core | [`__23.opt.188b4d9380c6b47f.s`](opt/__23.opt.188b4d9380c6b47f.s) | **299.548** |

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.e3837eed088d7eea.s`](opt/__0.opt.e3837eed088d7eea.s) | 843.505 | 311.083 | 667.132 |
| [`__0.opt.655a78513a769fb9.s`](opt/__0.opt.655a78513a769fb9.s) | 882.779 | 310.872 | 683.468 |
| [`__1.opt.7fc2ca3ddd63f2a6.s`](opt/__1.opt.7fc2ca3ddd63f2a6.s) | 776.741 | 284.035 | 600.176 |
| [`__1.opt.479b4fe30ec9fab6.s`](opt/__1.opt.479b4fe30ec9fab6.s) | 789.855 | 280.186 | 603.059 |
| [`__2.opt.92ab2bf5843eb8e7.s`](opt/__2.opt.92ab2bf5843eb8e7.s) | 653.367 | 208.077 | 397.793 |
| [`__2.opt.37a97fe564fa5b2f.s`](opt/__2.opt.37a97fe564fa5b2f.s) | 656.032 | 207.092 | 407.258 |
| [`__3.opt.3a973fed60a8a208.s`](opt/__3.opt.3a973fed60a8a208.s) | 614.781 | 195.209 | 357.806 |
| [`__3.opt.6cd00e03b9dd5fa4.s`](opt/__3.opt.6cd00e03b9dd5fa4.s) | 594.838 | 194.081 | 327.343 |
| [`__3.opt.9257eaf98472af81.s`](opt/__3.opt.9257eaf98472af81.s) | 603.573 | 193.010 | 331.983 |
| [`__4.opt.a43c785c222c4a9e.s`](opt/__4.opt.a43c785c222c4a9e.s) | 580.825 | 194.300 | 329.803 |
| [`__4.opt.6ae5960d211e784a.s`](opt/__4.opt.6ae5960d211e784a.s) | 599.704 | 190.537 | 363.819 |
| [`__4.opt.5a9b9f1ea1c414b8.s`](opt/__4.opt.5a9b9f1ea1c414b8.s) | 614.905 | 192.425 | 350.425 |
| [`__5.opt.d2274467f8b8265c.s`](opt/__5.opt.d2274467f8b8265c.s) | 604.300 | 187.223 | 341.153 |
| [`__5.opt.3cc387a2118af193.s`](opt/__5.opt.3cc387a2118af193.s) | 572.901 | 188.230 | 337.995 |
| [`__6.opt.32c7c68ac664715e.s`](opt/__6.opt.32c7c68ac664715e.s) | 602.942 | 187.334 | 341.262 |
| [`__6.opt.1903cd9ff3afd3f7.s`](opt/__6.opt.1903cd9ff3afd3f7.s) | 568.089 | 187.850 | 315.546 |
| [`__7.opt.4b01828376be6810.s`](opt/__7.opt.4b01828376be6810.s) | 570.340 | 188.345 | 315.811 |
| [`__7.opt.7b8db5a2c7ae0f8d.s`](opt/__7.opt.7b8db5a2c7ae0f8d.s) | 605.209 | 187.216 | 340.894 |
| [`__8.opt.9ad3c5d867c3a8fa.s`](opt/__8.opt.9ad3c5d867c3a8fa.s) | 1,049.107 | 906.622 | 1,264.234 |
| [`__8.opt.70b0f49d74e3cd69.s`](opt/__8.opt.70b0f49d74e3cd69.s) | 1,019.621 | 914.250 | 1,264.545 |
| [`__9.opt.02998e12d1ab9327.s`](opt/__9.opt.02998e12d1ab9327.s) | 564.547 | 188.499 | 313.069 |
| [`__9.opt.528542009a802a09.s`](opt/__9.opt.528542009a802a09.s) | 597.722 | 186.540 | 339.373 |
| [`__10.opt.5af10da4ac342542.s`](opt/__10.opt.5af10da4ac342542.s) | 588.292 | 213.918 | 360.855 |
| [`__10.opt.8cfb7db4763b53c6.s`](opt/__10.opt.8cfb7db4763b53c6.s) | 650.638 | 212.373 | 374.787 |
| [`__11.opt.09fb45cccd02b12e.s`](opt/__11.opt.09fb45cccd02b12e.s) | 801.183 | 288.823 | 514.632 |
| [`__11.opt.7137dbf31d02e085.s`](opt/__11.opt.7137dbf31d02e085.s) | 743.941 | 283.492 | 453.397 |
| [`__12.opt.e026a05970c253e7.s`](opt/__12.opt.e026a05970c253e7.s) | 782.428 | 314.707 | 527.766 |
| [`__12.opt.e246afc7760f5253.s`](opt/__12.opt.e246afc7760f5253.s) | 706.852 | 306.911 | 482.716 |
| [`__13.opt.d43fef7f8a0c36da.s`](opt/__13.opt.d43fef7f8a0c36da.s) | 890.721 | 299.985 | 491.989 |
| [`__13.opt.3baea3ae59017bfe.s`](opt/__13.opt.3baea3ae59017bfe.s) | 985.393 | 303.870 | 540.125 |
| [`__14.opt.aa673f55cb2aef91.s`](opt/__14.opt.aa673f55cb2aef91.s) | 660.430 | 242.123 | 373.103 |
| [`__14.opt.85c3b0219c3faf57.s`](opt/__14.opt.85c3b0219c3faf57.s) | 667.574 | 242.451 | 384.518 |
| [`__15.opt.79cfd0c3fbcde173.s`](opt/__15.opt.79cfd0c3fbcde173.s) | 623.222 | 204.760 | 330.632 |
| [`__15.opt.34012f98eee5c04d.s`](opt/__15.opt.34012f98eee5c04d.s) | 630.011 | 207.676 | 337.541 |
| [`__16.opt.89627a0bee3ba8d0.s`](opt/__16.opt.89627a0bee3ba8d0.s) | 602.033 | 187.883 | 346.528 |
| [`__16.opt.10e4fbfb910c714c.s`](opt/__16.opt.10e4fbfb910c714c.s) | 569.916 | 189.972 | 315.727 |
| [`__17.opt.276288771a4992db.s`](opt/__17.opt.276288771a4992db.s) | 655.420 | 225.602 | 361.580 |
| [`__17.opt.640c6895a882721e.s`](opt/__17.opt.640c6895a882721e.s) | 645.767 | 226.356 | 355.731 |
| [`__18.opt.02b97294f6354cf8.s`](opt/__18.opt.02b97294f6354cf8.s) | 565.785 | 188.328 | 308.431 |
| [`__18.opt.2bf901cf9eb8b7a0.s`](opt/__18.opt.2bf901cf9eb8b7a0.s) | 585.363 | 186.531 | 340.754 |
| [`__19.opt.da739b2c47409f3e.s`](opt/__19.opt.da739b2c47409f3e.s) | 565.936 | 181.512 | 311.131 |
| [`__19.opt.13288257839c6acb.s`](opt/__19.opt.13288257839c6acb.s) | 600.939 | 179.420 | 361.499 |
| [`__19.opt.2c698e57b944faab.s`](opt/__19.opt.2c698e57b944faab.s) | 567.069 | 181.506 | 308.960 |
| [`__20.opt.663e68424447906d.s`](opt/__20.opt.663e68424447906d.s) | 569.449 | 177.306 | 304.546 |
| [`__20.opt.cd9d0a95c62b2b15.s`](opt/__20.opt.cd9d0a95c62b2b15.s) | 565.943 | 177.528 | 304.432 |
| [`__20.opt.470f2f3eeb710cb1.s`](opt/__20.opt.470f2f3eeb710cb1.s) | 597.199 | 176.558 | 358.028 |
| [`__21.opt.1db1a46993b6f203.s`](opt/__21.opt.1db1a46993b6f203.s) | 597.534 | 173.048 | 322.197 |
| [`__21.opt.6ee6259954980c3d.s`](opt/__21.opt.6ee6259954980c3d.s) | 571.125 | 174.571 | 303.982 |
| [`__22.opt.27d7eaa8cf0c3623.s`](opt/__22.opt.27d7eaa8cf0c3623.s) | 639.786 | 163.213 | 319.610 |
| [`__22.opt.923c02659e277bf1.s`](opt/__22.opt.923c02659e277bf1.s) | 701.924 | 170.334 | 354.068 |
| [`__23.opt.d220ab6f99ff3752.s`](opt/__23.opt.d220ab6f99ff3752.s) | 673.715 | 166.481 | 332.957 |
| [`__23.opt.188b4d9380c6b47f.s`](opt/__23.opt.188b4d9380c6b47f.s) | 649.279 | 161.286 | 299.548 |
| [`__24.opt.38234099dd50d85d.s`](opt/__24.opt.38234099dd50d85d.s) | 699.555 | 168.920 | 357.308 |
| [`__24.opt.876b6ee32b4115fc.s`](opt/__24.opt.876b6ee32b4115fc.s) | 650.046 | 162.057 | 319.778 |
| [`__25.opt.089be702c60e6075.s`](opt/__25.opt.089be702c60e6075.s) | 673.251 | 160.512 | 322.360 |
