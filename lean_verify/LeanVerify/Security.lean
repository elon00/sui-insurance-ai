import LeanVerify.Invariants
namespace LeanVerify
theorem sui_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sui_insurance_aiMint st amt val = none := by
  simp [sui_insurance_aiMint, hLock]

theorem sui_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sui_insurance_aiUnitCostWei) : sui_insurance_aiMint st amt val = none := by
  unfold sui_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem sui_insurance_ai_zero_owner_rejected (st : ContractState) :
    sui_insurance_aiAcceptOwner st 0 = none := by
  simp [sui_insurance_aiAcceptOwner]
end LeanVerify
