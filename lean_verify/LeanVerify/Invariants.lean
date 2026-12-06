import LeanVerify.Transitions
namespace LeanVerify
def sui_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sui_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
