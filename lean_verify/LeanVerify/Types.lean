-- Grounded in zkhom-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkhom_kitUnitCostWei : Nat := 100000
def zkhom_kitMaxCap : Nat := 10000
def zkhom_kitDecimals : Nat := 18
inductive ZkhomKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
