import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Int.Interval

/-- The Fibonacci recurrence with initial values at indices zero and one. -/
def PudelkoFibonacciMinimumAtZero.IsBilateralFibonacci (x y : ℤ) (a : ℤ → ℤ) : Prop :=
  a 0 = x ∧ a 1 = y ∧ ∀ k : ℤ, a (k + 2) = a (k + 1) + a k

/-- Index zero attains the global minimum of the absolute values, with ties allowed. -/
def PudelkoFibonacciMinimumAtZero.min0 (x y : ℤ) : Prop :=
  ∀ a : ℤ → ℤ, PudelkoFibonacciMinimumAtZero.IsBilateralFibonacci x y a →
    ∀ k : ℤ, |a 0| ≤ |a k|

/-- Probability under the uniform law on the integer points of the closed square. -/
noncomputable def PudelkoFibonacciMinimumAtZero.boundedMin0Probability (N : ℕ) : ℚ := by
  classical
  exact (((Finset.Icc (-(N : ℤ)) (N : ℤ) ×ˢ
      Finset.Icc (-(N : ℤ)) (N : ℤ)).filter
        fun p : ℤ × ℤ => PudelkoFibonacciMinimumAtZero.min0 p.1 p.2).card : ℚ) /
    (((2 * N + 1 : ℕ) : ℚ) ^ 2)

/-- Pudelko's Conjecture 8 at index zero for the Fibonacci recurrence, with equation (14). -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    |PudelkoFibonacciMinimumAtZero.boundedMin0Probability N - 1 / 4| < ε
