-- Grounded in rbacperm-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rbacperm_lensUnitCostWei : Nat := 100000
def rbacperm_lensMaxCap : Nat := 10000
def rbacperm_lensDecimals : Nat := 18
inductive RbacpermLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
