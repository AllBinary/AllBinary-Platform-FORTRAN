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
module TitleProgressBarSetProgressRunnable_m
  use JR_m
  use CommonStrings_m
  use LogUtil_m
  use Activity_m
  use ProgressRunnable_m
  use ProgressCanvas_m
  implicit none

  type, extends(ProgressRunnable) :: TitleProgressBarSetProgressRunnable
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_run_0 => TitleProgressBarSetProgressRunnable_jm_run_0
  end type


contains

  function TitleProgressBarSetProgressRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TitleProgressBarSetProgressRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TitleProgressBarSetProgressRunnable)
      jresult => object
    end select
  end function

  recursive function TitleProgressBarSetProgressRunnable_jnew_2(j_midletActivity, j_progressCanvas) result(this)
    class(Activity), target, optional :: j_midletActivity
    class(ProgressCanvas), target, optional :: j_progressCanvas
    class(TitleProgressBarSetProgressRunnable), pointer :: this
    allocate(this)
    this%jclass = 'TitleProgressBarSetProgressRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine TitleProgressBarSetProgressRunnable_jm_run_0(this)
    class(TitleProgressBarSetProgressRunnable), target :: this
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
            call this%f_midletActivity%jm_onSetProgress_2(JR_d2i(real(this%f_progressCanvas%jm_getValue_0(), 8)), this%f_progressCanvas%jm_getText_0())
  end subroutine
end module TitleProgressBarSetProgressRunnable_m

