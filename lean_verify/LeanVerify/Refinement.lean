import LeanVerify.Correctness
namespace LeanVerify
def chimera_polyglot_vmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chimera_polyglot_vmMint chimera_polyglot_vmInit 2 (2 * chimera_polyglot_vmUnitCostWei)).isSome = true := by decide
example : chimera_polyglot_vmMint { chimera_polyglot_vmInit with locked := 2 } 1 chimera_polyglot_vmUnitCostWei = none := by decide
example : chimera_polyglot_vmAcceptOwner chimera_polyglot_vmInit 0 = none := by decide
end LeanVerify
