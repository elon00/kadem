import LeanVerify.Transitions
namespace LeanVerify
def kademSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kademMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
