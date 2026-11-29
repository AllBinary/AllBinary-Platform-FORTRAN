! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module LazyProgressCanvas_m
  use JR_m
  use Processor_m
  use BasicColor_m
  use NullPaintable_m
  use ImageCacheFactory_m
  use ProgressCanvas_m
  use ImageCache_m
  implicit none

  type, extends(ProgressCanvas) :: LazyProgressCanvas
  contains
    procedure :: jm_start_0 => LazyProgressCanvas_jm_start_0
    procedure :: jm_end_0 => LazyProgressCanvas_jm_end_0
    procedure :: jm_inGame_0 => LazyProgressCanvas_jm_inGame_0
    procedure :: jm_endFromInitialLazyLoadingComplete_0 => LazyProgressCanvas_jm_endFromInitialLazyLoadingComplete_0
    procedure :: jm_endIfPaintedSinceStart_0 => LazyProgressCanvas_jm_endIfPaintedSinceStart_0
  end type


contains

  function LazyProgressCanvas_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LazyProgressCanvas), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LazyProgressCanvas)
      jresult => object
    end select
  end function

  recursive function LazyProgressCanvas_jnew_3(j_title, j_backgroundBasicColor, j_foregroundBasicColor) result(this)
    character(len=*), intent(in) :: j_title
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(LazyProgressCanvas), pointer :: this
    allocate(this)
    this%jclass = 'LazyProgressCanvas'
        continue ! super()
  end function

  recursive subroutine LazyProgressCanvas_jm_start_0(this)
    class(LazyProgressCanvas), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ProgressCanvas%jm_start_0()
        this%f_hasPainted = .false.
  end subroutine

  recursive subroutine LazyProgressCanvas_jm_end_0(this)
    class(LazyProgressCanvas), target :: this
    class(ImageCache), pointer :: jtemp1
    class(ImageCache), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_END_METHOD_NAME)
            call this%jm_endActual_0()
            this%f_paintable => this%f_GAUGE_PAINTABLE
            jtemp1 => ImageCacheFactory_jm_getInstance_0()
            call jtemp1%jm_runTask_0()
            jtemp2 => ImageCacheFactory_jm_getInstance_0()
            call jtemp2%jm_progressEnded_0()
  end subroutine

  recursive subroutine LazyProgressCanvas_jm_inGame_0(this)
    class(LazyProgressCanvas), target :: this
        this%f_inGameProcessor => Processor_jm_getInstance_0()
  end subroutine

  recursive subroutine LazyProgressCanvas_jm_endFromInitialLazyLoadingComplete_0(this)
    class(LazyProgressCanvas), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ProgressCanvas%jm_endFromInitialLazyLoadingComplete_0()
        this%f_paintable => NullPaintable_jm_getInstance_0()
  end subroutine

  recursive subroutine LazyProgressCanvas_jm_endIfPaintedSinceStart_0(this)
    class(LazyProgressCanvas), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (((this%f_paintable == this%f_GAUGE_PAINTABLE) .and. this%f_hasPainted)) then
            call this%jm_endFromInitialLazyLoadingComplete_0()
        end if
  end subroutine
end module LazyProgressCanvas_m

