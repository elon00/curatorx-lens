-- Grounded in curatorx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curatorx_lensUnitCostWei : Nat := 100000
def curatorx_lensMaxCap : Nat := 10000
def curatorx_lensDecimals : Nat := 18
inductive CuratorxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
