import Mathlib.Algebra.Ring.Defs

/-- Index n represents exponent n + 1, so only multiplication is used. -/
def mekeraPositivePower {R : Type*} [Mul R] (x : R) : ℕ → R
  | 0 => x
  | n + 1 => mekeraPositivePower x n * x

def mekeraNilpotent {R : Type*} [Mul R] [Zero R] (x : R) : Prop :=
  ∃ n : ℕ, mekeraPositivePower x n = 0

def mekeraVertex {R : Type*} [Mul R] [Zero R] (x : R) : Prop :=
  x ≠ 0 ∧ ∃ t : R, t ≠ 0 ∧ (x * t = 0 ∨ t * x = 0)

/-- The ordered arc of the annihilator digraph in Definition 4.1. -/
def mekeraArc {R : Type*} [Mul R] [Zero R] (x y : R) : Prop :=
  mekeraVertex x ∧ mekeraVertex y ∧ x ≠ y ∧
    ((∃ t : R, t * (x * y) = 0 ∧ t * x ≠ 0 ∧ t * y ≠ 0) ∨
      (∃ t : R, (x * y) * t = 0 ∧ x * t ≠ 0 ∧ y * t ≠ 0))

def wishpool_target_prop : Prop :=
  ∀ (R : Type) [NonUnitalRing R],
    (¬ (∀ r s : R, r * s = s * r)) →
    ∀ x y : R, x ≠ y → x ≠ 0 → y ≠ 0 →
      mekeraNilpotent x → mekeraNilpotent y → mekeraArc x y ∨ mekeraArc y x
