import Mathlib

private def hardinA240514EqualBit (x y : Bool) : ℕ := if x = y then 1 else 0

private def hardinA240514Horizontal (r : (Fin 3 → Bool)) (j : Fin 3) : ℕ :=
  (if h : 0 < j.val then hardinA240514EqualBit (r ⟨j.val - 1, by omega⟩) (r j) else 0) +
  (if h : j.val + 1 < 3 then hardinA240514EqualBit (r ⟨j.val + 1, h⟩) (r j) else 0)

private def hardinA240514Legal {n : ℕ} (A : Fin n × Fin 3 → Bool) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = false) ∧
  ∀ (i : Fin n) (j : Fin 3),
    hardinA240514Horizontal (fun c => A (i, c)) j +
      (if h : 0 < i.val then
        hardinA240514EqualBit (A (⟨i.val - 1, by omega⟩, j)) (A (i, j)) else 0) +
      (if h : i.val + 1 < n then
        hardinA240514EqualBit (A (⟨i.val + 1, h⟩, j)) (A (i, j)) else 0) ≠ 2

private instance hardinA240514DecidableLegal {n : ℕ} (A : Fin n × Fin 3 → Bool) :
    Decidable (hardinA240514Legal A) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ ∀ _ _, (_ : ℕ) ≠ 2))

private def hardinA240514Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 3 → Bool => hardinA240514Legal A)).card

/-- The recurrence for the number of admissible binary arrays with three columns. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 21 ≤ n →
    (hardinA240514Count n : ℤ) =
      4 * (hardinA240514Count (n - 1) : ℤ) - 3 * (hardinA240514Count (n - 2) : ℤ)
        - 2 * (hardinA240514Count (n - 3) : ℤ) + 2 * (hardinA240514Count (n - 4) : ℤ)
        + 2 * (hardinA240514Count (n - 5) : ℤ) - 7 * (hardinA240514Count (n - 6) : ℤ)
        - 8 * (hardinA240514Count (n - 7) : ℤ) + 15 * (hardinA240514Count (n - 8) : ℤ)
        + 4 * (hardinA240514Count (n - 9) : ℤ) - 8 * (hardinA240514Count (n - 10) : ℤ)
        - 4 * (hardinA240514Count (n - 11) : ℤ) + 15 * (hardinA240514Count (n - 12) : ℤ)
        + 8 * (hardinA240514Count (n - 13) : ℤ) - 7 * (hardinA240514Count (n - 14) : ℤ)
        - 2 * (hardinA240514Count (n - 15) : ℤ) + 2 * (hardinA240514Count (n - 16) : ℤ)
        + 2 * (hardinA240514Count (n - 17) : ℤ) - 3 * (hardinA240514Count (n - 18) : ℤ)
        - 4 * (hardinA240514Count (n - 19) : ℤ) - (hardinA240514Count (n - 20) : ℤ)
