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
! package org.allbinary.media.image.comparison.motion
module MotionRectangle_m
  use JR_m
  use Rectangle_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: MotionRectangle
    class(Rectangle), pointer :: f_rectangle => null()
    class(BasicArrayList), pointer :: f_pixelDeltaVector => null()
  contains
    procedure :: jm_getRectangle_0 => MotionRectangle_jm_getRectangle_0
    procedure :: jm_setRectangle_1 => MotionRectangle_jm_setRectangle_1
    procedure :: jm_getPixelDeltaVector_0 => MotionRectangle_jm_getPixelDeltaVector_0
    procedure :: jm_setPixelDeltaVector_1 => MotionRectangle_jm_setPixelDeltaVector_1
    procedure :: jm_clone_0 => MotionRectangle_jm_clone_0
  end type


contains

  function MotionRectangle_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectangle), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectangle)
      jresult => object
    end select
  end function

  recursive function MotionRectangle_jnew_1(j_rectangle) result(this)
    class(Rectangle), target, optional :: j_rectangle
    class(MotionRectangle), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MotionRectangle'
    
    
        call this%jm_setRectangle_1(j_rectangle)
        call this%jm_setPixelDeltaVector_1(BasicArrayListD_jnew_0())
  end function

  recursive function MotionRectangle_jm_getRectangle_0(this) result(jresult)
    class(MotionRectangle), target :: this
    class(Rectangle), pointer :: jresult
        jresult => this%f_rectangle
        return
  end function

  recursive subroutine MotionRectangle_jm_setRectangle_1(this, j_rectangle)
    class(MotionRectangle), target :: this
    class(Rectangle), target, optional :: j_rectangle
        this%f_rectangle => j_rectangle
  end subroutine

  recursive function MotionRectangle_jm_getPixelDeltaVector_0(this) result(jresult)
    class(MotionRectangle), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_pixelDeltaVector
        return
  end function

  recursive subroutine MotionRectangle_jm_setPixelDeltaVector_1(this, j_pixelDeltaVector)
    class(MotionRectangle), target :: this
    class(BasicArrayList), target, optional :: j_pixelDeltaVector
        this%f_pixelDeltaVector => j_pixelDeltaVector
  end subroutine

  recursive function MotionRectangle_jm_clone_0(this) result(jresult)
    class(MotionRectangle), target :: this
    class(JObject), pointer :: jresult
    class(MotionRectangle), pointer :: j_motionRectangle
    class(Rectangle), pointer :: jtemp1
    class(BasicArrayList), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%jm_getRectangle_0()
        j_motionRectangle => MotionRectangle_jnew_1(Rectangle_jcast(jtemp1%jm_clone_0()))
        jtemp2 => this%jm_getPixelDeltaVector_0()
        call j_motionRectangle%jm_setPixelDeltaVector_1(BasicArrayList_jcast(jtemp2%jm_clone_0()))
        jresult => j_motionRectangle
        return
  end function
end module MotionRectangle_m

