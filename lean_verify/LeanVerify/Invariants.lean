import LeanVerify.Transitions
namespace LeanVerify
def karel_recursive_synthesizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= karel_recursive_synthesizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
