import LeanVerify.Transitions
namespace LeanVerify
def shineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
