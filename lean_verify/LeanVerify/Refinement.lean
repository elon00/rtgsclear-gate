import LeanVerify.Correctness
namespace LeanVerify
def rtgsclear_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rtgsclear_gateMint rtgsclear_gateInit 2 (2 * rtgsclear_gateUnitCostWei)).isSome = true := by decide
example : rtgsclear_gateMint { rtgsclear_gateInit with locked := 2 } 1 rtgsclear_gateUnitCostWei = none := by decide
example : rtgsclear_gateAcceptOwner rtgsclear_gateInit 0 = none := by decide
end LeanVerify
