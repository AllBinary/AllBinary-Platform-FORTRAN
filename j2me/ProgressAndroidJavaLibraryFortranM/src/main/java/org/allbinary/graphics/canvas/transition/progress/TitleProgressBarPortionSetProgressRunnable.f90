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
! package org.allbinary.graphics.canvas.transition.progress
module TitleProgressBarPortionSetProgressRunnable_m
  use JR_m
  use CommonStrings_m
  use LogUtil_m
  use Activity_m
  use ProgressRunnable_m
  use ProgressCanvas_m
  use AndroidBasicTitleProgressBar_m
  implicit none

  type, extends(ProgressRunnable) :: TitleProgressBarPortionSetProgressRunnable
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_run_0 => TitleProgressBarPortionSetProgressRunnable_jm_run_0
  end type


contains

  function TitleProgressBarPortionSetProgressRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleProgressBarPortionSetProgressRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleProgressBarPortionSetProgressRunnable)
      jresult => object
    end select
  end function

  recursive function TitleProgressBarPortionSetProgressRunnable_jnew_2(j_midletActivity, j_progressCanvas) result(this)
    class(Activity), target, optional :: j_midletActivity
    class(ProgressCanvas), target, optional :: j_progressCanvas
    class(TitleProgressBarPortionSetProgressRunnable), pointer :: this
    allocate(this)
    this%jclass = 'TitleProgressBarPortionSetProgressRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine TitleProgressBarPortionSetProgressRunnable_jm_run_0(this)
    class(TitleProgressBarPortionSetProgressRunnable), target :: this
    class(AndroidBasicTitleProgressBar), pointer :: j_progressCanvas
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_progressCanvas => AndroidBasicTitleProgressBar_jcast(this%f_progressCanvas)
            call this%f_midletActivity%jm_onSetProgress_2(JR_d2i(real(((this%f_progressCanvas%jm_getValue_0() + (this%f_progressCanvas%jm_getMaxValue_0() / real(j_progressCanvas%jm_getPortion_0(), 4)))), 8)), this%f_progressCanvas%jm_getText_0())
  end subroutine
end module TitleProgressBarPortionSetProgressRunnable_m

