import LeanVerify.Security
namespace LeanVerify
theorem tauon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tauonMint st amt val = some st') :
    st'.totalSupply <= tauonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tauonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tauon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tauonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tauonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
