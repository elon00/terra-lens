import LeanVerify.Invariants
namespace LeanVerify
theorem terra_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terra_lensMint st amt val = none := by
  simp [terra_lensMint, hLock]

theorem terra_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terra_lensUnitCostWei) : terra_lensMint st amt val = none := by
  unfold terra_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem terra_lens_zero_owner_rejected (st : ContractState) :
    terra_lensAcceptOwner st 0 = none := by
  simp [terra_lensAcceptOwner]
end LeanVerify
