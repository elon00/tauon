import LeanVerify.Transitions
namespace LeanVerify
def tauonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tauonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
