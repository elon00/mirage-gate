import LeanVerify.Transitions
namespace LeanVerify
def mirage_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mirage_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
