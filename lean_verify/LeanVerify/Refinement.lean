import LeanVerify.Correctness
namespace LeanVerify
def sui_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sui_insurance_aiMint sui_insurance_aiInit 2 (2 * sui_insurance_aiUnitCostWei)).isSome = true := by decide
example : sui_insurance_aiMint { sui_insurance_aiInit with locked := 2 } 1 sui_insurance_aiUnitCostWei = none := by decide
example : sui_insurance_aiAcceptOwner sui_insurance_aiInit 0 = none := by decide
end LeanVerify
