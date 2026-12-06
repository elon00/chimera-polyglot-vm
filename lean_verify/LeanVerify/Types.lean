-- Grounded in chimera-polyglot-vm (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chimera_polyglot_vmUnitCostWei : Nat := 100000
def chimera_polyglot_vmMaxCap : Nat := 10000
def chimera_polyglot_vmDecimals : Nat := 18
inductive ChimeraPolyglotVmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
