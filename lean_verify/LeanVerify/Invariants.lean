import LeanVerify.Transitions
namespace LeanVerify
def chimera_polyglot_vmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chimera_polyglot_vmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
