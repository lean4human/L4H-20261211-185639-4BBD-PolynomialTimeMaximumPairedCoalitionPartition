import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (stateCount coefficient degree : ℕ)
    (transition : Fin (stateCount + 1) → Option Bool →
      Option (Fin (stateCount + 1) × Option Bool × Bool)),
    let Configuration := Fin (stateCount + 1) × ℤ × (ℤ → Option Bool)
    let step : Configuration → Configuration := fun configuration =>
      let (state, head, tape) := configuration
      match transition state (tape head) with
      | none => configuration
      | some (nextState, symbol, moveRight) =>
        (nextState, if moveRight = true then head + 1 else head - 1,
          fun cell => if cell = head then symbol else tape cell)
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (adjacency : Fin n → Fin n → Bool),
      (∀ u v, adjacency u v = true ↔ G.Adj u v) →
      let rows := List.ofFn (fun u : Fin n => List.ofFn (fun v : Fin n => adjacency u v))
      let input := List.replicate n true ++ [false] ++ rows.flatten
      let inputTape : ℤ → Option Bool := fun cell =>
        if cell < 0 then none else input[cell.toNat]?
      let initial : Configuration := (0, 0, inputTape)
      let stepBound := coefficient * (1 + input.length) ^ degree
      let finalConfiguration : Configuration :=
        Nat.rec (motive := fun _ => Configuration) initial
          (fun _ configuration => step configuration) stepBound
      let (state, head, outputTape) := finalConfiguration
      let pairedDominating (vertices : Set (Fin n)) : Prop :=
        (∀ v, v ∈ vertices ∨ ∃ u ∈ vertices, G.Adj v u) ∧
        ∃ matching : G.Subgraph, matching.verts = vertices ∧ matching.IsMatching
      let validPartition (k : ℕ) (parts : Fin k → Set (Fin n)) : Prop :=
        (∀ i, (parts i).Nonempty) ∧
        (∀ i j, i ≠ j → Disjoint (parts i) (parts j)) ∧
        (∀ v : Fin n, ∃ i, v ∈ parts i) ∧
        (∀ i, ¬ pairedDominating (parts i) ∧
          ∃ j, j ≠ i ∧ pairedDominating (parts i ∪ parts j))
      transition state (outputTape head) = none ∧
        ((outputTape 0 = some false ∧ ¬ (∃ k parts, validPartition k parts)) ∨
          (∃ (k : ℕ) (parts : Fin k → Set (Fin n)),
            k ≤ n ∧
            validPartition k parts ∧
            (∀ otherCount otherParts, validPartition otherCount otherParts → otherCount ≤ k) ∧
            outputTape 0 = some true ∧
            (∀ i : Fin k, outputTape (Int.ofNat (1 + i.val)) = some true) ∧
            outputTape (Int.ofNat (1 + k)) = some false ∧
            (∀ (i : Fin k) (v : Fin n),
              let cell := Int.ofNat (2 + k + i.val * n + v.val)
              (outputTape cell = some true ∧ v ∈ parts i) ∨
                (outputTape cell = some false ∧ v ∉ parts i))))
