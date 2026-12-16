import Mathlib

/-- The product of the first n integers strictly above the offset m. -/
def e451BlockProduct (n m : ℕ) : ℕ :=
  Finset.prod (Finset.Icc 1 n) (fun i => m + i)

/-- The offset starts at or above n and avoids the primes strictly between n and twice n. -/
def e451AdmissibleOffset (n m : ℕ) : Prop :=
  n ≤ m ∧ ∀ p : ℕ, p.Prime → n < p → p < 2 * n → ¬ (p ∣ e451BlockProduct n m)

/-- The admissible offset is least among all admissible offsets. -/
def e451IsLeastOffset (n m : ℕ) : Prop :=
  e451AdmissibleOffset n m ∧ ∀ b : ℕ, e451AdmissibleOffset n b → m ≤ b

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ∃ n₀ : ℕ, 0 < n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      ∃ m : ℕ, e451IsLeastOffset n m ∧ n ^ d < m
