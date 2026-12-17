import Mathlib

open Filter
open scoped Topology

/-- The maximum chromatic number on n vertices with girth greater than m.
Forests are included because their extended girth is infinite. -/
noncomputable def Erdos626.h (m n : ℕ) : ℕ :=
  sSup {c : ℕ | ∃ G : SimpleGraph (Fin n), (m : ℕ∞) < G.egirth ∧ G.chromaticNumber = c}

/-- The odd-cutoff sharpness conjecture of Erdős Problem 626. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, Odd m → Tendsto (fun n : ℕ ↦ Real.log (Erdos626.h m n : ℝ) / Real.log n) atTop
    (𝓝 (2 / ((m : ℝ) + 1)))
