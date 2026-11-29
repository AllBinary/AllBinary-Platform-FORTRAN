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
! package org.allbinary.input.automation
module AbstractInputRobot_m
  use JR_m
  use LogUtil_m
  use Integer_m
  use Point_m
  use PointHelper_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: AbstractInputRobot
    class(LogUtil), pointer :: f_logUtil => null()
    class(HelpSet), pointer :: f_helpSet => null()
  contains
    procedure :: jm_getHelpSet_0 => AbstractInputRobot_jm_getHelpSet_0
    procedure :: jm_mouseMove_1 => AbstractInputRobot_jm_mouseMove_1
    procedure :: jm_mouseMoveToTarget_3 => AbstractInputRobot_jm_mouseMoveToTarget_3
    procedure :: jm_mouseMoveToTarget_1 => AbstractInputRobot_jm_mouseMoveToTarget_1
    procedure :: jm_mouseMove_2 => AbstractInputRobot_jm_mouseMove_2
    procedure :: jm_setHelpSet_1 => AbstractInputRobot_jm_setHelpSet_1
  end type


contains

  function AbstractInputRobot_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbstractInputRobot), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbstractInputRobot)
      jresult => object
    end select
  end function

  recursive function AbstractInputRobot_jnew_1(j_helpSet) result(this)
    class(HelpSet), target, optional :: j_helpSet
    class(AbstractInputRobot), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AbstractInputRobot'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setHelpSet_1(j_helpSet)
  end function

  recursive function AbstractInputRobot_jm_getHelpSet_0(this) result(jresult)
    class(AbstractInputRobot), target :: this
    class(HelpSet), pointer :: jresult
        jresult => this%f_helpSet
        return
  end function

  recursive subroutine AbstractInputRobot_jm_mouseMove_1(this, j_point)
    class(AbstractInputRobot), target :: this
    class(Point), target, optional :: j_point
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_mouseMove_2(j_point%f_x, j_point%f_y)
        call this%f_logUtil%jm_putF_3(((('Moved Mouse To: x: ' // JR_intString(j_point%f_x)) // ' y: ') // JR_intString(j_point%f_y)), this, 'moveMouse')
  end subroutine

  recursive subroutine AbstractInputRobot_jm_mouseMoveToTarget_3(this, j_rectangle, j_x, j_y)
    class(AbstractInputRobot), target :: this
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Point), pointer :: j_point
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_point => PointHelper_jm_getCenterPoint_1(j_rectangle)
        call this%jm_mouseMove_2((j_point%f_x + j_x), (j_point%f_y + j_y))
        call this%f_logUtil%jm_putF_3(((((('Moved Mouse To: x: ' // JR_intString(j_point%f_x)) // ' y: ') // JR_intString(j_point%f_y)) // ' in the middle of: ') // JR_toString(j_rectangle)), this, 'moveMouseToTarget')
  end subroutine

  recursive subroutine AbstractInputRobot_jm_mouseMoveToTarget_1(this, j_rectangle)
    class(AbstractInputRobot), target :: this
    class(Rectangle), target, optional :: j_rectangle
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_mouseMoveToTarget_3(j_rectangle, 0, 0)
  end subroutine

  recursive subroutine AbstractInputRobot_jm_mouseMove_2(this, j_x, j_y)
    class(AbstractInputRobot), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine AbstractInputRobot_jm_setHelpSet_1(this, j_helpSet)
    class(AbstractInputRobot), target :: this
    class(HelpSet), target, optional :: j_helpSet
        this%f_helpSet => j_helpSet
  end subroutine
end module AbstractInputRobot_m

