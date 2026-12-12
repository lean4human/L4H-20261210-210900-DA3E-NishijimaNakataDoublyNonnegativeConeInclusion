-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuadraticForms.ConicGDNN.Result

open D5.S3.QuadraticForms.ConicGDNN

/-- The pinned result's proof uses the same helpers for every spatial dimension. -/
theorem wishpool_solution : wishpool_target_prop := by
  change ∀ (p r : ℕ) (k : Fin r → ℕ), Defs.dnnNN p r k ⊆ Defs.dnnBD (Defs.cone p r k)
  intro p r k Xm hXm
  refine ⟨Duality.posSemidef_of_mem_dnnNN hXm, ?_⟩
  intro s hs
  apply Duality.mulVec_mem_cone hXm
  rw [← Lorentz.dualCone_cone p r k]
  exact hs.1
