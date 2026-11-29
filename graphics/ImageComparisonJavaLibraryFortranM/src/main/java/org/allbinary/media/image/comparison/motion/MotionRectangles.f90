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
module MotionRectangles_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ImageComparisonResult_m
  implicit none

  type, extends(JObject) :: MotionRectangles
    character(len=:), allocatable :: f_name
    class(BasicArrayList), pointer :: f_rectangleVector => null()
    class(ImageComparisonResult), pointer :: f_imageComparisonResult => null()
    integer(4) :: f_MAX_PIXEL_DISTANCE_THRESHOLD = 0
  contains
    procedure :: jm_getVector_0 => MotionRectangles_jm_getVector_0
    procedure :: jm_setVector_1 => MotionRectangles_jm_setVector_1
    procedure :: jm_getName_0 => MotionRectangles_jm_getName_0
    procedure :: jm_getImageComparisonResult_0 => MotionRectangles_jm_getImageComparisonResult_0
    procedure :: jm_setImageComparisonResult_1 => MotionRectangles_jm_setImageComparisonResult_1
  end type


contains

  function MotionRectangles_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectangles), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectangles)
      jresult => object
    end select
  end function

  recursive function MotionRectangles_jnew_2(j_name, j_imageComparisonResult) result(this)
    character(len=*), intent(in) :: j_name
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
    class(MotionRectangles), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MotionRectangles'
    this%f_name = ''
    
    
    
    this%f_MAX_PIXEL_DISTANCE_THRESHOLD = 2
        this%f_name = j_name
        call this%jm_setImageComparisonResult_1(j_imageComparisonResult)
        call this%jm_setVector_1(BasicArrayListD_jnew_0())
  end function

  recursive function MotionRectangles_jm_getVector_0(this) result(jresult)
    class(MotionRectangles), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_rectangleVector
        return
  end function

  recursive subroutine MotionRectangles_jm_setVector_1(this, j_rectangleVector)
    class(MotionRectangles), target :: this
    class(BasicArrayList), target, optional :: j_rectangleVector
        this%f_rectangleVector => j_rectangleVector
  end subroutine

  recursive function MotionRectangles_jm_getName_0(this) result(jresult)
    class(MotionRectangles), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function MotionRectangles_jm_getImageComparisonResult_0(this) result(jresult)
    class(MotionRectangles), target :: this
    class(ImageComparisonResult), pointer :: jresult
        jresult => this%f_imageComparisonResult
        return
  end function

  recursive subroutine MotionRectangles_jm_setImageComparisonResult_1(this, j_imageComparisonResult)
    class(MotionRectangles), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
        this%f_imageComparisonResult => j_imageComparisonResult
  end subroutine
end module MotionRectangles_m

