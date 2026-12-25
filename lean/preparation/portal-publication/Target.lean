import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Order.Lattice.Nat

noncomputable def liTwoColourRamsey (s t : ℕ) : ℕ :=
  sInf {n : ℕ | ∀ G : SimpleGraph (Fin n),
    (∃ S : Finset (Fin n), S.card = s ∧ G.IsClique (↑S : Set (Fin n))) ∨
    (∃ T : Finset (Fin n), T.card = t ∧ Gᶜ.IsClique (↑T : Set (Fin n)))}

def wishpool_target_prop : Prop :=
  ∀ a b t : ℕ, 3 ≤ a → a ≤ b → b ≤ t - 1 →
    (liTwoColourRamsey a t : ℤ) - liTwoColourRamsey (a - 1) t ≤
      (liTwoColourRamsey (b + 1) t : ℤ) - liTwoColourRamsey b t
