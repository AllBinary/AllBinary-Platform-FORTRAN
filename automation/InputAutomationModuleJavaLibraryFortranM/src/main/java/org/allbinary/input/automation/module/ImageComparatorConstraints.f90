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
! package org.allbinary.input.automation.module
module ImageComparatorConstraints_m
  use JR_m
  use Color_m
  use Rectangle_m
  use BufferedImage_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use RectangleCollisionUtil_m
  use GPoint_m
  use LogUtil_m
  use ImageComparatorConstraintsInterface_m
  implicit none

  type, extends(ImageComparatorConstraintsInterface) :: ImageComparatorConstraints
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_avoidVector => null()
    integer(4) :: f_maxNonMatchingPixelDeltas = 0
    integer(4) :: f_doImageComparisonEveryNthFrame = 0
  contains
    procedure :: jm_getAvoidVector_0 => ImageComparatorConstraints_jm_getAvoidVector_0
    procedure :: jm_isColorAllowed_3 => ImageComparatorConstraints_jm_isColorAllowed_3
    procedure :: jm_isCollisionWithAvoidRectangles_1 => ImageComparatorConstraints_jm_isCollisionWithAvoidRectangles_1
    procedure :: jm_isCollisionWithAvoidRectangles_1b => ImageComparatorConstraints_jm_isCollisionWithAvoidRectangles_1b
    procedure :: jm_setAvoidVector_1 => ImageComparatorConstraints_jm_setAvoidVector_1
    procedure :: jm_getMaxNonMatchingPixelDeltas_0 => ImageComparatorConstraints_jm_getMaxNonMatchingPixelDeltas_0
    procedure :: jm_setMaxNonMatchingPixelDeltas_1 => ImageComparatorConstraints_jm_setMaxNonMatchingPixelDeltas_1
    procedure :: jm_isFrameAllowed_1 => ImageComparatorConstraints_jm_isFrameAllowed_1
    procedure :: jm_isImageValid_1 => ImageComparatorConstraints_jm_isImageValid_1
    procedure :: jm_log_0 => ImageComparatorConstraints_jm_log_0
  end type


contains

  function ImageComparatorConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparatorConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparatorConstraints)
      jresult => object
    end select
  end function

  recursive function ImageComparatorConstraints_jnew_1(j_doImageComparisonEveryNthFrame) result(this)
    integer(4), value :: j_doImageComparisonEveryNthFrame
    class(ImageComparatorConstraints), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageComparatorConstraints'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        this%f_doImageComparisonEveryNthFrame = j_doImageComparisonEveryNthFrame
        call this%jm_setAvoidVector_1(BasicArrayListD_jnew_0())
  end function

  recursive function ImageComparatorConstraints_jm_getAvoidVector_0(this) result(jresult)
    class(ImageComparatorConstraints), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_avoidVector
        return
  end function

  recursive function ImageComparatorConstraints_jm_isColorAllowed_3(this, j_frame, j_point, j_color) result(jresult)
    class(ImageComparatorConstraints), target :: this
    integer(4), value :: j_frame
    class(GPoint), target, optional :: j_point
    class(Color), target, optional :: j_color
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function ImageComparatorConstraints_jm_isCollisionWithAvoidRectangles_1(this, j_rectangle) result(jresult)
    class(ImageComparatorConstraints), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    logical :: j_isCollsionWithAvoidRectangles
    class(BasicArrayList), pointer :: j_avoidVector
    integer(4) :: j_size
    class(Rectangle), pointer :: j_avoidRectangle
    integer(4) :: j_index
        j_isCollsionWithAvoidRectangles = .false.
        j_avoidVector => this%jm_getAvoidVector_0()
        j_size = j_avoidVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_avoidRectangle => Rectangle_jcast(j_avoidVector%jm_get_1(j_index))
            if (RectangleCollisionUtil_jm_isCollision_2(j_avoidRectangle, j_rectangle)) then
                j_isCollsionWithAvoidRectangles = .true.
            end if
            j_index = j_index + 1
        end do
        jresult = j_isCollsionWithAvoidRectangles
        return
  end function

  recursive function ImageComparatorConstraints_jm_isCollisionWithAvoidRectangles_1b(this, j_point) result(jresult)
    class(ImageComparatorConstraints), target :: this
    class(GPoint), target, optional :: j_point
    logical :: jresult
    logical :: j_isCollsionWithAvoidRectangles
    class(BasicArrayList), pointer :: j_avoidVector
    integer(4) :: j_size
    class(Rectangle), pointer :: j_avoidRectangle
    integer(4) :: j_index
        j_isCollsionWithAvoidRectangles = .false.
        j_avoidVector => this%jm_getAvoidVector_0()
        j_size = j_avoidVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_avoidRectangle => Rectangle_jcast(j_avoidVector%jm_get_1(j_index))
            if (RectangleCollisionUtil_jm_isCollision_2(j_avoidRectangle, j_point)) then
                j_isCollsionWithAvoidRectangles = .true.
                exit
            end if
            j_index = j_index + 1
        end do
        jresult = j_isCollsionWithAvoidRectangles
        return
  end function

  recursive subroutine ImageComparatorConstraints_jm_setAvoidVector_1(this, j_avoidVector)
    class(ImageComparatorConstraints), target :: this
    class(BasicArrayList), target, optional :: j_avoidVector
        this%f_avoidVector => j_avoidVector
  end subroutine

  recursive function ImageComparatorConstraints_jm_getMaxNonMatchingPixelDeltas_0(this) result(jresult)
    class(ImageComparatorConstraints), target :: this
    integer(4) :: jresult
        jresult = this%f_maxNonMatchingPixelDeltas
        return
  end function

  recursive subroutine ImageComparatorConstraints_jm_setMaxNonMatchingPixelDeltas_1(this, j_maxNonMatchingPixelDeltas)
    class(ImageComparatorConstraints), target :: this
    integer(4), value :: j_maxNonMatchingPixelDeltas
        this%f_maxNonMatchingPixelDeltas = j_maxNonMatchingPixelDeltas
  end subroutine

  recursive function ImageComparatorConstraints_jm_isFrameAllowed_1(this, j_frame) result(jresult)
    class(ImageComparatorConstraints), target :: this
    integer(4), value :: j_frame
    logical :: jresult
    integer(4) :: j_remainder
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_remainder = (mod(((j_frame + 1)), this%f_doImageComparisonEveryNthFrame))
        call this%f_logUtil%jm_putF_3((((((' Frame: ' // JR_intString(j_frame)) // ' remainder: ') // JR_intString(j_remainder)) // ' this.doImageComparisonEveryNthFrame: ') // JR_intString(this%f_doImageComparisonEveryNthFrame)), this, 'isCollisionWithAvoidRectangles')
        if ((j_remainder == 0)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function ImageComparatorConstraints_jm_isImageValid_1(this, j_bufferedImage) result(jresult)
    class(ImageComparatorConstraints), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine ImageComparatorConstraints_jm_log_0(this)
    class(ImageComparatorConstraints), target :: this
    class(BasicArrayList), pointer :: j_avoidVector
    integer(4) :: j_size
    class(Rectangle), pointer :: j_avoidRectangle
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_avoidVector => this%jm_getAvoidVector_0()
        j_size = j_avoidVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_avoidRectangle => Rectangle_jcast(j_avoidVector%jm_get_1(j_index))
            call this%f_logUtil%jm_putF_3(('Avoid Rectangle: ' // JR_toString(j_avoidRectangle)), this, 'log')
            j_index = j_index + 1
        end do
  end subroutine
end module ImageComparatorConstraints_m

