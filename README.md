# A twisted order obstruction for the five-layer presentation of 12n846

For any positive number of copies and any admissible linking data, there is a character vanishing on the chosen subgroup for which the twisted order is nonzero and admits no norm representative. This is the algebraic obstruction used by [Zhonghan Wang, *The knot 12n846 has infinite topological concordance order*, v1.0.0](https://github.com/Wangzhonghan311/12n846/blob/b2edb84119033402850031dae188caffefce3d32/Wang_12n846_v1.0.0.pdf).

## Statement

[Challenge.lean](Challenge.lean) constructs the integral presentation from twelve crossings, retaining eleven relations on each of five layers. It specifies the twisted boundaries for a common meridian power and the arc generators in all copies. Coefficients lie in the polynomial ring over the 701st cyclotomic field with X and X − 1 inverted.

* `Knot846.chain_identity` proves that each displayed second boundary is a cycle.
* `Knot846.admissible_exists` supplies the layer action, a symmetric nondegenerate invariant pairing and a stable self-annihilating subgroup at every copy count.
* `Knot846.order_obstruction` quantifies over every such choice at a positive copy count. For one annihilating character it supplies a square presentation with nonzero determinant and excludes a norm for **every** determinant representing that order up to units. A norm means a polynomial times its reversed coefficient conjugate, up to a unit of the localization.

The last quantifier makes the obstruction independent of a particular presentation. [Paper.lean](Paper.lean) derives the concordance conclusion under explicit geometric, slicing and concordance hypotheses, including the diagram identification. Those hypotheses are outside the three comparison statements.

## Verification

Use the pinned toolchain and manifest. On a machine with elan installed, run from this directory

~~~sh
lake exe cache get
LEAN_NUM_THREADS=2 lake build Challenge Solution
LEAN_NUM_THREADS=2 lake build Paper
~~~

The independent challenge leaves the three statements open for comparison. [Solution.lean](Solution.lean) imports the proofs and the finite computation. [comparator.json](comparator.json) lists the comparison targets and the three standard axioms. The proof does not import Challenge.

### Finite computation

[Anchors.lean](Anchors.lean) and its imports supply two simple-zero tests and one fixed nonsingularity test. At every nonzero parameter d modulo 701 the proof needs three further specialized matrices to be nonsingular. Their character pairs are (d,0), (0,d) and (d,−3/d), with the first two evaluated at the same point.

Each of 140 row modules checks the three matrices of one orbit representative by kernel reduction. In [Rotation.lean](Rotation.lean), advancing the five layers multiplies the character parameters by 210 and 464 respectively. These are mutual inverses modulo 701. A simultaneous row and column permutation followed by diagonal conjugation moves the wrap factor and preserves the determinant. The resulting equality acts forward on the first and third matrices and backward on the second. Thus a nonsingular triple for d supplies one for 210d.

[Coverage.lean](Coverage.lean) checks each of the 560 transitions and assembles an interval proof covering 1 through 700 inclusive. [FullTable.lean](FullTable.lean) supplies every representative from its row proof. Only nonsingularity is transferred. The implementation makes no assertion about the elimination order on the other matrices. The calculation bounds the character parameter, and the linking and parity arguments in [Knot846](Knot846) apply to every positive number of copies. [Bridge.lean](Bridge.lean) relates the explicit data in the statement to the internal definitions.

The table takes substantial CPU time and memory. Retain the build directory for incremental builds. No compiled modules or external certificate outputs are required as inputs.

## Provenance

The source manuscript is available under CC BY 4.0. The code derives from the [v1.0.0 Lean development](https://github.com/Wangzhonghan311/12n846/tree/b2edb84119033402850031dae188caffefce3d32/lean) under Apache-2.0. This revision replaces the original executable arithmetic step with separate kernel proofs, adapts the paper-level theorem and adds an independent mathematical statement with its proof interface. See [formalization.yaml](formalization.yaml) for authorship, automation and scope.
