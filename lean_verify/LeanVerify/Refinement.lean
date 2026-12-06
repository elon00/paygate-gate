import LeanVerify.Correctness
namespace LeanVerify
def paygate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paygate_gateMint paygate_gateInit 2 (2 * paygate_gateUnitCostWei)).isSome = true := by decide
example : paygate_gateMint { paygate_gateInit with locked := 2 } 1 paygate_gateUnitCostWei = none := by decide
example : paygate_gateAcceptOwner paygate_gateInit 0 = none := by decide
end LeanVerify
