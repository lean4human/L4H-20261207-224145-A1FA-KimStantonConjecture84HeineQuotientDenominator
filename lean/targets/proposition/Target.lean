import Mathlib.RingTheory.Int.Basic
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.RingTheory.PowerSeries.Inverse

/-! Kim and Stanton, arXiv:2105.10096v3, Conjecture 8.4. -/

def wishpool_target_prop : Prop :=
  let R := MvPolynomial (Fin 4) ℤ
  let K := FractionRing R
  let a : K := algebraMap R K (MvPolynomial.X 0)
  let b : K := algebraMap R K (MvPolynomial.X 1)
  let c : K := algebraMap R K (MvPolynomial.X 2)
  let q : K := algebraMap R K (MvPolynomial.X 3)
  -- Finite q-shifted factorial.
  let shiftedFactorial (u v : K) (r : ℕ) : K :=
    (Finset.range r).prod fun j => 1 - u * v ^ j
  -- Standard basic hypergeometric series ₂φ₁ as a formal power series.
  let phi (A B C Q : K) : PowerSeries K :=
    PowerSeries.mk fun r =>
      shiftedFactorial A Q r * shiftedFactorial B Q r /
        (shiftedFactorial C Q r * shiftedFactorial Q Q r)
  let gamma (n : ℕ) : K :=
    PowerSeries.coeff n (phi (a * q) b (c * q) q * (phi a b c q)⁻¹)
  let denominator (n : ℕ) : K :=
    (Finset.range (n + 1)).prod fun k => (1 - c * q ^ k) ^ ((n + 1) / (k + 1))
  ∀ n : ℕ, ∃ P : R,
    gamma n / (1 - c) = algebraMap R K P / denominator n
