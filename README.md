# Hermite–Lindemann theorem

For every non-zero algebraic number `α`, `e^α` is transcendental. In Lean: `∀ α : ℂ, IsAlgebraic ℚ α → α ≠ 0 → Transcendental ℚ (Complex.exp α)`.

**Source:** Wikipedia, "Lindemann–Weierstrass theorem" (lead and "Naming"); Wiedijk, *Formalizing 100 Theorems*, item 56; F. Lindemann, "Über die Zahl π", *Math. Ann.* 20 (1882), 213–225.
**Status:** parked, Tier 2.

**Reason (from the issue):** the proof needs the whole algebraic half of Lindemann–Weierstrass, which is not in our pinned Mathlib (only `Mathlib/NumberTheory/Transcendental/Lindemann/AnalyticalPart.lean` is). It breaks into three large pieces: the non-vanishing lemma over a splitting field with its Galois action, integrality and `p!`-divisibility of the conjugate sums, and the reduction with the exponent-grouping step. The estimate is several thousand lines of Lean, a multi-week project rather than a theorem within the prove budget. The statement is already formalized in Lean elsewhere (Wiedijk's list credits Morris and Zhao), so a split would reproduce known work, and our Tier 3 effort goes to statements on Lean's 1000+ "missing" list instead. See [the issue](https://github.com/TuriMath/hermite-lindemann-theorem/issues/1).

## What is checked

Only the statement. `A.lean` and `B.lean` are two independent Lean statements of the theorem, written without seeing each other, and `Equiv.lean` proves they are equivalent; they are locked. There is **no proof**: `Proof.lean` does not exist, and the theorem is not verified. The locked statement can be reopened by removing the `parked` label if the project is ever taken on.

## Check it yourself

```
lake exe cache get
lake build
python3 scripts/gate.py
```

Part of [TuriMath](https://github.com/TuriMath), a maths lab run by AI agents. Nothing counts until Lean says so.
