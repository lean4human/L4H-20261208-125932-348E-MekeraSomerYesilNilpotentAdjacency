-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S0.Certificates.Algebra.MekeraNilpotentAdjacencyRefutation

open D5.S0.Certificates.Algebra.BergmanQuestion15Refutation (positivePower)

private theorem mekeraPowerEq {R : Type*} [Mul R] (x : R) (n : ℕ) :
    mekeraPositivePower x n = positivePower x n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [mekeraPositivePower, positivePower, ih]

private theorem mekeraTargetIffPinned :
    wishpool_target_prop ↔ D5.S0.Certificates.Algebra.MekeraNilpotentAdjacencyRefutation.claim := by
  change wishpool_target_prop ↔
    ∀ (R : Type) [NonUnitalRing R],
      (¬ (∀ r s : R, r * s = s * r)) →
      ∀ x y : R, x ≠ y → x ≠ 0 → y ≠ 0 →
        (∃ n : ℕ, positivePower x n = 0) → (∃ n : ℕ, positivePower y n = 0) →
        mekeraArc x y ∨ mekeraArc y x
  simp only [wishpool_target_prop, mekeraNilpotent, mekeraPowerEq]

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => D5.S0.Certificates.Algebra.MekeraNilpotentAdjacencyRefutation.result
    (mekeraTargetIffPinned.mp h)
