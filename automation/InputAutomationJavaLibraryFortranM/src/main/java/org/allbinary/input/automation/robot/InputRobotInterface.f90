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
module InputRobotInterface_m
  use JR_m
  use BufferedImage_m
  use Integer_m
  use Rectangle_m
  use Color_m
  use Point_m
  implicit none

  type, extends(JObject) :: InputRobotInterface
  contains
    procedure :: jm_getName_0 => InputRobotInterface_jm_getName_0
    procedure :: jm_getHelpSet_0 => InputRobotInterface_jm_getHelpSet_0
    procedure :: jm_createScreenCapture_1 => InputRobotInterface_jm_createScreenCapture_1
    procedure :: jm_delay_1 => InputRobotInterface_jm_delay_1
    procedure :: jm_getAutoDelay_0 => InputRobotInterface_jm_getAutoDelay_0
    procedure :: jm_getPixelColor_2 => InputRobotInterface_jm_getPixelColor_2
    procedure :: jm_isAutoWaitForIdle_0 => InputRobotInterface_jm_isAutoWaitForIdle_0
    procedure :: jm_keyPress_1 => InputRobotInterface_jm_keyPress_1
    procedure :: jm_keyRelease_1 => InputRobotInterface_jm_keyRelease_1
    procedure :: jm_getMousePoint_0 => InputRobotInterface_jm_getMousePoint_0
    procedure :: jm_mouseMove_2 => InputRobotInterface_jm_mouseMove_2
    procedure :: jm_mousePress_1 => InputRobotInterface_jm_mousePress_1
    procedure :: jm_mouseRelease_1 => InputRobotInterface_jm_mouseRelease_1
    procedure :: jm_mouseWheel_1 => InputRobotInterface_jm_mouseWheel_1
    procedure :: jm_setAutoDelay_1 => InputRobotInterface_jm_setAutoDelay_1
    procedure :: jm_setAutoWaitForIdle_1 => InputRobotInterface_jm_setAutoWaitForIdle_1
    procedure :: jm_toString_0 => InputRobotInterface_jm_toString_0
    procedure :: jm_waitForIdle_0 => InputRobotInterface_jm_waitForIdle_0
    procedure :: jm_mouseMove_1 => InputRobotInterface_jm_mouseMove_1
    procedure :: jm_mouseMoveToTarget_1 => InputRobotInterface_jm_mouseMoveToTarget_1
    procedure :: jm_mouseMoveToTarget_3 => InputRobotInterface_jm_mouseMoveToTarget_3
  end type


contains

  function InputRobotInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputRobotInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputRobotInterface)
      jresult => object
    end select
  end function

  function InputRobotInterface_jnew_0() result(this)
    class(InputRobotInterface), pointer :: this
    allocate(this)
    this%jclass = 'InputRobotInterface'
  end function

  recursive function InputRobotInterface_jm_getName_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.getName'
  end function

  recursive function InputRobotInterface_jm_getHelpSet_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    class(HelpSet), pointer :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.getHelpSet'
  end function

  recursive function InputRobotInterface_jm_createScreenCapture_1(this, j_screenRect) result(jresult)
    class(InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_screenRect
    class(BufferedImage), pointer :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.createScreenCapture'
  end function

  recursive subroutine InputRobotInterface_jm_delay_1(this, j_ms)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_ms
    error stop 'AbstractMethodError: InputRobotInterface.delay'
  end subroutine

  recursive function InputRobotInterface_jm_getAutoDelay_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.getAutoDelay'
  end function

  recursive function InputRobotInterface_jm_getPixelColor_2(this, j_x, j_y) result(jresult)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Color), pointer :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.getPixelColor'
  end function

  recursive function InputRobotInterface_jm_isAutoWaitForIdle_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.isAutoWaitForIdle'
  end function

  recursive subroutine InputRobotInterface_jm_keyPress_1(this, j_keycode)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_keycode
    error stop 'AbstractMethodError: InputRobotInterface.keyPress'
  end subroutine

  recursive subroutine InputRobotInterface_jm_keyRelease_1(this, j_keycode)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_keycode
    error stop 'AbstractMethodError: InputRobotInterface.keyRelease'
  end subroutine

  recursive function InputRobotInterface_jm_getMousePoint_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    class(Point), pointer :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.getMousePoint'
  end function

  recursive subroutine InputRobotInterface_jm_mouseMove_2(this, j_x, j_y)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    error stop 'AbstractMethodError: InputRobotInterface.mouseMove'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mousePress_1(this, j_buttons)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_buttons
    error stop 'AbstractMethodError: InputRobotInterface.mousePress'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mouseRelease_1(this, j_buttons)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_buttons
    error stop 'AbstractMethodError: InputRobotInterface.mouseRelease'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mouseWheel_1(this, j_wheelAmt)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_wheelAmt
    error stop 'AbstractMethodError: InputRobotInterface.mouseWheel'
  end subroutine

  recursive subroutine InputRobotInterface_jm_setAutoDelay_1(this, j_ms)
    class(InputRobotInterface), target :: this
    integer(4), value :: j_ms
    error stop 'AbstractMethodError: InputRobotInterface.setAutoDelay'
  end subroutine

  recursive subroutine InputRobotInterface_jm_setAutoWaitForIdle_1(this, j_isOn)
    class(InputRobotInterface), target :: this
    logical, value :: j_isOn
    error stop 'AbstractMethodError: InputRobotInterface.setAutoWaitForIdle'
  end subroutine

  recursive function InputRobotInterface_jm_toString_0(this) result(jresult)
    class(InputRobotInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: InputRobotInterface.toString'
  end function

  recursive subroutine InputRobotInterface_jm_waitForIdle_0(this)
    class(InputRobotInterface), target :: this
    error stop 'AbstractMethodError: InputRobotInterface.waitForIdle'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mouseMove_1(this, j_point)
    class(InputRobotInterface), target :: this
    class(Point), target, optional :: j_point
    error stop 'AbstractMethodError: InputRobotInterface.mouseMove'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mouseMoveToTarget_1(this, j_rectangle)
    class(InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    error stop 'AbstractMethodError: InputRobotInterface.mouseMoveToTarget'
  end subroutine

  recursive subroutine InputRobotInterface_jm_mouseMoveToTarget_3(this, j_rectangle, j_x, j_y)
    class(InputRobotInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    error stop 'AbstractMethodError: InputRobotInterface.mouseMoveToTarget'
  end subroutine
end module InputRobotInterface_m

