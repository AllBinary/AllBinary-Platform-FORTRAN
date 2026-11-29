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
module InputRobot_m
  use JR_m
  use BufferedImage_m
  use PointHelper_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use Integer_m
  use InputRobotInterface_m
  use Robot_m
  use GraphicsDevice_m
  use MouseInfo_m
  use Point_m
  use Rectangle_m
  use Color_m
  implicit none

  type, extends(InputRobotInterface) :: InputRobot
    class(LogUtil), pointer :: f_logUtil => null()
    class(Robot), pointer :: f_robot => null()
  contains
    procedure :: jm_getName_0 => InputRobot_jm_getName_0
    procedure :: jm_getHelpSet_0 => InputRobot_jm_getHelpSet_0
    procedure :: jm_getMousePoint_0 => InputRobot_jm_getMousePoint_0
    procedure :: jm_mouseMoveToTarget_3 => InputRobot_jm_mouseMoveToTarget_3
    procedure :: jm_mouseMove_1 => InputRobot_jm_mouseMove_1
    procedure :: jm_mouseMove_2 => InputRobot_jm_mouseMove_2
    procedure :: jm_mouseMoveToTarget_1 => InputRobot_jm_mouseMoveToTarget_1
    procedure :: jm_createScreenCapture_1 => InputRobot_jm_createScreenCapture_1
    procedure :: jm_delay_1 => InputRobot_jm_delay_1
    procedure :: jm_getAutoDelay_0 => InputRobot_jm_getAutoDelay_0
    procedure :: jm_getPixelColor_2 => InputRobot_jm_getPixelColor_2
    procedure :: jm_isAutoWaitForIdle_0 => InputRobot_jm_isAutoWaitForIdle_0
    procedure :: jm_keyPress_1 => InputRobot_jm_keyPress_1
    procedure :: jm_keyRelease_1 => InputRobot_jm_keyRelease_1
    procedure :: jm_mouseMove_2b => InputRobot_jm_mouseMove_2b
    procedure :: jm_mousePress_1 => InputRobot_jm_mousePress_1
    procedure :: jm_mouseRelease_1 => InputRobot_jm_mouseRelease_1
    procedure :: jm_mouseWheel_1 => InputRobot_jm_mouseWheel_1
    procedure :: jm_setAutoDelay_1 => InputRobot_jm_setAutoDelay_1
    procedure :: jm_setAutoWaitForIdle_1 => InputRobot_jm_setAutoWaitForIdle_1
    procedure :: jm_toString_0 => InputRobot_jm_toString_0
    procedure :: jm_waitForIdle_0 => InputRobot_jm_waitForIdle_0
    procedure :: jm_on_0 => InputRobot_jm_on_0
    procedure :: jm_off_0 => InputRobot_jm_off_0
  end type

  character(len=:), allocatable, save :: InputRobot_jcell_NAME
  logical, save :: InputRobot_jset_NAME = .false.

contains

  function InputRobot_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputRobot), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputRobot)
      jresult => object
    end select
  end function

  function InputRobot_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputRobot_jset_NAME) then
      InputRobot_jset_NAME = .true.
      InputRobot_jcell_NAME = 'Java Robot'
    end if
    jresult = InputRobot_jcell_NAME
  end function

  subroutine InputRobot_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InputRobot_jset_NAME = .true.
    InputRobot_jcell_NAME = jvalue
  end subroutine

  recursive function InputRobot_jnew_1(j_graphicsDevice) result(this)
    class(GraphicsDevice), target, optional :: j_graphicsDevice
    class(InputRobot), pointer :: this
    allocate(this)
    this%jclass = 'InputRobot'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_robot => Robot_jnew_1(j_graphicsDevice)
  end function

  recursive function InputRobot_jm_getName_0(this) result(jresult)
    class(InputRobot), target :: this
    character(len=:), allocatable :: jresult
        jresult = InputRobot_jstatic_NAME()
        return
  end function

  recursive function InputRobot_jm_getHelpSet_0(this) result(jresult)
    class(InputRobot), target :: this
    class(HelpSet), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InputRobot_jm_getMousePoint_0(this) result(jresult)
    class(InputRobot), target :: this
    class(Point), pointer :: jresult
    class(Point), pointer :: j_point
    class(JObject), pointer :: jtemp1
        jtemp1 => MouseInfo_jm_getPointerInfo_0()
        j_point => jtemp1%jm_getLocation_0()
        jresult => j_point
        return
  end function

  recursive subroutine InputRobot_jm_mouseMoveToTarget_3(this, j_rectangle, j_x, j_y)
    class(InputRobot), target :: this
    class(Rectangle), target, optional :: j_rectangle
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Point), pointer :: j_point
    character(len=:), allocatable :: j_message
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringUtil), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_point => PointHelper_jm_getCenterPoint_1(j_rectangle)
        call this%f_robot%jm_mouseMove_2((j_point%f_x + j_x), (j_point%f_y + j_y))
        jtemp8 => StringMaker_jnew_0()
        jtemp7 => jtemp8%jm_append_1('Moved Mouse To: x: ')
        jtemp6 => jtemp7%jm_appendint_1(j_point%f_x)
        jtemp5 => jtemp6%jm_append_1(' y: ')
        jtemp9 => StringUtil_jm_getInstance_0()
        jtemp4 => jtemp5%jm_appendint_1(j_point%f_y)
        jtemp3 => jtemp4%jm_append_1(' in the middle of: ')
        jtemp2 => jtemp3%jm_append_1(jtemp9%jm_toString_1(j_rectangle))
        j_message = jtemp2%jm_toString_0()
        call this%f_logUtil%jm_putF_3(j_message, this, 'moveMouseToTarget')
  end subroutine

  recursive subroutine InputRobot_jm_mouseMove_1(this, j_point)
    class(InputRobot), target :: this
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
  end subroutine

  recursive subroutine InputRobot_jm_mouseMove_2(this, j_x, j_y)
    class(InputRobot), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    character(len=:), allocatable :: j_message
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_mouseMove_2(j_x, j_y)
        jtemp14 => StringMaker_jnew_0()
        jtemp13 => jtemp14%jm_append_1('Moved Mouse To: x: ')
        jtemp12 => jtemp13%jm_appendint_1(j_x)
        jtemp11 => jtemp12%jm_append_1(' y: ')
        jtemp10 => jtemp11%jm_appendint_1(j_y)
        j_message = jtemp10%jm_toString_0()
        call this%f_logUtil%jm_putF_3(j_message, this, 'moveMouse')
  end subroutine

  recursive subroutine InputRobot_jm_mouseMoveToTarget_1(this, j_rectangle)
    class(InputRobot), target :: this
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

  recursive function InputRobot_jm_createScreenCapture_1(this, j_screenRect) result(jresult)
    class(InputRobot), target :: this
    class(Rectangle), target, optional :: j_screenRect
    class(BufferedImage), pointer :: jresult
        jresult => this%f_robot%jm_createScreenCapture_1(j_screenRect)
        return
  end function

  recursive subroutine InputRobot_jm_delay_1(this, j_ms)
    class(InputRobot), target :: this
    integer(4), value :: j_ms
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_delay_1(j_ms)
  end subroutine

  recursive function InputRobot_jm_getAutoDelay_0(this) result(jresult)
    class(InputRobot), target :: this
    integer(4) :: jresult
        jresult = this%f_robot%jm_getAutoDelay_0()
        return
  end function

  recursive function InputRobot_jm_getPixelColor_2(this, j_x, j_y) result(jresult)
    class(InputRobot), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Color), pointer :: jresult
        jresult => this%f_robot%jm_getPixelColor_2(j_x, j_y)
        return
  end function

  recursive function InputRobot_jm_isAutoWaitForIdle_0(this) result(jresult)
    class(InputRobot), target :: this
    logical :: jresult
        jresult = this%f_robot%jm_isAutoWaitForIdle_0()
        return
  end function

  recursive subroutine InputRobot_jm_keyPress_1(this, j_keycode)
    class(InputRobot), target :: this
    integer(4), value :: j_keycode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_keyPress_1(j_keycode)
  end subroutine

  recursive subroutine InputRobot_jm_keyRelease_1(this, j_keycode)
    class(InputRobot), target :: this
    integer(4), value :: j_keycode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_keyRelease_1(j_keycode)
  end subroutine

  recursive subroutine InputRobot_jm_mouseMove_2b(this, j_x, j_y)
    class(InputRobot), target :: this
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
        call this%f_robot%jm_mouseMove_2b(j_x, j_y)
  end subroutine

  recursive subroutine InputRobot_jm_mousePress_1(this, j_buttons)
    class(InputRobot), target :: this
    integer(4), value :: j_buttons
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_mousePress_1(j_buttons)
  end subroutine

  recursive subroutine InputRobot_jm_mouseRelease_1(this, j_buttons)
    class(InputRobot), target :: this
    integer(4), value :: j_buttons
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_mouseRelease_1(j_buttons)
  end subroutine

  recursive subroutine InputRobot_jm_mouseWheel_1(this, j_wheelAmt)
    class(InputRobot), target :: this
    integer(4), value :: j_wheelAmt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_mouseWheel_1(j_wheelAmt)
  end subroutine

  recursive subroutine InputRobot_jm_setAutoDelay_1(this, j_ms)
    class(InputRobot), target :: this
    integer(4), value :: j_ms
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_setAutoDelay_1(j_ms)
  end subroutine

  recursive subroutine InputRobot_jm_setAutoWaitForIdle_1(this, j_isOn)
    class(InputRobot), target :: this
    logical, value :: j_isOn
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_setAutoWaitForIdle_1(j_isOn)
  end subroutine

  recursive function InputRobot_jm_toString_0(this) result(jresult)
    class(InputRobot), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_robot%jm_toString_0()
        return
  end function

  recursive subroutine InputRobot_jm_waitForIdle_0(this)
    class(InputRobot), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_robot%jm_waitForIdle_0()
  end subroutine

  recursive subroutine InputRobot_jm_on_0(this)
    class(InputRobot), target :: this
    continue
  end subroutine

  recursive subroutine InputRobot_jm_off_0(this)
    class(InputRobot), target :: this
    continue
  end subroutine
end module InputRobot_m

