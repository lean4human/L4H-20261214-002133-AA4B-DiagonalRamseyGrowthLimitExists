import Mathlib

def wishpool_target_prop : Prop := (
let ramsey : ℕ → ℕ := fun k =>
  sInf {n : ℕ | ∀ G : SimpleGraph (Fin n), ∃ S : Finset (Fin n),
    S.card = k ∧
      (SimpleGraph.IsClique G (↑S : Set (Fin n)) ∨
       SimpleGraph.IsClique (Gᶜ) (↑S : Set (Fin n)))}
∃ L : ℝ,
  Filter.Tendsto
    (fun k : ℕ => Real.rpow (ramsey k : ℝ) (1 / (k : ℝ)))
    Filter.atTop (nhds L)
)
