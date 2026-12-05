import LeanVerify.Transitions
namespace LeanVerify
def businessman_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= businessman_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
