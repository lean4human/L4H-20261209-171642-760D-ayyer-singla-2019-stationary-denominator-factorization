import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.Polynomial.Splits
import Mathlib.Basic.Real.Basic
import Mathlib.FieldTheory.RatFunc.AsPolynomial

open Finset Polynomial

universe u

/-- The transition from `y` to `x` when both ring elements are sampled uniformly. -/
noncomputable def AyyerSinglaDenominator.transition {R : Type u}
    [CommRing R] [Fintype R] [DecidableEq R] (α : ℝ) (y x : R) : ℝ :=
  α * ((univ.filter fun r : R => y + r = x).card : ℝ) / Fintype.card R +
    (1 - α) * ((univ.filter fun r : R => y * r = x).card : ℝ) / Fintype.card R

/-- A probability vector fixed by the transition matrix. -/
def AyyerSinglaDenominator.Stationary {R : Type u}
    [CommRing R] [Fintype R] [DecidableEq R] (α : ℝ) (π : R → ℝ) : Prop :=
  (∀ x, 0 ≤ π x) ∧ (∑ x, π x) = 1 ∧
    ∀ x, π x = ∑ y, π y * AyyerSinglaDenominator.transition α y x

/-- Ayyer–Singla, Section 7, p. 23. The reduced stationary denominator splits over ℚ. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [CommRing R] [Fintype R] [DecidableEq R],
    let embed := algebraMap ℚ[X] (RatFunc ℚ)
    ∃ (D : ℚ[X]) (N : R → ℚ[X]),
      (∀ α : ℝ, 0 < α → 0 < eval₂ (Rat.castHom ℝ) α D) ∧
      (∀ α : ℝ, 0 < α → α ≤ 1 → ∃! π : R → ℝ, AyyerSinglaDenominator.Stationary α π) ∧
      (∀ (α : ℝ) (π : R → ℝ), 0 < α → α ≤ 1 → AyyerSinglaDenominator.Stationary α π →
        ∀ x, π x = eval₂ (Rat.castHom ℝ) α (N x) / eval₂ (Rat.castHom ℝ) α D) ∧
      (univ.lcm fun x => (embed (N x) / embed D).denom).Splits
