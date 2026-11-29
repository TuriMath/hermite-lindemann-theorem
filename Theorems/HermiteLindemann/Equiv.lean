import Theorems.HermiteLindemann.A
import Theorems.HermiteLindemann.B

/-!
# Hermite–Lindemann: A ↔ B (Euler)

The only difference between the two statements is the meaning of "algebraic": A uses
`IsAlgebraic ℚ`, B uses roots of non-zero `ℤ[X]` polynomials. These agree by clearing denominators
(`IsFractionRing.isAlgebraic_iff`). Each direction takes the other statement as a hypothesis.
-/

namespace TuriMath.HermiteLindemann

/-- B's "root of a non-zero integer polynomial" is exactly `IsAlgebraic ℤ`. -/
theorem isIntRoot_iff (x : ℂ) : B.IsIntRoot x ↔ IsAlgebraic ℚ x := by
  rw [← IsFractionRing.isAlgebraic_iff ℤ ℚ ℂ (x := x)]
  exact Iff.rfl

theorem equiv : A.Statement ↔ B.Statement := by
  constructor
  · intro h α hα hne q hq hroot
    have h1 := h α ((isIntRoot_iff α).1 hα) hne
    exact h1 ((isIntRoot_iff _).1 ⟨q, hq, hroot⟩)
  · intro h α hα hne halg
    obtain ⟨q, hq, hroot⟩ := (isIntRoot_iff _).2 halg
    exact h α ((isIntRoot_iff α).2 hα) hne q hq hroot

end TuriMath.HermiteLindemann
