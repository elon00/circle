import LeanVerify.Correctness
namespace LeanVerify
def circleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (circleMint circleInit 2 (2 * circleUnitCostWei)).isSome = true := by decide
example : circleMint { circleInit with locked := 2 } 1 circleUnitCostWei = none := by decide
example : circleAcceptOwner circleInit 0 = none := by decide
end LeanVerify
