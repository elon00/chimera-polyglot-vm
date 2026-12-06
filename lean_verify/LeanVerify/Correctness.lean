import LeanVerify.Security
namespace LeanVerify
theorem chimera_polyglot_vm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chimera_polyglot_vmMint st amt val = some st') :
    st'.totalSupply <= chimera_polyglot_vmMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chimera_polyglot_vmMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chimera_polyglot_vm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chimera_polyglot_vmMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chimera_polyglot_vmMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
