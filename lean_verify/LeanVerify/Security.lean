import LeanVerify.Invariants
namespace LeanVerify
theorem rbacperm_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rbacperm_lensMint st amt val = none := by
  simp [rbacperm_lensMint, hLock]

theorem rbacperm_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rbacperm_lensUnitCostWei) : rbacperm_lensMint st amt val = none := by
  unfold rbacperm_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rbacperm_lens_zero_owner_rejected (st : ContractState) :
    rbacperm_lensAcceptOwner st 0 = none := by
  simp [rbacperm_lensAcceptOwner]
end LeanVerify
