import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Hermite–Lindemann theorem: statement A (Noether)

Source (Wikipedia, "Lindemann–Weierstrass theorem", lead): "Lindemann proved in 1882 that e^α is
transcendental for every non-zero algebraic number α".
-/

namespace TuriMath.HermiteLindemann.A

/-- **Hermite–Lindemann.** Mapping from the source quote to the Lean:

* "for every … number α"      ↦ `∀ α : ℂ` (algebraic numbers live in ℂ; issue note: α ranges over ℂ)
* "algebraic"                 ↦ `IsAlgebraic ℚ α` (algebraic over ℚ, Mathlib's definition)
* "non-zero"                  ↦ `α ≠ 0`
* "e^α"                       ↦ `Complex.exp α`
* "is transcendental"         ↦ `Transcendental ℚ (Complex.exp α)` (Mathlib: `¬ IsAlgebraic ℚ _`)

The π consequence ("thereby establishing…") is commentary and is not part of the statement. -/
def Statement : Prop :=
  ∀ α : ℂ, IsAlgebraic ℚ α → α ≠ 0 → Transcendental ℚ (Complex.exp α)

/-! ## Sanity: the hypotheses can hold together -/

/-- `α = 1` is algebraic over ℚ and non-zero, so the hypotheses are jointly satisfiable. -/
example : ∃ α : ℂ, IsAlgebraic ℚ α ∧ α ≠ 0 :=
  ⟨1, isAlgebraic_one, one_ne_zero⟩

end TuriMath.HermiteLindemann.A
