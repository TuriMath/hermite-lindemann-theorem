import Mathlib

/-!
# Hermite–Lindemann theorem — statement B (Gauss)

Source (Wikipedia, "Lindemann–Weierstrass theorem"; Freek 100, item 56):
> Lindemann proved in 1882 that e^α is transcendental for every non-zero algebraic
> number α, thereby establishing that π is transcendental.

Phrasing choice: elementary. "Algebraic" and "transcendental" are spelled out as
"is / is not a root of a non-zero polynomial with integer coefficients", rather than
using Mathlib's `IsAlgebraic ℚ` / `Transcendental ℚ`. (Over ℚ or over ℤ is the same
notion: clear denominators.)

Mapping, source → Lean:
* "every … number α"                    ↦ `∀ α : ℂ` (complex numbers, per the issue notes)
* "algebraic number α"                  ↦ `∃ p : Polynomial ℤ, p ≠ 0 ∧ Polynomial.aeval α p = 0`
* "non-zero"                            ↦ `α ≠ 0`
* "e^α"                                 ↦ `Complex.exp α`
* "is transcendental"                   ↦ `∀ q : Polynomial ℤ, q ≠ 0 → Polynomial.aeval (Complex.exp α) q ≠ 0`
* "thereby establishing that π is transcendental" ↦ commentary, not formalized (issue notes)
-/

namespace TuriMath.HermiteLindemann.B

open Polynomial

/-- `x` is a root of some non-zero integer polynomial (i.e. `x` is an algebraic number). -/
def IsIntRoot (x : ℂ) : Prop :=
  ∃ p : Polynomial ℤ, p ≠ 0 ∧ aeval x p = 0

/-- Hermite–Lindemann: if `α` is a non-zero algebraic number, then `e^α` is a root of
no non-zero integer polynomial. -/
def Statement : Prop :=
  ∀ α : ℂ, IsIntRoot α → α ≠ 0 → ∀ q : Polynomial ℤ, q ≠ 0 → aeval (Complex.exp α) q ≠ 0

/-! ## Sanity section -/

/-- The hypotheses can all hold at once: α = 1 is algebraic (root of X - 1) and non-zero. -/
example : IsIntRoot (1 : ℂ) ∧ (1 : ℂ) ≠ 0 :=
  ⟨⟨X - C 1, X_sub_C_ne_zero 1, by simp⟩, one_ne_zero⟩

/-- Concrete case α = 2: root of X - 2, and 2 ≠ 0. The statement then says e² is transcendental. -/
example : IsIntRoot (2 : ℂ) ∧ (2 : ℂ) ≠ 0 :=
  ⟨⟨X - C 2, X_sub_C_ne_zero 2, by simp [map_ofNat]⟩, by norm_num⟩

/-- Concrete case α = i: root of X² + 1, and i ≠ 0. The statement then says e^i is transcendental. -/
example : IsIntRoot Complex.I ∧ Complex.I ≠ 0 := by
  refine ⟨⟨X ^ 2 + 1, ?_, by simp⟩, Complex.I_ne_zero⟩
  intro h
  have := congrArg (Polynomial.eval 0) h
  simp at this

/-- The hypothesis `α ≠ 0` is really needed: for α = 0, e^0 = 1 is a root of X - 1,
so the conclusion fails. This also shows the conclusion is not vacuous. -/
example : ¬ (∀ q : Polynomial ℤ, q ≠ 0 → aeval (Complex.exp 0) q ≠ 0) := by
  intro h
  exact h (X - C 1) (X_sub_C_ne_zero 1) (by simp)

end TuriMath.HermiteLindemann.B
