-- Grounded in qmoosa-zk-recursive-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_zk_recursive_testsUnitCostWei : Nat := 100000
def qmoosa_zk_recursive_testsMaxCap : Nat := 10000
def qmoosa_zk_recursive_testsDecimals : Nat := 18
inductive QmoosaZkRecursiveTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
