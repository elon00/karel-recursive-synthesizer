import LeanVerify.Invariants
namespace LeanVerify
theorem karel_recursive_synthesizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : karel_recursive_synthesizerMint st amt val = none := by
  simp [karel_recursive_synthesizerMint, hLock]

theorem karel_recursive_synthesizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * karel_recursive_synthesizerUnitCostWei) : karel_recursive_synthesizerMint st amt val = none := by
  unfold karel_recursive_synthesizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem karel_recursive_synthesizer_zero_owner_rejected (st : ContractState) :
    karel_recursive_synthesizerAcceptOwner st 0 = none := by
  simp [karel_recursive_synthesizerAcceptOwner]
end LeanVerify
