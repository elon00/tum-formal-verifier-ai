import LeanVerify.Transitions
namespace LeanVerify
def tum_formal_verifier_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_formal_verifier_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
