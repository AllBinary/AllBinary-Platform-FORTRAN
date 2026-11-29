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
module AllMotionRectangles_m
  use JR_m
  use BasicArrayList_m
  use ImageComparisonResult_m
  use PixelDelta_m
  use MotionRectangles_m
  use MotionRectangle_m
  use Rectangle_m
  use GPoint_m
  implicit none

  type, extends(MotionRectangles) :: AllMotionRectangles
  contains
    procedure :: jm_createMotionRectangles_1 => AllMotionRectangles_jm_createMotionRectangles_1
    procedure :: jm_addPixelDeltaToExistingMotionRectangle_1 => AllMotionRectangles_jm_addPixelDeltaToExistingMotionRectangle_1
    procedure :: jm_addPixelDeltaToAMotionRectangle_1 => AllMotionRectangles_jm_addPixelDeltaToAMotionRectangle_1
    procedure :: jm_shouldPixelDeltaPartOfMotionRectangle_2 => AllMotionRectangles_jm_shouldPixelDeltaPartOfMotionRectangle_2
    procedure :: jm_isPixelDeltaLikelyPartOfMotionRectangle_2 => AllMotionRectangles_jm_isPixelDeltaLikelyPartOfMotionR_8cd6506a
  end type

  character(len=:), allocatable, save :: AllMotionRectangles_jcell_NAME
  logical, save :: AllMotionRectangles_jset_NAME = .false.

contains

  function AllMotionRectangles_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllMotionRectangles), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllMotionRectangles)
      jresult => object
    end select
  end function

  function AllMotionRectangles_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AllMotionRectangles_jset_NAME) then
      AllMotionRectangles_jset_NAME = .true.
      AllMotionRectangles_jcell_NAME = 'allMotionRectangles_'
    end if
    jresult = AllMotionRectangles_jcell_NAME
  end function

  subroutine AllMotionRectangles_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    AllMotionRectangles_jset_NAME = .true.
    AllMotionRectangles_jcell_NAME = jvalue
  end subroutine

  recursive function AllMotionRectangles_jnew_1(j_imageComparisonResult) result(this)
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
    class(AllMotionRectangles), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllMotionRectangles'
        continue ! super()
        call this%jm_createMotionRectangles_1(j_imageComparisonResult)
  end function

  recursive subroutine AllMotionRectangles_jm_createMotionRectangles_1(this, j_imageComparisonInfo)
    class(AllMotionRectangles), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonInfo
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(PixelDelta), pointer :: j_pixelDelta
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => j_imageComparisonInfo%jm_getNonMatchingPixelVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_pixelDelta => PixelDelta_jcast(j_vector%jm_get_1(j_index))
            call this%jm_addPixelDeltaToAMotionRectangle_1(j_pixelDelta)
            j_index = j_index + 1
        end do
  end subroutine

  recursive function AllMotionRectangles_jm_addPixelDeltaToExistingMotionRectangle_1(this, j_pixelDelta) result(jresult)
    class(AllMotionRectangles), target :: this
    class(PixelDelta), target, optional :: j_pixelDelta
    logical :: jresult
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(MotionRectangle), pointer :: j_motionRectangle
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    integer(4) :: j_index
    class(GPoint), pointer :: jtemp1
    class(Rectangle), pointer :: jtemp2
    class(GPoint), pointer :: jtemp3
    class(Rectangle), pointer :: jtemp4
    class(Rectangle), pointer :: jtemp5
    class(Rectangle), pointer :: jtemp6
    class(Rectangle), pointer :: jtemp7
    class(Rectangle), pointer :: jtemp8
    class(Rectangle), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => this%jm_getVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_motionRectangle => MotionRectangle_jcast(j_vector%jm_get_1(j_index))
            if (this%jm_shouldPixelDeltaPartOfMotionRectangle_2(j_motionRectangle, j_pixelDelta)) then
                jtemp1 => j_pixelDelta%jm_getPoint_0()
                jtemp2 => j_motionRectangle%jm_getRectangle_0()
                j_newWidth = (jtemp1%jm_getX_0() - jtemp2%f_x)
                jtemp3 => j_pixelDelta%jm_getPoint_0()
                jtemp4 => j_motionRectangle%jm_getRectangle_0()
                j_newHeight = (jtemp3%jm_getY_0() - jtemp4%f_y)
                jtemp5 => j_motionRectangle%jm_getRectangle_0()
                if ((j_newWidth < jtemp5%f_width)) then
                    jtemp6 => j_motionRectangle%jm_getRectangle_0()
                    j_newWidth = jtemp6%f_width
                end if
                jtemp7 => j_motionRectangle%jm_getRectangle_0()
                if ((j_newHeight < jtemp7%f_height)) then
                    jtemp8 => j_motionRectangle%jm_getRectangle_0()
                    j_newHeight = jtemp8%f_height
                end if
                jtemp9 => j_motionRectangle%jm_getRectangle_0()
                call jtemp9%jm_setSize_2(j_newWidth, j_newHeight)
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive subroutine AllMotionRectangles_jm_addPixelDeltaToAMotionRectangle_1(this, j_pixelDelta)
    class(AllMotionRectangles), target :: this
    class(PixelDelta), target, optional :: j_pixelDelta
    class(Rectangle), pointer :: j_newRectangle
    class(MotionRectangle), pointer :: j_motionRectangle
    class(GPoint), pointer :: jtemp10
    class(GPoint), pointer :: jtemp11
    class(BasicArrayList), pointer :: jtemp12
    class(BasicArrayList), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%jm_addPixelDeltaToExistingMotionRectangle_1(j_pixelDelta))) then
            jtemp10 => j_pixelDelta%jm_getPoint_0()
            jtemp11 => j_pixelDelta%jm_getPoint_0()
            j_newRectangle => Rectangle_jnew_4(jtemp10%jm_getX_0(), jtemp11%jm_getY_0(), 1, 1)
            j_motionRectangle => MotionRectangle_jnew_1(j_newRectangle)
            jtemp12 => j_motionRectangle%jm_getPixelDeltaVector_0()
            jdiscardBoolean = jtemp12%jm_add_1(j_pixelDelta)
            jtemp13 => this%jm_getVector_0()
            jdiscardBoolean = jtemp13%jm_add_1(j_motionRectangle)
        end if
  end subroutine

  recursive function AllMotionRectangles_jm_shouldPixelDeltaPartOfMotionRectangle_2(this, j_motionRectangle, j_pixelDelta) result(jresult)
    class(AllMotionRectangles), target :: this
    class(MotionRectangle), target, optional :: j_motionRectangle
    class(PixelDelta), target, optional :: j_pixelDelta
    logical :: jresult
    logical :: j_isPixelLeftOfTheRectangle
    class(Rectangle), pointer :: jtemp14
    class(GPoint), pointer :: jtemp15
    class(Rectangle), pointer :: jtemp16
    class(GPoint), pointer :: jtemp17
        j_isPixelLeftOfTheRectangle = .false.
        jtemp14 => j_motionRectangle%jm_getRectangle_0()
        jtemp15 => j_pixelDelta%jm_getPoint_0()
        if ((jtemp14%f_y > jtemp15%jm_getY_0())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jtemp16 => j_motionRectangle%jm_getRectangle_0()
        jtemp17 => j_pixelDelta%jm_getPoint_0()
        if ((jtemp16%f_x > jtemp17%jm_getX_0())) then
            j_isPixelLeftOfTheRectangle = .true.
        end if
        if ((.not. j_isPixelLeftOfTheRectangle)) then
            jresult = this%jm_isPixelDeltaLikelyPartOfMotionRectangle_2(j_motionRectangle, j_pixelDelta)
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AllMotionRectangles_jm_isPixelDeltaLikelyPartOfMotionR_8cd6506a(this, j_motionRectangle, j_pixelDelta) result(jresult)
    class(AllMotionRectangles), target :: this
    class(MotionRectangle), target, optional :: j_motionRectangle
    class(PixelDelta), target, optional :: j_pixelDelta
    logical :: jresult
    integer(4) :: j_maxX
    integer(4) :: j_maxY
    integer(4) :: j_horizontalDistance
    integer(4) :: j_verticalDistance
    class(Rectangle), pointer :: jtemp18
    class(Rectangle), pointer :: jtemp19
    class(Rectangle), pointer :: jtemp20
    class(Rectangle), pointer :: jtemp21
    class(GPoint), pointer :: jtemp22
    class(GPoint), pointer :: jtemp23
        jtemp18 => j_motionRectangle%jm_getRectangle_0()
        jtemp19 => j_motionRectangle%jm_getRectangle_0()
        j_maxX = (jtemp18%f_x + jtemp19%f_width)
        jtemp20 => j_motionRectangle%jm_getRectangle_0()
        jtemp21 => j_motionRectangle%jm_getRectangle_0()
        j_maxY = (jtemp20%f_y + jtemp21%f_height)
        jtemp22 => j_pixelDelta%jm_getPoint_0()
        j_horizontalDistance = (jtemp22%jm_getX_0() - j_maxX)
        jtemp23 => j_pixelDelta%jm_getPoint_0()
        j_verticalDistance = (jtemp23%jm_getY_0() - j_maxY)
        if (((j_horizontalDistance < this%f_MAX_PIXEL_DISTANCE_THRESHOLD) .and. (j_verticalDistance < this%f_MAX_PIXEL_DISTANCE_THRESHOLD))) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module AllMotionRectangles_m

