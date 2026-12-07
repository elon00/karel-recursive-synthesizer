-- Grounded in karel-recursive-synthesizer (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def karel_recursive_synthesizerUnitCostWei : Nat := 100000
def karel_recursive_synthesizerMaxCap : Nat := 10000
def karel_recursive_synthesizerDecimals : Nat := 18
inductive KarelRecursiveSynthesizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
