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
module ConsolidateMotionRectangles_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use MotionRectangles_m
  use MotionRectangle_m
  use Rectangle_m
  implicit none

  type, extends(MotionRectangles) :: ConsolidateMotionRectangles
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_consolidateMotionRectangles_0 => ConsolidateMotionRectangles_jm_consolidateMotionRectangles_0
    procedure :: jm_remove_1 => ConsolidateMotionRectangles_jm_remove_1
  end type

  character(len=:), allocatable, save :: ConsolidateMotionRectangles_jcell_NAME
  logical, save :: ConsolidateMotionRectangles_jset_NAME = .false.

contains

  function ConsolidateMotionRectangles_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ConsolidateMotionRectangles), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ConsolidateMotionRectangles)
      jresult => object
    end select
  end function

  function ConsolidateMotionRectangles_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ConsolidateMotionRectangles_jset_NAME) then
      ConsolidateMotionRectangles_jset_NAME = .true.
      ConsolidateMotionRectangles_jcell_NAME = 'consolidatedMotionRectangles_'
    end if
    jresult = ConsolidateMotionRectangles_jcell_NAME
  end function

  subroutine ConsolidateMotionRectangles_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ConsolidateMotionRectangles_jset_NAME = .true.
    ConsolidateMotionRectangles_jcell_NAME = jvalue
  end subroutine

  recursive function ConsolidateMotionRectangles_jnew_1(j_motionRectangles) result(this)
    class(MotionRectangles), target, optional :: j_motionRectangles
    class(ConsolidateMotionRectangles), pointer :: this
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(MotionRectangle), pointer :: j_motionRectangle
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ConsolidateMotionRectangles'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        j_vector => j_motionRectangles%jm_getVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_motionRectangle => MotionRectangle_jcast(j_vector%jm_get_1(j_index))
            jdiscardBoolean = j_vector%jm_add_1(j_motionRectangle%jm_clone_0())
            j_index = j_index + 1
        end do
        call this%jm_consolidateMotionRectangles_0()
  end function

  recursive subroutine ConsolidateMotionRectangles_jm_consolidateMotionRectangles_0(this)
    class(ConsolidateMotionRectangles), target :: this
    class(BasicArrayList), pointer :: j_vector
    class(BasicArrayList), pointer :: j_removeVector
    integer(4) :: j_size
    class(MotionRectangle), pointer :: j_motionRectangle
    class(MotionRectangle), pointer :: j_motionRectangle2
    class(Rectangle), pointer :: j_rectangle
    class(Rectangle), pointer :: j_rectangle2
    integer(4) :: j_x2
    integer(4) :: j_y2
    integer(4) :: j_rightX
    integer(4) :: j_bottomY
    integer(4) :: j_i
    integer(4) :: j_index
    logical :: jsc_N70071
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => this%jm_getVector_0()
        call this%f_logUtil%jm_putF_3(('Start - Size Before: ' // JR_intString(j_vector%jm_size_0())), this, 'consolidateMotionRectangleConstraints')
        j_removeVector => BasicArrayListD_jnew_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_motionRectangle => MotionRectangle_jcast(j_vector%jm_get_1(j_index))
            j_i = (j_index + 1)
            do while ((j_i < j_vector%jm_size_0()))
                j_motionRectangle2 => MotionRectangle_jcast(j_vector%jm_get_1(j_i))
                j_rectangle => j_motionRectangle%jm_getRectangle_0()
                j_rectangle2 => j_motionRectangle2%jm_getRectangle_0()
                j_x2 = (j_rectangle%f_x + j_rectangle%f_width)
                j_y2 = (j_rectangle%f_y + j_rectangle%f_height)
                j_rightX = (j_rectangle2%f_x + j_rectangle2%f_width)
                j_bottomY = (j_rectangle2%f_y + j_rectangle2%f_height)
                jsc_N70071 = (j_rectangle%f_x <= j_rectangle2%f_x)
                if (jsc_N70071) then
                    jsc_N70071 = (j_rectangle%f_y <= j_rectangle2%f_y)
                end if
                if (((jsc_N70071 .and. (j_x2 >= j_rightX)) .and. (j_y2 >= j_bottomY))) then
                    jdiscardBoolean = j_removeVector%jm_add_1(j_motionRectangle2)
                end if
                j_i = j_i + 1
            end do
            j_index = j_index + 1
        end do
        call this%jm_remove_1(j_removeVector)
  end subroutine

  recursive subroutine ConsolidateMotionRectangles_jm_remove_1(this, j_removeVector)
    class(ConsolidateMotionRectangles), target :: this
    class(BasicArrayList), target, optional :: j_removeVector
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => this%jm_getVector_0()
        j_size = j_removeVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            jdiscardBoolean = j_vector%jm_remove_1(j_removeVector%jm_get_1(j_index))
            j_index = j_index + 1
        end do
  end subroutine
end module ConsolidateMotionRectangles_m

