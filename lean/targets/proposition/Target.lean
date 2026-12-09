import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Convex.StdSimplex

open Finset

/-- The forbidden answer for a question in the dimension-d Torpedo Game. -/
def TorpedoGamePerfectClassical.label {d : ℕ} : Option (ZMod d) → ZMod d → ZMod d → ZMod d
  | none, x, _ => x
  | some q, x, z => q * x - z

/-- The winning probability with uniform referee inputs and finite shared randomness. -/
noncomputable def TorpedoGamePerfectClassical.winProb {d : ℕ} [NeZero d] {n : ℕ}
    (μ : Fin n → ℝ) (e : Fin n → ZMod d → ZMod d → ZMod d → ℝ)
    (f : Fin n → ZMod d → Option (ZMod d) → ZMod d → ℝ) : ℝ :=
  1 / ((d : ℝ) ^ 2 * (d + 1)) *
    ∑ x : ZMod d, ∑ z : ZMod d, ∑ q : Option (ZMod d), ∑ l : Fin n,
      μ l * ∑ j : ZMod d, e l x z j *
        ∑ c ∈ univ.filter (fun c => c ≠ TorpedoGamePerfectClassical.label q x z), f l j q c

/-- The winning probabilities attainable by classical one-dit strategies. -/
def TorpedoGamePerfectClassical.classicalValues (d : ℕ) [NeZero d] : Set ℝ :=
  {v | ∃ (n : ℕ) (μ : Fin n → ℝ) (e : Fin n → ZMod d → ZMod d → ZMod d → ℝ)
      (f : Fin n → ZMod d → Option (ZMod d) → ZMod d → ℝ),
      μ ∈ stdSimplex ℝ (Fin n) ∧ (∀ l x z, e l x z ∈ stdSimplex ℝ (ZMod d)) ∧
        (∀ l j q, f l j q ∈ stdSimplex ℝ (ZMod d)) ∧
        TorpedoGamePerfectClassical.winProb μ e f = v}

/-- Emeriau, Howard and Mansfield, arXiv:2007.15643v2, Eq. (11). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], 5 ≤ d → IsGreatest (TorpedoGamePerfectClassical.classicalValues d) 1
