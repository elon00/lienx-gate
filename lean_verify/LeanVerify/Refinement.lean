import LeanVerify.Correctness
namespace LeanVerify
def lienx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lienx_gateMint lienx_gateInit 2 (2 * lienx_gateUnitCostWei)).isSome = true := by decide
example : lienx_gateMint { lienx_gateInit with locked := 2 } 1 lienx_gateUnitCostWei = none := by decide
example : lienx_gateAcceptOwner lienx_gateInit 0 = none := by decide
end LeanVerify
