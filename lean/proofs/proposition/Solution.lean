-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.SecondZagreb.WangNewtonWang

open Matrix Finset WangNewtonWang

private theorem l4h_secondZagreb_hubGraph_eq (q a b : ℕ) :
    L4HSecondZagreb.hubGraph q a b = hubGraph q a b := by
  ext i j
  rcases i with i | (i | (i | i)) <;> rcases j with j | (j | (j | j))
  all_goals rfl

private theorem l4h_secondZagreb_book_eq (n q : ℕ) :
    L4HSecondZagreb.balancedBook n q = balancedHubGraph n q := by
  exact l4h_secondZagreb_hubGraph_eq q (upperLeaves n q) (lowerLeaves n q)

private theorem l4h_secondZagreb_excess_eq {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : L4HSecondZagreb.excess G = graphExcess G := by
  classical
  simp only [L4HSecondZagreb.excess, graphExcess]

private theorem l4h_secondZagreb_radius_eq {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : L4HSecondZagreb.radius G = zagrebRadius G := by
  classical
  have hmatrix : L4HSecondZagreb.matrix G = zagreb G := by
    ext i j
    by_cases hij : G.Adj i j <;>
      simp [L4HSecondZagreb.matrix, zagreb, weightedAdj, degree, hij]
  unfold L4HSecondZagreb.radius zagrebRadius
  rw [hmatrix]

theorem wishpool_solution : wishpool_target_prop := by
  intro q hq
  refine ⟨10^14 * (q + 1)^2, ?_, ?_⟩
  · calc
      q + 2 ≤ (q + 1)^2 := by nlinarith [Nat.zero_le (q * q)]
      _ = 1 * (q + 1)^2 := by simp
      _ ≤ 10^14 * (q + 1)^2 := Nat.mul_le_mul_right _ (by decide)
  · intro n hn
    obtain ⟨h1, h2, h3, h4⟩ := WangNewtonWang.balancedHubGraph_unique_maximizer hq hn
    have hH : L4HSecondZagreb.balancedBook n q = balancedHubGraph n q :=
      l4h_secondZagreb_book_eq n q
    have hE : L4HSecondZagreb.excess (L4HSecondZagreb.balancedBook n q) =
        graphExcess (balancedHubGraph n q) := by
      rw [hH]
      exact l4h_secondZagreb_excess_eq _
    have hR : L4HSecondZagreb.radius (L4HSecondZagreb.balancedBook n q) =
        zagrebRadius (balancedHubGraph n q) := by
      rw [hH]
      exact l4h_secondZagreb_radius_eq _
    dsimp only
    refine ⟨h1, ?_, ?_, ?_⟩
    · rw [hH]
      exact h2
    · rw [hE]
      exact h3
    · intro G hG hGe
      have h := h4 G hG (by rw [← l4h_secondZagreb_excess_eq]; exact hGe)
      rw [hR, l4h_secondZagreb_radius_eq G, hH]
      exact h
