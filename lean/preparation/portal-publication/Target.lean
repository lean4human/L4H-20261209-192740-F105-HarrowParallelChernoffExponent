import Mathlib

open Matrix Filter
open scoped BigOperators Topology ComplexOrder MatrixOrder ENNReal

abbrev HarrowParallelChernoff.MatrixMap (A B R : Type*) [Semiring R] :=
  Matrix A A R →ₗ[R] Matrix B B R

/-- The tensor product of two maps on square matrices, with the row and column indices grouped
    by input or output system. -/
noncomputable def HarrowParallelChernoff.kron
    {A B C D R : Type*} [Fintype A] [DecidableEq A] [Fintype B] [Fintype C]
    [Fintype D] [DecidableEq C] [CommSemiring R]
    (M₁ : HarrowParallelChernoff.MatrixMap A B R)
    (M₂ : HarrowParallelChernoff.MatrixMap C D R) :
    HarrowParallelChernoff.MatrixMap (A × C) (B × D) R :=
  let h₁ :=
    (LinearMap.toMatrix
      (Module.Basis.tensorProduct (Matrix.stdBasis R A A) (Matrix.stdBasis R C C))
      (Module.Basis.tensorProduct (Matrix.stdBasis R B B) (Matrix.stdBasis R D D)))
      (TensorProduct.map M₁ M₂);
  let r₁ := Equiv.prodProdProdComm B B D D;
  let r₂ := Equiv.prodProdProdComm A A C C;
  let h₂ := Matrix.reindex r₁ r₂ h₁;
  Matrix.toLin (Matrix.stdBasis R (A × C) (A × C)) (Matrix.stdBasis R (B × D) (B × D)) h₂

open scoped Matrix.Norms.L2Operator in
/-- Trace norm, given by the trace of the positive square root of the Gram matrix. -/
noncomputable def HarrowParallelChernoff.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open MatrixOrder in
  letI : DecidableEq n := Classical.decEq n
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Example 5, with the input factors ordered as A, C. -/
noncomputable def HarrowParallelChernoff.harrowM : HarrowParallelChernoff.MatrixMap (Fin 2 × Fin 2) (Fin 2) ℂ where
  toFun x := fun c d =>
    if c = d then
      (if c = 0 then x (0, 0) (0, 0) + x (1, 0) (1, 0) + x (0, 1) (0, 1) else 0) +
        x (1, 1) (1, 1) / 2
    else 0
  map_add' := by
    intro x y
    ext c d
    change (if c = d then
      (if c = 0 then (x + y) (0, 0) (0, 0) + (x + y) (1, 0) (1, 0) + (x + y) (0, 1) (0, 1) else 0) +
        (x + y) (1, 1) (1, 1) / 2
    else 0) = (if c = d then
      (if c = 0 then x (0, 0) (0, 0) + x (1, 0) (1, 0) + x (0, 1) (0, 1) else 0) +
        x (1, 1) (1, 1) / 2
    else 0) + (if c = d then
      (if c = 0 then y (0, 0) (0, 0) + y (1, 0) (1, 0) + y (0, 1) (0, 1) else 0) +
        y (1, 1) (1, 1) / 2
    else 0)
    simp only [Matrix.add_apply]
    split_ifs <;> ring
  map_smul' := by
    intro r x
    ext c d
    change (if c = d then
      (if c = 0 then
        (r • x) (0, 0) (0, 0) + (r • x) (1, 0) (1, 0) + (r • x) (0, 1) (0, 1) else 0) +
        (r • x) (1, 1) (1, 1) / 2
    else 0) = r * (if c = d then
      (if c = 0 then x (0, 0) (0, 0) + x (1, 0) (1, 0) + x (0, 1) (0, 1) else 0) +
        x (1, 1) (1, 1) / 2
    else 0)
    simp only [Matrix.smul_apply, smul_eq_mul]
    split_ifs <;> ring

/-- The second channel of Example 5, including the off-diagonal A entries. -/
noncomputable def HarrowParallelChernoff.harrowMbar : HarrowParallelChernoff.MatrixMap (Fin 2 × Fin 2) (Fin 2) ℂ where
  toFun x := fun c d =>
    (x (0, 0) (0, 0) + x (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      (x (0, 1) (0, 1) + x (0, 1) (1, 1) + x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      (x (0, 1) (0, 1) - x (0, 1) (1, 1) - x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 4
    else 0)
  map_add' := by
    intro x y
    ext c d
    change (((x + y) (0, 0) (0, 0) + (x + y) (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      ((x + y) (0, 1) (0, 1) + (x + y) (0, 1) (1, 1) + (x + y) (1, 1) (0, 1) + (x +
      y) (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      ((x + y) (0, 1) (0, 1) - (x + y) (0, 1) (1, 1) - (x + y) (1, 1) (0, 1) + (x +
      y) (1, 1) (1, 1)) / 4
    else 0)) = ((x (0, 0) (0, 0) + x (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      (x (0, 1) (0, 1) + x (0, 1) (1, 1) + x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      (x (0, 1) (0, 1) - x (0, 1) (1, 1) - x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 4
    else 0)) + ((y (0, 0) (0, 0) + y (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      (y (0, 1) (0, 1) + y (0, 1) (1, 1) + y (1, 1) (0, 1) + y (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      (y (0, 1) (0, 1) - y (0, 1) (1, 1) - y (1, 1) (0, 1) + y (1, 1) (1, 1)) / 4
    else 0))
    simp only [Matrix.add_apply]
    split_ifs <;> ring
  map_smul' := by
    intro r x
    ext c d
    change (((r • x) (0, 0) (0, 0) + (r • x) (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      ((r • x) (0, 1) (0, 1) + (r • x) (0, 1) (1, 1) + (r • x) (1, 1) (0, 1) +
      (r • x) (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      ((r • x) (0, 1) (0, 1) - (r • x) (0, 1) (1, 1) - (r • x) (1, 1) (0, 1) +
      (r • x) (1, 1) (1, 1)) / 4
    else 0)) = r * ((x (0, 0) (0, 0) + x (1, 0) (1, 0)) / 2 +
    (if c = 1 ∧ d = 1 then
      (x (0, 1) (0, 1) + x (0, 1) (1, 1) + x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 2
    else 0) +
    (if c = d then
      (x (0, 1) (0, 1) - x (0, 1) (1, 1) - x (1, 1) (0, 1) + x (1, 1) (1, 1)) / 4
    else 0))
    simp only [Matrix.smul_apply, smul_eq_mul]
    split_ifs <;> ring

/-- The tensor power specified on all matrix units, including n = 0. -/
noncomputable def HarrowParallelChernoff.tensorPow {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ]
    (φ : HarrowParallelChernoff.MatrixMap ι κ ℂ) (n : ℕ) :
    HarrowParallelChernoff.MatrixMap (Fin n → ι) (Fin n → κ) ℂ where
  toFun x := fun c d => ∑ a, ∑ b, x a b * ∏ k, φ (single (a k) (b k) 1) (c k) (d k)
  map_add' := by
    intro x y
    ext c d
    change (∑ a, ∑ b, (x + y) a b * ∏ k,
      φ (single (a k) (b k) 1) (c k) (d k)) =
      (∑ a, ∑ b, x a b * ∏ k, φ (single (a k) (b k) 1) (c k) (d k)) +
      (∑ a, ∑ b, y a b * ∏ k, φ (single (a k) (b k) 1) (c k) (d k))
    simp only [Matrix.add_apply, add_mul, Finset.sum_add_distrib]
  map_smul' := by
    intro r x
    ext c d
    change (∑ a, ∑ b, (r • x) a b * ∏ k,
      φ (single (a k) (b k) 1) (c k) (d k)) =
      r * (∑ a, ∑ b, x a b * ∏ k, φ (single (a k) (b k) 1) (c k) (d k))
    simp only [Matrix.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]

/-- Stabilization by an input-sized reference, optimized over every density matrix. -/
noncomputable def HarrowParallelChernoff.diamondNorm {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ]
    (φ : HarrowParallelChernoff.MatrixMap ι κ ℂ) : ℝ≥0∞ :=
  sSup {r | ∃ ρ : Matrix (ι × ι) (ι × ι) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧
      r = ENNReal.ofReal (HarrowParallelChernoff.traceNorm
        (HarrowParallelChernoff.kron φ (LinearMap.id : HarrowParallelChernoff.MatrixMap ι ι ℂ) ρ))}

/-- The source's equal-prior parallel discrimination error, in nonnegative extended reals. -/
noncomputable def HarrowParallelChernoff.parallelError (n : ℕ) : ℝ≥0∞ :=
  (1 - HarrowParallelChernoff.diamondNorm
    (HarrowParallelChernoff.tensorPow HarrowParallelChernoff.harrowM n -
      HarrowParallelChernoff.tensorPow HarrowParallelChernoff.harrowMbar n) / 2) / 2

/-- Base-two error exponent; zero error has exponent +infinity at every positive n. -/
noncomputable def HarrowParallelChernoff.exponent (n : ℕ) : EReal :=
  (((n : ℝ) * Real.log 2)⁻¹ : ℝ) * (-ENNReal.log (HarrowParallelChernoff.parallelError n))

/-- Salek–Hayashi–Winter's conjecture in the last paragraph of Example 5. -/
def wishpool_target_prop : Prop :=
  Tendsto HarrowParallelChernoff.exponent atTop (𝓝 (1 : EReal))
