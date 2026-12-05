import LeanVerify.Transitions
namespace LeanVerify
def alexandr_wang_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alexandr_wang_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
