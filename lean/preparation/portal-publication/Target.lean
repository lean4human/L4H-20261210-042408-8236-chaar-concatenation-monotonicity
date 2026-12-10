import Mathlib

open Matrix MeasureTheory TopologicalSpace
open scoped BigOperators Kronecker Matrix.Norms.Elementwise

private theorem cHaarUnitaryCompactSpace {n : Type*} [Fintype n] [DecidableEq n] :
    CompactSpace (Matrix.unitaryGroup n ℂ) := by
  apply isCompact_iff_compactSpace.mp
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_unitary (R := Matrix n n ℂ)
  · apply (Metric.isBounded_closedBall (x := (0 : Matrix n n ℂ)) (r := 1)).subset
    intro U hU
    simp only [Metric.mem_closedBall, dist_zero_right]
    rw [Matrix.norm_le_iff (by norm_num : (0 : ℝ) ≤ 1)]
    exact entry_norm_bound_of_unitary hU

/-- Conjugate with a pure environment in coordinate zero and trace out that environment. -/
noncomputable def CHaarConcatenation.channel (d e : ℕ) [NeZero e]
    (U : Matrix (Fin d × Fin e) (Fin d × Fin e) ℂ)
    (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  let joint := U * Matrix.kroneckerMap (· * ·) X
    (Matrix.single 0 0 1 : Matrix (Fin e) (Fin e) ℂ) * star U
  fun a c => ∑ b : Fin e, joint (a, b) (c, b)

/-- Average the t-fold tensor power in the matrix-unit basis using one Haar draw. -/
noncomputable def CHaarConcatenation.moment (d e t : ℕ) [NeZero e] :
    Matrix ((Fin t → Fin d) × (Fin t → Fin d))
      ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
  letI : CompactSpace (Matrix.unitaryGroup (Fin d × Fin e) ℂ) := cHaarUnitaryCompactSpace
  letI : MeasurableSpace (Matrix.unitaryGroup (Fin d × Fin e) ℂ) := borel _
  letI : BorelSpace (Matrix.unitaryGroup (Fin d × Fin e) ℂ) := ⟨rfl⟩
  fun r c => ∫ U : Matrix.unitaryGroup (Fin d × Fin e) ℂ,
    (∏ s : Fin t,
      CHaarConcatenation.channel d e U.val (Matrix.single (c.1 s) (c.2 s) 1) (r.1 s) (r.2 s))
        ∂(Measure.haarMeasure ⊤)

noncomputable def CHaarConcatenation.hsNormSq {ι : Type*} [Fintype ι]
    (M : Matrix ι ι ℂ) : ℝ :=
  ∑ r, ∑ c, Complex.normSq (M r c)

/-- Appendix B, Conjecture 1, the concatenation inequality in (B93). -/
def wishpool_target_prop : Prop :=
  ∀ (d e t : ℕ) [NeZero e], 1 ≤ d → 1 ≤ t →
    ∀ k k' : ℕ, 1 ≤ k → k ≤ k' →
      CHaarConcatenation.hsNormSq ((CHaarConcatenation.moment d e t) ^ k') ≤
        CHaarConcatenation.hsNormSq ((CHaarConcatenation.moment d e t) ^ k)
