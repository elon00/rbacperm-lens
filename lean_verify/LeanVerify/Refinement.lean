import LeanVerify.Correctness
namespace LeanVerify
def rbacperm_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rbacperm_lensMint rbacperm_lensInit 2 (2 * rbacperm_lensUnitCostWei)).isSome = true := by decide
example : rbacperm_lensMint { rbacperm_lensInit with locked := 2 } 1 rbacperm_lensUnitCostWei = none := by decide
example : rbacperm_lensAcceptOwner rbacperm_lensInit 0 = none := by decide
end LeanVerify
