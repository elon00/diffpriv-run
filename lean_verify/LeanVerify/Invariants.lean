import LeanVerify.Transitions
namespace LeanVerify
def diffpriv_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diffpriv_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
