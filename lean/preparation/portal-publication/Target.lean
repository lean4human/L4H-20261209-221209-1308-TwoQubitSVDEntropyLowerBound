import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- The squared Frobenius norm of a two-qubit coefficient matrix. -/
noncomputable def twoQubitSVDFrobeniusSq (A : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  RCLike.re (Aᴴ * A).trace

/-- The partial trace of the outer product over the second qubit. -/
noncomputable def twoQubitSVDReducedTransition (A B : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  let joint := Matrix.vecMulVec (Function.uncurry A) (star (Function.uncurry B))
  fun i j => ∑ k : Fin 2, joint (i, k) (j, k)

private theorem twoQubitSVDReducedDensity_posSemidef (A : Matrix (Fin 2) (Fin 2) ℂ) :
    (twoQubitSVDReducedTransition A A).PosSemidef := by
  let joint := Matrix.vecMulVec (Function.uncurry A) (star (Function.uncurry A))
  have hJoint : joint.PosSemidef :=
    Matrix.posSemidef_vecMulVec_self_star (Function.uncurry A)
  have hTrace : twoQubitSVDReducedTransition A A =
      ∑ k : Fin 2, joint.submatrix (fun i => (i, k)) (fun i => (i, k)) := by
    ext i j
    simp [twoQubitSVDReducedTransition, joint, Matrix.sum_apply, Matrix.submatrix_apply]
  rw [hTrace]
  exact Matrix.posSemidef_sum _ (fun k _ => hJoint.submatrix (fun i => (i, k)))

/-- Normalize the positive square root of the transition Gram matrix by its trace. -/
noncomputable def twoQubitSVDDensity (T : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  ((CFC.sqrt (Tᴴ * T)).trace.re)⁻¹ • CFC.sqrt (Tᴴ * T)

private theorem twoQubitSVDDensity_posSemidef (T : Matrix (Fin 2) (Fin 2) ℂ) :
    (twoQubitSVDDensity T).PosSemidef :=
  let h := Matrix.nonneg_iff_posSemidef.mp (CFC.sqrt_nonneg (Tᴴ * T))
  h.smul (inv_nonneg.mpr (Complex.nonneg_iff.mp h.trace_nonneg).1)

/-- Spectral von Neumann entropy in natural logarithms. -/
noncomputable def twoQubitSVDEntropy {R : Matrix (Fin 2) (Fin 2) ℂ}
    (h : R.IsHermitian) : ℝ :=
  ∑ i, Real.negMulLog (h.eigenvalues i)

def wishpool_target_prop : Prop :=
  ∀ (A B : Matrix (Fin 2) (Fin 2) ℂ),
    twoQubitSVDFrobeniusSq A = 1 →
    twoQubitSVDFrobeniusSq B = 1 →
    twoQubitSVDReducedTransition A B ≠ 0 →
    min
      (twoQubitSVDEntropy (twoQubitSVDReducedDensity_posSemidef A).isHermitian)
      (twoQubitSVDEntropy (twoQubitSVDReducedDensity_posSemidef B).isHermitian) ≤
      twoQubitSVDEntropy
        (twoQubitSVDDensity_posSemidef (twoQubitSVDReducedTransition A B)).isHermitian
