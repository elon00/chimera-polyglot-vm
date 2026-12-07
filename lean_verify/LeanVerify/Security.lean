import LeanVerify.Invariants
namespace LeanVerify
theorem chimera_polyglot_vm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chimera_polyglot_vmMint st amt val = none := by
  simp [chimera_polyglot_vmMint, hLock]

theorem chimera_polyglot_vm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chimera_polyglot_vmUnitCostWei) : chimera_polyglot_vmMint st amt val = none := by
  unfold chimera_polyglot_vmMint
  simp [Nat.not_le_of_lt hUnder]

theorem chimera_polyglot_vm_zero_owner_rejected (st : ContractState) :
    chimera_polyglot_vmAcceptOwner st 0 = none := by
  simp [chimera_polyglot_vmAcceptOwner]
end LeanVerify
