import LeanVerify.Correctness
namespace LeanVerify
def alexandr_wang_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alexandr_wang_aiMint alexandr_wang_aiInit 2 (2 * alexandr_wang_aiUnitCostWei)).isSome = true := by decide
example : alexandr_wang_aiMint { alexandr_wang_aiInit with locked := 2 } 1 alexandr_wang_aiUnitCostWei = none := by decide
example : alexandr_wang_aiAcceptOwner alexandr_wang_aiInit 0 = none := by decide
end LeanVerify
