import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_zk_recursive_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_zk_recursive_testsMint st amt val = none := by
  simp [qmoosa_zk_recursive_testsMint, hLock]

theorem qmoosa_zk_recursive_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_zk_recursive_testsUnitCostWei) : qmoosa_zk_recursive_testsMint st amt val = none := by
  unfold qmoosa_zk_recursive_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_zk_recursive_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_zk_recursive_testsAcceptOwner st 0 = none := by
  simp [qmoosa_zk_recursive_testsAcceptOwner]
end LeanVerify
