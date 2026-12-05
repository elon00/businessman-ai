-- Grounded in businessman-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def businessman_aiUnitCostWei : Nat := 1
def businessman_aiMaxCap : Nat := 10000
def businessman_aiDecimals : Nat := 9
inductive BusinessmanAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
