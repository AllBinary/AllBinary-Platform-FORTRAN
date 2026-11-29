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
! package org.allbinary.input.automation.robot
module NullInputRobot_m
  use JR_m
  use BufferedImage_m
  use AbstractInputRobot_m
  use PointFactory_m
  use LogUtil_m
  use Integer_m
  use InputRobotInterface_m
  use Point_m
  use Rectangle_m
  use Color_m
  implicit none

  type, extends(AbstractInputRobot) :: NullInputRobot
  contains
    procedure :: jm_getName_0 => NullInputRobot_jm_getName_0
    procedure :: jm_getHelpSet_0 => NullInputRobot_jm_getHelpSet_0
    procedure :: jm_getMousePoint_0 => NullInputRobot_jm_getMousePoint_0
    procedure :: jm_keyPress_1 => NullInputRobot_jm_keyPress_1
    procedure :: jm_keyRelease_1 => NullInputRobot_jm_keyRelease_1
    procedure :: jm_mouseMove_2 => NullInputRobot_jm_mouseMove_2
    procedure :: jm_mousePress_1 => NullInputRobot_jm_mousePress_1
    procedure :: jm_mouseRelease_1 => NullInputRobot_jm_mouseRelease_1
    procedure :: jm_createScreenCapture_1 => NullInputRobot_jm_createScreenCapture_1
    procedure :: jm_delay_1 => NullInputRobot_jm_delay_1
    procedure :: jm_getAutoDelay_0 => NullInputRobot_jm_getAutoDelay_0
    procedure :: jm_getPixelColor_2 => NullInputRobot_jm_getPixelColor_2
    procedure :: jm_isAutoWaitForIdle_0 => NullInputRobot_jm_isAutoWaitForIdle_0
    procedure :: jm_mouseWheel_1 => NullInputRobot_jm_mouseWheel_1
    procedure :: jm_setAutoDelay_1 => NullInputRobot_jm_setAutoDelay_1
    procedure :: jm_setAutoWaitForIdle_1 => NullInputRobot_jm_setAutoWaitForIdle_1
    procedure :: jm_toString_0 => NullInputRobot_jm_toString_0
    procedure :: jm_waitForIdle_0 => NullInputRobot_jm_waitForIdle_0
    procedure :: jm_mouseMove_1 => NullInputRobot_jm_mouseMove_1
    procedure :: jm_mouseMoveToTarget_1 => NullInputRobot_jm_mouseMoveToTarget_1
    procedure :: jm_mouseMoveToTarget_3 => NullInputRobot_jm_mouseMoveToTarget_3
  end type

  ! NullInputRobot used as a InputRobotInterface
  type, extends(InputRobotInterface) :: NullInputRobot_jas_InputRobotInterface
    class(NullInputRobot), pointer :: jtarget => null()
  contains
    procedure :: jm_getName_0 => NullInputRobot_jas_InputRobotInterface_jm_getName_0
    procedure :: jm_getHelpSet_0 => NullInputRobot_jas_InputRobotInterface_jm_getHelpSet_0
    procedure :: jm_getMousePoint_0 => NullInputRobot_jas_InputRobotInterface_jm_getMousePoint_0
    procedure :: jm_keyPress_1 => NullInputRobot_jas_InputRobotInterface_jm_keyPress_1
    procedure :: jm_keyRelease_1 => NullInputRobot_jas_InputRobotInterface_jm_keyRelease_1
    procedure :: jm_mouseMove_2 => NullInputRobot_jas_InputRobotInterface_jm_mouseMove_2
    procedure :: jm_mousePress_1 => NullInputRobot_jas_InputRobotInterface_jm_mousePress_1
    procedure :: jm_mouseRelease_1 => NullInputRobot_jas_InputRobotInterface_jm_mouseRelease_1
    procedure :: jm_createScreenCapture_1 => NullInputRobot_jas_InputRobotInterface_jm_createScreenCapture_1
    procedure :: jm_delay_1 => NullInputRobot_jas_InputRobotInterface_jm_delay_1
    procedure :: jm_getAutoDelay_0 => NullInputRobot_jas_InputRobotInterface_jm_getAutoDelay_0
    procedure :: jm_getPixelColor_2 => NullInputRobot_jas_InputRobotInterface_jm_getPixelColor_2
    procedure :: jm_isAutoWaitForIdle_0 => NullInputRobot_jas_InputRobotInterface_jm_isAutoWaitForIdle_0
    procedure :: jm_mouseWheel_1 => NullInputRobot_jas_InputRobotInterface_jm_mouseWheel_1
    procedure :: jm_setAutoDelay_1 => NullInputRobot_jas_InputRobotInterface_jm_setAutoDelay_1
    procedure :: jm_setAutoWaitForIdle_1 => NullInputRobot_jas_InputRobotInterface_jm_setAutoWaitForIdle_1
    procedure :: jm_toString_0 => NullInputRobot_jas_InputRobotInterface_jm_toString_0
    procedure :: jm_waitForIdle_0 => NullInputRobot_jas_InputRobotInterface_jm_waitForIdle_0
    procedure :: jm_mouseMove_1 => NullInputRobot_jas_InputRobotInterface_jm_mouseMove_1
    procedure :: jm_mouseMoveToTarget_1 => NullInputRobot_jas_InputRobotInterface_jm_mouseMoveToTarget_1
    procedure :: jm_mouseMoveToTarget_3 => NullInputRobot_jas_InputRobotInterface_jm_mouseMoveToTarget_3
  end type

  character(len=:), allocatable, save :: NullInputRobot_jcell_LIBRARY_NAME
  logical, save :: NullInputRobot_jset_LIBRARY_NAME = .false.
  character(len=:), allocatable, save :: NullInputRobot_jcell_NAME
  logical, save :: NullInputRobot_jset_NAME = .false.

contains

  function NullInputRobot_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullInputRobot), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullInputRobot)
      jresult => object
    class is (NullInputRobot_jas_InputRobotInterface)
      jresult => object%jtarget
    end select
  end function

  function NullInputRobot_jas_InputRobotInterface_jnew(object) result(jresult)
    class(NullInputRobot), target :: object
    class(NullInputRobot_jas_InputRobotInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NullInputRobot'
    jresult%jtarget => object
  end function

  recursive function NullInputRobot_jas_InputRobotInterface_jm_getName_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getName_0()
  end function

  recursive function NullInputRobot_jas_InputRobotInterface_jm_getHelpSet_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(HelpSet), pointer :: jresult
    jresult => this%jtarget%jm_getHelpSet_0()
  end function

  recursive function NullInputRobot_jas_InputRobotInterface_jm_getMousePoint_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(Point), pointer :: jresult
    jresult => this%jtarget%jm_getMousePoint_0()
  end function

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_keyPress_1(this, j_keycode)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_keycode
    call this%jtarget%jm_keyPress_1(j_keycode)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_keyRelease_1(this, j_keycode)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_keycode
    call this%jtarget%jm_keyRelease_1(j_keycode)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseMove_2(this, j_x, j_y)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    call this%jtarget%jm_mouseMove_2(j_x, j_y)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mousePress_1(this, j_buttons)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_buttons
    call this%jtarget%jm_mousePress_1(j_buttons)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseRelease_1(this, j_buttons)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_buttons
    call this%jtarget%jm_mouseRelease_1(j_buttons)
  end subroutine

  recursive function NullInputRobot_jas_InputRobotInterface_jm_createScreenCapture_1(this, j_screenRect) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_screenRect
    class(BufferedImage), pointer :: jresult
    jresult => this%jtarget%jm_createScreenCapture_1(j_screenRect)
  end function

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_delay_1(this, j_ms)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_ms
    call this%jtarget%jm_delay_1(j_ms)
  end subroutine

  recursive function NullInputRobot_jas_InputRobotInterface_jm_getAutoDelay_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getAutoDelay_0()
  end function

  recursive function NullInputRobot_jas_InputRobotInterface_jm_getPixelColor_2(this, j_x, j_y) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Color), pointer :: jresult
    jresult => this%jtarget%jm_getPixelColor_2(j_x, j_y)
  end function

  recursive function NullInputRobot_jas_InputRobotInterface_jm_isAutoWaitForIdle_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isAutoWaitForIdle_0()
  end function

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseWheel_1(this, j_wheelAmt)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_wheelAmt
    call this%jtarget%jm_mouseWheel_1(j_wheelAmt)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_setAutoDelay_1(this, j_ms)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    integer(4), value :: j_ms
    call this%jtarget%jm_setAutoDelay_1(j_ms)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_setAutoWaitForIdle_1(this, j_isOn)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    logical, value :: j_isOn
    call this%jtarget%jm_setAutoWaitForIdle_1(j_isOn)
  end subroutine

  recursive function NullInputRobot_jas_InputRobotInterface_jm_toString_0(this) result(jresult)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_toString_0()
  end function

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_waitForIdle_0(this)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    call this%jtarget%jm_waitForIdle_0()
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseMove_1(this, j_point)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(Point), target, optional :: j_point
    call this%jtarget%jm_mouseMove_1(j_point)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseMoveToTarget_1(this, j_rectangle)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    call this%jtarget%jm_mouseMoveToTarget_1(j_rectangle)
  end subroutine

  recursive subroutine NullInputRobot_jas_InputRobotInterface_jm_mouseMoveToTarget_3(this, j_rectangle, j_x, j_y)
    class(NullInputRobot_jas_InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    call this%jtarget%jm_mouseMoveToTarget_3(j_rectangle, j_x, j_y)
  end subroutine

  function NullInputRobot_jstatic_LIBRARY_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NullInputRobot_jset_LIBRARY_NAME) then
      NullInputRobot_jset_LIBRARY_NAME = .true.
      NullInputRobot_jcell_LIBRARY_NAME = 'null'
    end if
    jresult = NullInputRobot_jcell_LIBRARY_NAME
  end function

  subroutine NullInputRobot_jsetstatic_LIBRARY_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    NullInputRobot_jset_LIBRARY_NAME = .true.
    NullInputRobot_jcell_LIBRARY_NAME = jvalue
  end subroutine

  function NullInputRobot_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NullInputRobot_jset_NAME) then
      NullInputRobot_jset_NAME = .true.
      NullInputRobot_jcell_NAME = 'NULL'
    end if
    jresult = NullInputRobot_jcell_NAME
  end function

  subroutine NullInputRobot_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    NullInputRobot_jset_NAME = .true.
    NullInputRobot_jcell_NAME = jvalue
  end subroutine

  recursive function NullInputRobot_jnew_0() result(this)
    class(NullInputRobot), pointer :: this
    allocate(this)
    this%jclass = 'NullInputRobot'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function NullInputRobot_jm_getName_0(this) result(jresult)
    class(NullInputRobot), target :: this
    character(len=:), allocatable :: jresult
        jresult = NullInputRobot_jstatic_NAME()
        return
  end function

  recursive function NullInputRobot_jm_getHelpSet_0(this) result(jresult)
    class(NullInputRobot), target :: this
    class(HelpSet), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NullInputRobot_jm_getMousePoint_0(this) result(jresult)
    class(NullInputRobot), target :: this
    class(Point), pointer :: jresult
        jresult => PointFactory_jm_getInstance_2(0, 0)
        return
  end function

  recursive subroutine NullInputRobot_jm_keyPress_1(this, j_keycode)
    class(NullInputRobot), target :: this
    integer(4), value :: j_keycode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('KeyCode: ' // JR_toString(j_keycode)), this, 'keyPress')
  end subroutine

  recursive subroutine NullInputRobot_jm_keyRelease_1(this, j_keycode)
    class(NullInputRobot), target :: this
    integer(4), value :: j_keycode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('KeyCode: ' // JR_toString(j_keycode)), this, 'keyRelease')
  end subroutine

  recursive subroutine NullInputRobot_jm_mouseMove_2(this, j_x, j_y)
    class(NullInputRobot), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(((('X: ' // JR_toString(j_x)) // ' Y: ') // JR_toString(j_y)), this, 'mouseMove')
  end subroutine

  recursive subroutine NullInputRobot_jm_mousePress_1(this, j_buttons)
    class(NullInputRobot), target :: this
    integer(4), value :: j_buttons
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Buttons: ' // JR_toString(j_buttons)), this, 'mousePress')
  end subroutine

  recursive subroutine NullInputRobot_jm_mouseRelease_1(this, j_buttons)
    class(NullInputRobot), target :: this
    integer(4), value :: j_buttons
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(('Buttons: ' // JR_toString(j_buttons)), this, 'mouseRelease')
  end subroutine

  recursive function NullInputRobot_jm_createScreenCapture_1(this, j_screenRect) result(jresult)
    class(NullInputRobot), target :: this
    class(Rectangle), target, optional :: j_screenRect
    class(BufferedImage), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine NullInputRobot_jm_delay_1(this, j_ms)
    class(NullInputRobot), target :: this
    integer(4), value :: j_ms
    continue
  end subroutine

  recursive function NullInputRobot_jm_getAutoDelay_0(this) result(jresult)
    class(NullInputRobot), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function NullInputRobot_jm_getPixelColor_2(this, j_x, j_y) result(jresult)
    class(NullInputRobot), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Color), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NullInputRobot_jm_isAutoWaitForIdle_0(this) result(jresult)
    class(NullInputRobot), target :: this
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine NullInputRobot_jm_mouseWheel_1(this, j_wheelAmt)
    class(NullInputRobot), target :: this
    integer(4), value :: j_wheelAmt
    continue
  end subroutine

  recursive subroutine NullInputRobot_jm_setAutoDelay_1(this, j_ms)
    class(NullInputRobot), target :: this
    integer(4), value :: j_ms
    continue
  end subroutine

  recursive subroutine NullInputRobot_jm_setAutoWaitForIdle_1(this, j_isOn)
    class(NullInputRobot), target :: this
    logical, value :: j_isOn
    continue
  end subroutine

  recursive function NullInputRobot_jm_toString_0(this) result(jresult)
    class(NullInputRobot), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'DirectXWindowsInputRobot'
        return
  end function

  recursive subroutine NullInputRobot_jm_waitForIdle_0(this)
    class(NullInputRobot), target :: this
    continue
  end subroutine

  recursive subroutine NullInputRobot_jm_mouseMove_1(this, j_point)
    class(NullInputRobot), target :: this
    class(Point), target, optional :: j_point
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbstractInputRobot%jm_mouseMove_1(j_point)
  end subroutine

  recursive subroutine NullInputRobot_jm_mouseMoveToTarget_1(this, j_rectangle)
    class(NullInputRobot), target :: this
    class(Rectangle), target, optional :: j_rectangle
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbstractInputRobot%jm_mouseMoveToTarget_1(j_rectangle)
  end subroutine

  recursive subroutine NullInputRobot_jm_mouseMoveToTarget_3(this, j_rectangle, j_x, j_y)
    class(NullInputRobot), target :: this
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%AbstractInputRobot%jm_mouseMoveToTarget_3(j_rectangle, j_x, j_y)
  end subroutine
end module NullInputRobot_m

function NullInputRobot_jnew_0_jext() result(this)
  use NullInputRobot_m, only: JObject, NullInputRobot_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NullInputRobot_jnew_0()
end function

