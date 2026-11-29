!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
module ProgressActivityInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: ProgressActivityInterface
  contains
    procedure :: jm_runOnUiThread_1 => ProgressActivityInterface_jm_runOnUiThread_1
    procedure :: jm_onDismissTitleProgressBar_0 => ProgressActivityInterface_jm_onDismissTitleProgressBar_0
    procedure :: jm_onShowTitleProgressBar_2 => ProgressActivityInterface_jm_onShowTitleProgressBar_2
    procedure :: jm_onTitleProgressBarSetProgress_1 => ProgressActivityInterface_jm_onTitleProgressBarSetProgress_1
  end type


contains

  function ProgressActivityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProgressActivityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProgressActivityInterface)
      jresult => object
    end select
  end function

  function ProgressActivityInterface_jnew_0() result(this)
    class(ProgressActivityInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProgressActivityInterface'
  end function

  recursive subroutine ProgressActivityInterface_jm_runOnUiThread_1(this, j_action)
    class(ProgressActivityInterface), target :: this
    class(JObject), target, optional :: j_action
    error stop 'AbstractMethodError: ProgressActivityInterface.runOnUiThread'
  end subroutine

  recursive subroutine ProgressActivityInterface_jm_onDismissTitleProgressBar_0(this)
    class(ProgressActivityInterface), target :: this
    error stop 'AbstractMethodError: ProgressActivityInterface.onDismissTitleProgressBar'
  end subroutine

  recursive subroutine ProgressActivityInterface_jm_onShowTitleProgressBar_2(this, j_value, j_indeterminate)
    class(ProgressActivityInterface), target :: this
    integer(4), value :: j_value
    logical, value :: j_indeterminate
    error stop 'AbstractMethodError: ProgressActivityInterface.onShowTitleProgressBar'
  end subroutine

  recursive subroutine ProgressActivityInterface_jm_onTitleProgressBarSetProgress_1(this, j_value)
    class(ProgressActivityInterface), target :: this
    integer(4), value :: j_value
    error stop 'AbstractMethodError: ProgressActivityInterface.onTitleProgressBarSetProgress'
  end subroutine
end module ProgressActivityInterface_m

