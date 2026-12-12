import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.SpecialFunctions.Sqrt

open Matrix MvPolynomial
open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (p r : ℕ) (k : Fin r → ℕ),
    let ι := Fin p ⊕ (Σ j : Fin r, Option (Fin (k j)))
    let cone : Set (ι → ℝ) :=
      {y | (∀ i, 0 ≤ y (Sum.inl i)) ∧
        ∀ j, Real.sqrt (∑ i : Fin (k j), y (Sum.inr ⟨j, some i⟩) ^ 2) ≤
          y (Sum.inr ⟨j, none⟩)}
    let dualCone : Set (ι → ℝ) := {u | ∀ y ∈ cone, 0 ≤ u ⬝ᵥ y}
    let extremeRays : Set (ι → ℝ) :=
      {s | s ∈ dualCone ∧ s ≠ 0 ∧ ∀ a ∈ dualCone, ∀ b ∈ dualCone, a + b = s →
        ∃ c : ℝ, 0 ≤ c ∧ a = c • s}
    let jsq : ι → MvPolynomial ι ℝ := fun
      | Sum.inl i => X (Sum.inl i) ^ 2
      | Sum.inr ⟨j, none⟩ => ∑ o : Option (Fin (k j)), X (Sum.inr ⟨j, o⟩) ^ 2
      | Sum.inr ⟨j, some i⟩ => 2 * X (Sum.inr ⟨j, none⟩) * X (Sum.inr ⟨j, some i⟩)
    let sos4 : Set (MvPolynomial ι ℝ) :=
      convexHull ℝ {f | ∃ θ : MvPolynomial ι ℝ, θ.IsHomogeneous 2 ∧ f = θ ^ 2}
    let quartic (A : Matrix ι ι ℝ) : MvPolynomial ι ℝ :=
      ∑ a, ∑ b, (C (A a b) : MvPolynomial ι ℝ) * jsq a * jsq b
    let knn0 : Set (Matrix ι ι ℝ) := {A | A.IsSymm ∧ quartic A ∈ sos4}
    let dnnNN : Set (Matrix ι ι ℝ) :=
      {Xm | Xm.IsSymm ∧ ∀ A ∈ knn0, 0 ≤ (Xm * A).trace}
    let dnnBD : Set (Matrix ι ι ℝ) :=
      {Xm | Xm.PosSemidef ∧ ∀ s ∈ extremeRays, Xm *ᵥ s ∈ cone}
    dnnNN ⊆ dnnBD
