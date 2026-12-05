import LeanVerify.Transitions
namespace LeanVerify
def niels_bohr_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= niels_bohr_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
