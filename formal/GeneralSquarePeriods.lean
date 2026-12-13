import Lean
set_option warningAsError true

namespace GeekToMe

/-- A one-step modular cancellation identity. It remains valid when m = 0. -/
theorem one_add_mod_cancel (m t : Nat) :
    (1 + t) % m = 1 % m ↔ t % m = 0 := by
  omega

/-- The whole infinite family of square congruences is equivalent
to two endpoint tests, at n = 0 and n = 1. No primality or
coprimality assumption on the modulus. -/
theorem square_shift_period_criterion (m k : Nat) :
    (∀ n : Nat, ((n + k) * (n + k)) % m = (n * n) % m) ↔
      (k * k) % m = 0 ∧ (2 * k) % m = 0 := by
  constructor
  · intro h
    have hzero : (k * k) % m = 0 := by simpa using h 0
    have hone : ((1 + k) * (1 + k)) % m = 1 % m := by
      simpa using h 1
    have hpoly : (1 + k) * (1 + k) = 1 + (2 * k + k * k) := by
      simp only [Nat.add_mul, Nat.mul_add]
      omega
    have h1 : (1 + 2 * k) % m = 1 % m := by
      rw [hpoly] at hone
      simpa [Nat.add_mod, hzero] using hone
    exact ⟨hzero, (one_add_mod_cancel m (2 * k)).mp h1⟩
  · rintro ⟨hk, htwo⟩ n
    have hpoly : (n + k) * (n + k) = (n * n + n * (2 * k)) + k * k := by
      simp only [Nat.add_mul, Nat.mul_add]
      have hc : k * n = n * k := Nat.mul_comm k n
      have hd : n * (2 * k) = (n * k) + (n * k) := by
        simp only [Nat.mul_assoc]
        omega
      omega
    rw [hpoly]
    simp [Nat.add_mod, Nat.mul_mod, hk, htwo]

-- Repeat the exact public statement as an independently elaborated check.
example : ∀ m k : Nat,
    (∀ n : Nat, ((n + k) * (n + k)) % m = (n * n) % m) ↔
      (k * k) % m = 0 ∧ (2 * k) % m = 0 :=
  square_shift_period_criterion

end GeekToMe

#check GeekToMe.one_add_mod_cancel
#check GeekToMe.square_shift_period_criterion
#print axioms GeekToMe.one_add_mod_cancel
#print axioms GeekToMe.square_shift_period_criterion
