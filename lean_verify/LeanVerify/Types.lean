-- Grounded in alexandr-wang-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def alexandr_wang_aiUnitCostWei : Nat := 1
def alexandr_wang_aiMaxCap : Nat := 10000
def alexandr_wang_aiDecimals : Nat := 9
inductive AlexandrWangAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
