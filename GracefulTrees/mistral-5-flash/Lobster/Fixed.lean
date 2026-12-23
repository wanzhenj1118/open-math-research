import Std

def coreVertexLabels : List Nat := [0, 3, 2, 5, 1, 6, 4]
def coreEdgeDifferences : List Nat := [3, 1, 5, 4, 6, 2]

theorem lobster_core_arithmetic :
    coreVertexLabels.length = 7 ∧
    (List.range 7).all (fun x => coreVertexLabels.contains x) = true ∧
    coreEdgeDifferences.length = 6 ∧
    [1, 2, 3, 4, 5, 6].all (fun x => coreEdgeDifferences.contains x) = true := by
  decide

#print axioms lobster_core_arithmetic
