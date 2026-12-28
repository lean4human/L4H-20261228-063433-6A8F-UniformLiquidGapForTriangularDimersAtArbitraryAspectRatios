import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Logic.Equiv.Basic

abbrev QDVertex (m n : ℕ) := ZMod m × ZMod n
abbrev QDCover (m n : ℕ) := QDVertex m n → QDVertex m n

def qdNeighbor {m n : ℕ} (x y : QDVertex m n) : Prop :=
  y - x = (1, 0) ∨ y - x = (0, 1) ∨ y - x = (1, -1) ∨
  y - x = (-1, 0) ∨ y - x = (0, -1) ∨ y - x = (-1, 1)

def qdMatching {m n : ℕ} (M : QDCover m n) : Prop :=
  ∀ x, M (M x) = x ∧ M x ≠ x ∧ qdNeighbor x (M x)

noncomputable def qdTerm {m n : ℕ} (f : QDCover m n → ℂ)
    (M : QDCover m n) (x u v : QDVertex m n) : ℂ :=
  let y := x + u
  let z := x + v
  let w := y + v
  if (M x = y ∧ M w = z) ∨ (M x = z ∧ M w = y) then
    f M - f ((Equiv.swap x w) ∘ (Equiv.swap y z) ∘ M)
  else 0

noncomputable def qdHamiltonian {m n : ℕ} [NeZero m] [NeZero n]
    (f : QDCover m n → ℂ) (M : QDCover m n) : ℂ :=
  ∑ x : QDVertex m n,
    (qdTerm f M x (1, 0) (0, 1) +
     qdTerm f M x (1, 0) (1, -1) +
     qdTerm f M x (0, 1) (1, -1))

def wishpool_target_prop : Prop :=
  ∃ (g : ℝ) (L : ℕ), 0 < g ∧ 32 ≤ L ∧
    ∀ (m n : ℕ) [NeZero m] [NeZero n], L ≤ m → L ≤ n → Even (m * n) →
      ∀ (E : ℝ) (f : QDCover m n → ℂ), 0 < E →
        (∃ M, qdMatching M ∧ f M ≠ 0) →
        (∀ M, qdMatching M → qdHamiltonian f M = (E : ℂ) * f M) →
        g ≤ E
