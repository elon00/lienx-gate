import LeanVerify.Transitions
namespace LeanVerify
def lienx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lienx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
