import Mathlib

abbrev HardinA233178Array (n : ℕ) := Fin 5 × Fin n → Fin 6

def hardinA233178Rank {n : ℕ} (p : Fin 5 × Fin n) : ℕ :=
  p.1.val * n + p.2.val

/-- The horizontal and two diagonal adjacencies, oriented to the right. -/
def hardinA233178Adjacent {n : ℕ} (p q : Fin 5 × Fin n) : Prop :=
  q.2.val = p.2.val + 1 ∧ p.1.val ≤ q.1.val + 1 ∧ q.1.val ≤ p.1.val + 1

/-- The row-major first-occurrence conditions. -/
def hardinA233178Ordered {n : ℕ} (x : HardinA233178Array n) : Prop :=
  ∀ p, ((x p = 2 ∨ x p = 3 ∨ x p = 4) →
    ∃ q, hardinA233178Rank q < hardinA233178Rank p ∧ x q = 1) ∧
    (x p = 3 → ∃ q, hardinA233178Rank q < hardinA233178Rank p ∧ x q = 2)

def hardinA233178Legal {n : ℕ} (x : HardinA233178Array n) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ x (0, j) = 0) ∧
  (∀ p q, hardinA233178Adjacent p q → x p ≠ x q ∧ (x p).val + (x q).val ≠ 5) ∧
  hardinA233178Ordered x

instance {n : ℕ} (x : HardinA233178Array n) : Decidable (hardinA233178Legal x) := by
  unfold hardinA233178Legal hardinA233178Ordered hardinA233178Adjacent
  infer_instance

def hardinA233178Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun x : HardinA233178Array n => hardinA233178Legal x)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n > 11 →
    (hardinA233178Count n : ℤ) =
      192 * (hardinA233178Count (n - 1) : ℤ) + 31744 * (hardinA233178Count (n - 2) : ℤ) -
      3178496 * (hardinA233178Count (n - 3) : ℤ) - 170917888 * (hardinA233178Count (n - 4) : ℤ) +
      13992198144 * (hardinA233178Count (n - 5) : ℤ) + 99857989632 * (hardinA233178Count (n - 6) : ℤ) -
      17660905521152 * (hardinA233178Count (n - 7) : ℤ) + 211106232532992 * (hardinA233178Count (n - 8) : ℤ) +
      2533274790395904 * (hardinA233178Count (n - 9) : ℤ) - 40532396646334464 * (hardinA233178Count (n - 10) : ℤ)
