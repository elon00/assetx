import LeanVerify.Invariants
namespace LeanVerify
theorem assetx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetxMint st amt val = none := by
  simp [assetxMint, hLock]

theorem assetx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetxUnitCostWei) : assetxMint st amt val = none := by
  unfold assetxMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetx_zero_owner_rejected (st : ContractState) :
    assetxAcceptOwner st 0 = none := by
  simp [assetxAcceptOwner]
end LeanVerify
