import LeanVerify.Invariants
namespace LeanVerify
theorem fxsettle_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fxsettle_lensMint st amt val = none := by
  simp [fxsettle_lensMint, hLock]

theorem fxsettle_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fxsettle_lensUnitCostWei) : fxsettle_lensMint st amt val = none := by
  unfold fxsettle_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem fxsettle_lens_zero_owner_rejected (st : ContractState) :
    fxsettle_lensAcceptOwner st 0 = none := by
  simp [fxsettle_lensAcceptOwner]
end LeanVerify
