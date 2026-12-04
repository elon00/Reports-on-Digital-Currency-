-- Grounded in Reports-on-Digital-Currency- (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def reports_on_digital_currencyUnitCostWei : Nat := 100000
def reports_on_digital_currencyMaxCap : Nat := 10000
def reports_on_digital_currencyDecimals : Nat := 18
inductive ReportsOnDigitalCurrencyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
