import LeanVerify.Transitions
namespace LeanVerify
def embassies_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= embassies_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
