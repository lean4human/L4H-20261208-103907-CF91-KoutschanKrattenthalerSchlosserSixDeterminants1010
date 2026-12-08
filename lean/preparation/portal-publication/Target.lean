import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.LinearAlgebra.Matrix.Block

/-- The generalized binomial coefficient in equation (1.2), with integer lower index. -/
noncomputable def KKS231010.binom (x : ℚ) (p : ℤ) : ℚ :=
  if p < 0 then 0 else Ring.choose x p.toNat

/-- The shifted determinant in Section 10, indexed by 0 ≤ i,j < n. -/
noncomputable def KKS231010.G (α β γ δ : ℤ) (n : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin n =>
    (2 : ℚ) ^ ((i : ℤ) + β) * binom ((i : ℚ) + 4 * (j : ℚ) + γ) (4 * (j : ℤ) + α)
      + binom (-(i : ℚ) + 4 * (j : ℚ) + δ) (4 * (j : ℤ) + α)).det

/-- Conjecture 23, equation (10.10), all five adjacent equalities. -/
def wishpool_target_prop : Prop :=
  open KKS231010 in
  ∀ n : ℕ, 3 ≤ n →
    G 3 0 3 3 n = 2 / 3 * G 0 1 (-2) (-4) (n + 1) ∧
    2 / 3 * G 0 1 (-2) (-4) (n + 1) = -(1 / 672) * G 1 3 (-2) (-8) (n + 1) ∧
    -(1 / 672) * G 1 3 (-2) (-8) (n + 1) = 1 / 63 * G 5 4 3 (-5) n ∧
    1 / 63 * G 5 4 3 (-5) n = 4 / 1002001 * G 6 6 3 (-9) n ∧
    4 / 1002001 * G 6 6 3 (-9) n = -(8 / 5) * G 9 5 8 (-2) (n - 1)
