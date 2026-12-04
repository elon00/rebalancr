import LeanVerify.Security
namespace LeanVerify
theorem rebalancr_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rebalancrMint st amt val = some st') :
    st'.totalSupply <= rebalancrMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rebalancrMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rebalancr_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rebalancrMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rebalancrMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
