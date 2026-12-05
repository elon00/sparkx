import LeanVerify.Transitions
namespace LeanVerify
def sparkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sparkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
