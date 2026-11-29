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
module DismissTitleProgressBarRunnable_m
  use JR_m
  use TransistionTypes_m
  use CommonStrings_m
  use LogUtil_m
  use Activity_m
  use ProgressRunnable_m
  use ProgressCanvas_m
  implicit none

  type, extends(ProgressRunnable) :: DismissTitleProgressBarRunnable
    class(LogUtil), pointer :: f_logUtil => null()
    integer(4), allocatable :: f_ZOOM_OUT_AND_IN(:)
  contains
    procedure :: jm_run_0 => DismissTitleProgressBarRunnable_jm_run_0
  end type


contains

  function DismissTitleProgressBarRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DismissTitleProgressBarRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DismissTitleProgressBarRunnable)
      jresult => object
    end select
  end function

  recursive function DismissTitleProgressBarRunnable_jnew_2(j_midletActivity, j_progressCanvas) result(this)
    class(Activity), target, optional :: j_midletActivity
    class(ProgressCanvas), target, optional :: j_progressCanvas
    class(DismissTitleProgressBarRunnable), pointer :: this
    class(TransistionTypes), pointer :: jtemp1
    class(TransistionTypes), pointer :: jtemp2
    allocate(this)
    this%jclass = 'DismissTitleProgressBarRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp1 => TransistionTypes_jm_getInstance_0()
    jtemp2 => TransistionTypes_jm_getInstance_0()
    this%f_ZOOM_OUT_AND_IN = [integer(4) :: jtemp1%f_ZOOM_OUT, jtemp2%f_ZOOM_IN]
        continue ! super()
  end function

  recursive subroutine DismissTitleProgressBarRunnable_jm_run_0(this)
    class(DismissTitleProgressBarRunnable), target :: this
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
            call this%f_midletActivity%jm_onDismissProgress_1(this%f_ZOOM_OUT_AND_IN)
  end subroutine
end module DismissTitleProgressBarRunnable_m

