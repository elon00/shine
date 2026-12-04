import LeanVerify.Correctness
namespace LeanVerify
def shineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shineMint shineInit 2 (2 * shineUnitCostWei)).isSome = true := by decide
example : shineMint { shineInit with locked := 2 } 1 shineUnitCostWei = none := by decide
example : shineAcceptOwner shineInit 0 = none := by decide
end LeanVerify
