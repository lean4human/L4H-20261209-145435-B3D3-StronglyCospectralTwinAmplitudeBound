import Mathlib

open Matrix Finset
open scoped BigOperators Matrix.Norms.L2Operator

/-- The orthogonal projector onto the full real adjacency eigenspace at `e`. -/
noncomputable def MeagherMonterdeNguyenTwinBound.projector {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (e : ℝ) :
    Matrix (Fin n) (Fin n) ℝ := by
  classical
  let hA := G.isHermitian_adjMatrix ℝ
  exact ∑ i with hA.eigenvalues i = e,
    vecMulVec ⇑(hA.eigenvectorBasis i) ⇑(hA.eigenvectorBasis i)

/-- The adjacency eigenvalue of the difference of the twin coordinate vectors. -/
def MeagherMonterdeNguyenTwinBound.twinEigenvalue {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n) : ℝ :=
  if G.Adj u v then -1 else 0

/-- The distinct eigenvalues in the support of `u` other than the twin eigenvalue. -/
noncomputable def MeagherMonterdeNguyenTwinBound.remainingSupport {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n) : Finset ℝ := by
  classical
  exact (univ.image (G.isHermitian_adjMatrix ℝ).eigenvalues).filter fun e =>
    e ≠ MeagherMonterdeNguyenTwinBound.twinEigenvalue G u v ∧
      0 < MeagherMonterdeNguyenTwinBound.projector G e u u

/-- The projected coordinate vectors agree up to sign in every eigenspace. -/
def MeagherMonterdeNguyenTwinBound.stronglyCospectral {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n) : Prop :=
  ∀ e : ℝ, ∃ c : ℝ, |c| = 1 ∧
    MeagherMonterdeNguyenTwinBound.projector G e *ᵥ Pi.single u 1 =
      c • (MeagherMonterdeNguyenTwinBound.projector G e *ᵥ Pi.single v 1)

/-- The adjacency transition matrix exp(itA) from §1. -/
noncomputable def MeagherMonterdeNguyenTwinBound.walk {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp (t • (Complex.I • G.adjMatrix ℂ))

/-- A relation-dependent bound for sedentary strongly cospectral twins, §9. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n),
    u ≠ v →
    (∀ x, x ≠ u → x ≠ v → (G.Adj x u ↔ G.Adj x v)) →
    MeagherMonterdeNguyenTwinBound.stronglyCospectral G u v →
    let θ := MeagherMonterdeNguyenTwinBound.twinEigenvalue G u v
    let J := ↥(MeagherMonterdeNguyenTwinBound.remainingSupport G u v)
    let a (e : J) := MeagherMonterdeNguyenTwinBound.projector G e u u
    let γ (e : J) := (e : ℝ) - θ
    let U (t : ℝ) := MeagherMonterdeNguyenTwinBound.walk G t
    let oddRelation (ℓ : J → ℤ) := (∑ e, (ℓ e : ℝ) * γ e) = 0 ∧ Odd (∑ e, ℓ e)
    let D (ℓ : J → ℤ) := ∑ e, (ℓ e : ℝ) ^ 2 / a e
    (∀ t : ℝ, U t u u = U t v v) ∧
    ((∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, 0 < t → C ≤ ‖U t u u‖) ↔
      ∃ ℓ, oddRelation ℓ) ∧
    ∀ ℓ, oddRelation ℓ → 0 < D ℓ ∧ ∀ t : ℝ, 2 / D ℓ ≤ ‖U t u u‖
