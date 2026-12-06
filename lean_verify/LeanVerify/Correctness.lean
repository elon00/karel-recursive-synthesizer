import LeanVerify.Security
namespace LeanVerify
theorem karel_recursive_synthesizer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : karel_recursive_synthesizerMint st amt val = some st') :
    st'.totalSupply <= karel_recursive_synthesizerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold karel_recursive_synthesizerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem karel_recursive_synthesizer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : karel_recursive_synthesizerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold karel_recursive_synthesizerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
