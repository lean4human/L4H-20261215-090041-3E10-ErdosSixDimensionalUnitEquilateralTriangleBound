import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Finset.Powerset

abbrev ErdosUnitTriangleSpace := EuclideanSpace ℝ (Fin 6)

/-- Count each three-element subset whose three sides all have length one. -/
noncomputable def erdosUnitTriangleCount (P : Finset ErdosUnitTriangleSpace) : ℕ := by
  classical
  exact ((P.powersetCard 3).filter
    (fun T => ∀ a ∈ T, ∀ b ∈ T, a ≠ b → dist a b = 1)).card

/-- The six-dimensional unit-triangle bound proposed by Erdős in 1975. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (P : Finset ErdosUnitTriangleSpace), 0 < n → P.card = 3 * n →
    erdosUnitTriangleCount P ≤ n ^ 3
