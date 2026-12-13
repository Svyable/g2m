import Lean
set_option warningAsError true

namespace GeekToMe

/-- A finite, kernel-checked exhaustive arithmetic lemma for all residues modulo 12.
It is a lemma, not the public theorem: the next statement transfers it to every Nat. -/
private theorem finite_square_mod_twelve :
    ∀ r : Fin 12,
      (r.val * r.val) % 12 = 0 ∨
      (r.val * r.val) % 12 = 1 ∨
      (r.val * r.val) % 12 = 4 ∨
      (r.val * r.val) % 12 = 9 := by
  decide

/-- For every natural number (not just a sample), its square has one of four
residues modulo twelve. -/
theorem square_mod_twelve (n : Nat) :
    (n * n) % 12 = 0 ∨ (n * n) % 12 = 1 ∨
    (n * n) % 12 = 4 ∨ (n * n) % 12 = 9 := by
  have h := finite_square_mod_twelve
    ⟨n % 12, Nat.mod_lt n (by decide)⟩
  simpa only [Nat.mul_mod, Nat.mod_mod] using h

/-- Exact characterization: a natural number is a square residue mod 12
if and only if it is 0, 1, 4, or 9. Every allowed residue is realized. -/
theorem square_mod_twelve_iff (r : Nat) :
    (∃ n : Nat, (n * n) % 12 = r) ↔
      r = 0 ∨ r = 1 ∨ r = 4 ∨ r = 9 := by
  constructor
  · rintro ⟨n, hn⟩
    simpa only [hn] using square_mod_twelve n
  · intro hr
    rcases hr with h | h | h | h
    · subst r
      exact ⟨0, by decide⟩
    · subst r
      exact ⟨1, by decide⟩
    · subst r
      exact ⟨2, by decide⟩
    · subst r
      exact ⟨3, by decide⟩

/-- The picture's twelve-slot square clock has an exact six-step period
for every natural number, not merely the first twelve displayed values. -/
theorem square_mod_twelve_period_six (n : Nat) :
    ((n + 6) * (n + 6)) % 12 = (n * n) % 12 := by
  have h : (n + 6) * (n + 6) = n * n + 12 * (n + 3) := by
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  rw [h]
  simp [Nat.add_mod, Nat.mul_mod]

-- Exact signature checks. None of these weaken the theorem statements.
example : ∀ n : Nat,
    (n * n) % 12 = 0 ∨ (n * n) % 12 = 1 ∨
    (n * n) % 12 = 4 ∨ (n * n) % 12 = 9 :=
  square_mod_twelve
example : ∀ r : Nat,
    (∃ n : Nat, (n * n) % 12 = r) ↔
      r = 0 ∨ r = 1 ∨ r = 4 ∨ r = 9 :=
  square_mod_twelve_iff
example : ∀ n : Nat,
    ((n + 6) * (n + 6)) % 12 = (n * n) % 12 :=
  square_mod_twelve_period_six

end GeekToMe

#check GeekToMe.square_mod_twelve
#check GeekToMe.square_mod_twelve_iff
#check GeekToMe.square_mod_twelve_period_six
#print axioms GeekToMe.square_mod_twelve
#print axioms GeekToMe.square_mod_twelve_iff
#print axioms GeekToMe.square_mod_twelve_period_six
