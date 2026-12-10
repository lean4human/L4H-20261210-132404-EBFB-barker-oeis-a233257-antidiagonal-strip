import Mathlib

def hardinA233257Normal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

def hardinA233257Legal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
  (∀ (j : Fin n) (h : j.val + 1 < n),
    (∀ r : Fin 2, A (r, j) ≠ A (r, ⟨j.val + 1, h⟩) ∧
      (A (r, j)).val + (A (r, ⟨j.val + 1, h⟩)).val ≠ 5) ∧
    (A (1, j) ≠ A (0, ⟨j.val + 1, h⟩) ∧
      (A (1, j)).val + (A (0, ⟨j.val + 1, h⟩)).val ≠ 5)) ∧
  hardinA233257Normal A

open scoped Classical in
noncomputable def hardinA233257Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 2 × Fin n → Fin 6 => hardinA233257Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
  ((1 - 4 * X) * (1 - 12 * X) * (PowerSeries.mk fun n => (hardinA233257Count n : ℤ)) =
    X * (3 - 38 * X + 88 * X ^ 2)) ∧
  (∀ n : ℕ, 9 * hardinA233257Count (n + 2) = 2 ^ (2 * n + 1) * (4 * 3 ^ (n + 2) + 9)) ∧
  (∀ n : ℕ, (hardinA233257Count (n + 4) : ℤ) =
    16 * (hardinA233257Count (n + 3) : ℤ) - 48 * (hardinA233257Count (n + 2) : ℤ))
