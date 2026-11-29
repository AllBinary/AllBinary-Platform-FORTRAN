! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot 
!   
! Generated Code Do Not Modify
! package org.allbinary.android.activity
module NullProgressActivity_m
  use JR_m
  use ProgressActivityInterface_m
  implicit none

  type, extends(ProgressActivityInterface) :: NullProgressActivity
  contains
    procedure :: jm_runOnUiThread_1 => NullProgressActivity_jm_runOnUiThread_1
    procedure :: jm_onDismissTitleProgressBar_0 => NullProgressActivity_jm_onDismissTitleProgressBar_0
    procedure :: jm_onShowTitleProgressBar_2 => NullProgressActivity_jm_onShowTitleProgressBar_2
    procedure :: jm_onTitleProgressBarSetProgress_1 => NullProgressActivity_jm_onTitleProgressBarSetProgress_1
  end type

  class(NullProgressActivity), pointer, save :: NullProgressActivity_jcell_NULL_PROGRESS_ACTIVITY => null()
  logical, save :: NullProgressActivity_jset_NULL_PROGRESS_ACTIVITY = .false.

contains

  function NullProgressActivity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullProgressActivity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullProgressActivity)
      jresult => object
    end select
  end function

  function NullProgressActivity_jstatic_NULL_PROGRESS_ACTIVITY() result(jresult)
    class(NullProgressActivity), pointer :: jresult
    if (.not. NullProgressActivity_jset_NULL_PROGRESS_ACTIVITY) then
      NullProgressActivity_jset_NULL_PROGRESS_ACTIVITY = .true.
      NullProgressActivity_jcell_NULL_PROGRESS_ACTIVITY => NullProgressActivity_jnew_0()
    end if
    jresult => NullProgressActivity_jcell_NULL_PROGRESS_ACTIVITY
  end function

  subroutine NullProgressActivity_jsetstatic_NULL_PROGRESS_ACTIVITY(jvalue)
    class(NullProgressActivity), target, optional :: jvalue
    NullProgressActivity_jset_NULL_PROGRESS_ACTIVITY = .true.
    if (present(jvalue)) then
      NullProgressActivity_jcell_NULL_PROGRESS_ACTIVITY => jvalue
    else
      NullProgressActivity_jcell_NULL_PROGRESS_ACTIVITY => null()
    end if
  end subroutine

  function NullProgressActivity_jnew_0() result(this)
    class(NullProgressActivity), pointer :: this
    allocate(this)
    this%jclass = 'NullProgressActivity'
  end function

  recursive subroutine NullProgressActivity_jm_runOnUiThread_1(this, j_action)
    class(NullProgressActivity), target :: this
    class(JObject), target, optional :: j_action
    continue
  end subroutine

  recursive subroutine NullProgressActivity_jm_onDismissTitleProgressBar_0(this)
    class(NullProgressActivity), target :: this
    continue
  end subroutine

  recursive subroutine NullProgressActivity_jm_onShowTitleProgressBar_2(this, j_value, j_indeterminate)
    class(NullProgressActivity), target :: this
    integer(4), value :: j_value
    logical, value :: j_indeterminate
    continue
  end subroutine

  recursive subroutine NullProgressActivity_jm_onTitleProgressBarSetProgress_1(this, j_value)
    class(NullProgressActivity), target :: this
    integer(4), value :: j_value
    continue
  end subroutine
end module NullProgressActivity_m

