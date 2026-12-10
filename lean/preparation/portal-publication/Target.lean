import Mathlib

/-- The two spine vertices, common neighbors, and leaves at each spine vertex. -/
abbrev L4HSecondZagreb.BookVertex (q a b : ℕ) :=
  Fin 2 ⊕ (Fin q ⊕ (Fin a ⊕ Fin b))

def L4HSecondZagreb.hubAdj {q a b : ℕ} :
    L4HSecondZagreb.BookVertex q a b → L4HSecondZagreb.BookVertex q a b → Prop
  | .inl i, .inl j => i ≠ j
  | .inl _, .inr (.inl _) => True
  | .inr (.inl _), .inl _ => True
  | .inl i, .inr (.inr (.inl _)) => i = 0
  | .inr (.inr (.inl _)), .inl i => i = 0
  | .inl i, .inr (.inr (.inr _)) => i = 1
  | .inr (.inr (.inr _)), .inl i => i = 1
  | .inr _, .inr _ => False

def L4HSecondZagreb.hubGraph (q a b : ℕ) :
    SimpleGraph (L4HSecondZagreb.BookVertex q a b) where
  Adj := L4HSecondZagreb.hubAdj
  symm := by
    constructor
    rintro (i | (i | (i | i))) (j | (j | (j | j)))
    all_goals simp [L4HSecondZagreb.hubAdj, ne_comm]
  loopless := by
    constructor
    rintro (i | (i | (i | i)))
    all_goals simp [L4HSecondZagreb.hubAdj]

def L4HSecondZagreb.upperLeaves (n q : ℕ) : ℕ := (n - q - 2 + 1) / 2

def L4HSecondZagreb.lowerLeaves (n q : ℕ) : ℕ := (n - q - 2) / 2

/-- The paper's graph H_{n,q}, used for n ≥ q + 2. -/
def L4HSecondZagreb.balancedBook (n q : ℕ) :
    SimpleGraph (L4HSecondZagreb.BookVertex q
      (L4HSecondZagreb.upperLeaves n q) (L4HSecondZagreb.lowerLeaves n q)) :=
  L4HSecondZagreb.hubGraph q
    (L4HSecondZagreb.upperLeaves n q) (L4HSecondZagreb.lowerLeaves n q)

/-- Cyclomatic number for a finite connected graph. -/
noncomputable def L4HSecondZagreb.excess {V : Type*} [Fintype V]
    (G : SimpleGraph V) : ℤ := by
  classical
  exact (G.edgeFinset.card : ℤ) - (Fintype.card V : ℤ) + 1

/-- The matrix D(G) A(G) D(G). -/
noncomputable def L4HSecondZagreb.matrix {V : Type*} [Fintype V]
    (G : SimpleGraph V) : Matrix V V ℝ := by
  classical
  exact fun u v => if G.Adj u v then (G.degree u : ℝ) * (G.degree v : ℝ) else 0

/-- Spectral radius of the complexified second Zagreb matrix. -/
noncomputable def L4HSecondZagreb.radius {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℝ :=
  (spectralRadius ℂ ((L4HSecondZagreb.matrix G).map (algebraMap ℝ ℂ))).toReal

/-- Wang–Newton–Wang, Conjecture 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ q : ℕ, 3 ≤ q →
    ∃ N : ℕ, q + 2 ≤ N ∧ ∀ n : ℕ, N ≤ n →
      let H := L4HSecondZagreb.balancedBook n q
      Fintype.card (L4HSecondZagreb.BookVertex q
        (L4HSecondZagreb.upperLeaves n q) (L4HSecondZagreb.lowerLeaves n q)) = n ∧
      H.Connected ∧ L4HSecondZagreb.excess H = (q : ℤ) ∧
      ∀ G : SimpleGraph (Fin n), G.Connected → L4HSecondZagreb.excess G = (q : ℤ) →
        L4HSecondZagreb.radius G ≤ L4HSecondZagreb.radius H ∧
        (L4HSecondZagreb.radius G = L4HSecondZagreb.radius H ↔ Nonempty (G ≃g H))
