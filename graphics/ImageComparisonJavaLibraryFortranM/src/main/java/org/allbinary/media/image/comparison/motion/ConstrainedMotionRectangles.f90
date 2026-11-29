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
module ConstrainedMotionRectangles_m
  use JR_m
  use Rectangle_m
  use BufferedImage_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use MotionRectangles_m
  use MotionRectangleConstraintsInterface_m
  use MotionRectangle_m
  use ImageComparisonResult_m
  implicit none

  type, extends(MotionRectangles) :: ConstrainedMotionRectangles
    class(LogUtil), pointer :: f_logUtil => null()
    class(MotionRectangleConstraintsInterface), pointer :: f_motionRectangleConstraintsInterface => null()
  contains
    procedure :: jm_applyMotionRectangleConstraints_1 => ConstrainedMotionRectangles_jm_applyMotionRectangleCon_39e39670
    procedure :: jm_getMotionRectangleConstraintsInterface_0 => ConstrainedMotionRectangles_jm_getMotionRectangleConst_db69c5e4
    procedure :: jm_setMotionRectangleConstraintsInterface_1 => ConstrainedMotionRectangles_jm_setMotionRectangleConst_f0d11059
  end type

  character(len=:), allocatable, save :: ConstrainedMotionRectangles_jcell_NAME
  logical, save :: ConstrainedMotionRectangles_jset_NAME = .false.

contains

  function ConstrainedMotionRectangles_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConstrainedMotionRectangles), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConstrainedMotionRectangles)
      jresult => object
    end select
  end function

  function ConstrainedMotionRectangles_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ConstrainedMotionRectangles_jset_NAME) then
      ConstrainedMotionRectangles_jset_NAME = .true.
      ConstrainedMotionRectangles_jcell_NAME = 'constrainedMotionRectangles_'
    end if
    jresult = ConstrainedMotionRectangles_jcell_NAME
  end function

  subroutine ConstrainedMotionRectangles_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ConstrainedMotionRectangles_jset_NAME = .true.
    ConstrainedMotionRectangles_jcell_NAME = jvalue
  end subroutine

  recursive function ConstrainedMotionRectangles_jnew_2(j_motionRectangleConstraintsInterface, j_motionRectangles) result(this)
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
    class(MotionRectangles), target, optional :: j_motionRectangles
    class(ConstrainedMotionRectangles), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ConstrainedMotionRectangles'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        call this%jm_setMotionRectangleConstraintsInterface_1(j_motionRectangleConstraintsInterface)
  end function

  recursive subroutine ConstrainedMotionRectangles_jm_applyMotionRectangleCon_39e39670(this, j_motionRectangles)
    class(ConstrainedMotionRectangles), target :: this
    class(MotionRectangles), target, optional :: j_motionRectangles
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(BufferedImage), pointer :: j_bufferedImage
    class(BasicArrayList), pointer :: j_vector
    class(BasicArrayList), pointer :: j_vector2
    integer(4) :: j_size
    class(MotionRectangle), pointer :: j_motionRectangle
    class(Rectangle), pointer :: j_rectangle
    logical :: j_isTooSmall
    logical :: j_isAreaTooSmall
    logical :: j_isTooBig
    logical :: j_isValid
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp1
    class(ImageComparisonResult), pointer :: jtemp2
    class(MotionRectangleConstraintsInterface), pointer :: jtemp3
    class(MotionRectangleConstraintsInterface), pointer :: jtemp4
    class(MotionRectangleConstraintsInterface), pointer :: jtemp5
    class(MotionRectangleConstraintsInterface), pointer :: jtemp6
    class(ImageComparisonResult), pointer :: jtemp7
    logical :: jfirst1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => j_motionRectangles%jm_getVector_0()
        call this%f_logUtil%jm_putF_3(('Start - Size Before: ' // JR_intString(jtemp1%jm_size_0())), this, 'applyMotionRectangleConstraints')
        jtemp2 => j_motionRectangles%jm_getImageComparisonResult_0()
        j_bufferedImageArray = jtemp2%jm_getBufferedImages_0()
        j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((1) + 1)%v)
        j_vector => BasicArrayListD_jnew_0()
        j_vector2 => j_motionRectangles%jm_getVector_0()
        j_size = j_vector2%jm_size_0()
        j_index = 0
        jfirst1 = .true.
        do
            if (.not. jfirst1) then
                j_index = j_index + 1
            end if
            jfirst1 = .false.
            if (.not. ((j_index < j_size))) exit
            j_motionRectangle => MotionRectangle_jcast(j_vector2%jm_get_1(j_index))
            j_rectangle => j_motionRectangle%jm_getRectangle_0()
            jtemp3 => this%jm_getMotionRectangleConstraintsInterface_0()
            j_isTooSmall = jtemp3%jm_isTooSmall_1(j_rectangle)
            if (j_isTooSmall) then
                cycle
            end if
            jtemp4 => this%jm_getMotionRectangleConstraintsInterface_0()
            j_isAreaTooSmall = jtemp4%jm_isAreaTooSmall_1(j_rectangle)
            if (j_isAreaTooSmall) then
                cycle
            end if
            jtemp5 => this%jm_getMotionRectangleConstraintsInterface_0()
            j_isTooBig = jtemp5%jm_isTooBig_1(j_rectangle)
            if (j_isTooBig) then
                cycle
            end if
            jtemp7 => this%jm_getImageComparisonResult_0()
            jtemp6 => this%jm_getMotionRectangleConstraintsInterface_0()
            j_isValid = jtemp6%jm_isValid_3(jtemp7%jm_getFrameTwo_0(), j_bufferedImage, j_motionRectangle%jm_getRectangle_0())
            if ((.not. j_isValid)) then
                cycle
            end if
            if (((((.not. j_isTooSmall) .and. (.not. j_isAreaTooSmall)) .and. (.not. j_isTooBig)) .and. j_isValid)) then
                jdiscardBoolean = j_vector%jm_add_1(j_motionRectangle)
            end if
        end do
        call this%jm_setVector_1(j_vector)
  end subroutine

  recursive function ConstrainedMotionRectangles_jm_getMotionRectangleConst_db69c5e4(this) result(jresult)
    class(ConstrainedMotionRectangles), target :: this
    class(MotionRectangleConstraintsInterface), pointer :: jresult
        jresult => this%f_motionRectangleConstraintsInterface
        return
  end function

  recursive subroutine ConstrainedMotionRectangles_jm_setMotionRectangleConst_f0d11059(this, j_motionRectangleConstraintsInterface)
    class(ConstrainedMotionRectangles), target :: this
    class(MotionRectangleConstraintsInterface), target, optional :: j_motionRectangleConstraintsInterface
        this%f_motionRectangleConstraintsInterface => j_motionRectangleConstraintsInterface
  end subroutine
end module ConstrainedMotionRectangles_m

