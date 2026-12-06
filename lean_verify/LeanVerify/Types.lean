-- Grounded in terra-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def terra_lensUnitCostWei : Nat := 100000
def terra_lensMaxCap : Nat := 10000
def terra_lensDecimals : Nat := 18
inductive TerraLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
