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
! package org.allbinary.game.displayable.screen
module LicenseRegistrationTextBox_m
  use JR_m
  use Command_m
  use CommandListener_m
  use Font_m
  use Graphics_m
  use TextField_m
  use StringUtil_m
  use LogUtil_m
  use GameCommandsFactory_m
  use BasicColor_m
  use BasicColorFactory_m
  use CustomTextBox_m
  use NullPaintable_m
  use Paintable_m
  use SimpleTextPaintable_m
  use VirtualKeyboardEventHandler_m
  implicit none

  type, extends(CustomTextBox) :: LicenseRegistrationTextBox
    class(Paintable), pointer :: f_pleaseWaitPaintable => null()
    class(Paintable), pointer :: f_paintable => null()
  contains
    procedure :: jm_initCommands_1 => LicenseRegistrationTextBox_jm_initCommands_1
    procedure :: jm_open_0 => LicenseRegistrationTextBox_jm_open_0
    procedure :: jm_close_0 => LicenseRegistrationTextBox_jm_close_0
    procedure :: jm_paint_1 => LicenseRegistrationTextBox_jm_paint_1
    procedure :: jm_submit_0 => LicenseRegistrationTextBox_jm_submit_0
  end type

  class(Command), pointer, save :: LicenseRegistrationTextBox_jcell_DISPLAY_COMMAND => null()
  logical, save :: LicenseRegistrationTextBox_jset_DISPLAY_COMMAND = .false.
  class(Command), pointer, save :: LicenseRegistrationTextBox_jcell_SUBMIT_COMMAND => null()
  logical, save :: LicenseRegistrationTextBox_jset_SUBMIT_COMMAND = .false.

contains

  function LicenseRegistrationTextBox_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicenseRegistrationTextBox), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicenseRegistrationTextBox)
      jresult => object
    end select
  end function

  function LicenseRegistrationTextBox_jstatic_DISPLAY_COMMAND() result(jresult)
    class(Command), pointer :: jresult
    class(StringUtil), pointer :: jtemp1
    if (.not. LicenseRegistrationTextBox_jset_DISPLAY_COMMAND) then
      LicenseRegistrationTextBox_jset_DISPLAY_COMMAND = .true.
      jtemp1 => StringUtil_jm_getInstance_0()
    LicenseRegistrationTextBox_jcell_DISPLAY_COMMAND => Command_jnew_4('Register', jtemp1%f_EMPTY_STRING, Command_jstatic_SCREEN(), 3)
    end if
    jresult => LicenseRegistrationTextBox_jcell_DISPLAY_COMMAND
  end function

  subroutine LicenseRegistrationTextBox_jsetstatic_DISPLAY_COMMAND(jvalue)
    class(Command), target, optional :: jvalue
    LicenseRegistrationTextBox_jset_DISPLAY_COMMAND = .true.
    if (present(jvalue)) then
      LicenseRegistrationTextBox_jcell_DISPLAY_COMMAND => jvalue
    else
      LicenseRegistrationTextBox_jcell_DISPLAY_COMMAND => null()
    end if
  end subroutine

  function LicenseRegistrationTextBox_jstatic_SUBMIT_COMMAND() result(jresult)
    class(Command), pointer :: jresult
    class(StringUtil), pointer :: jtemp2
    if (.not. LicenseRegistrationTextBox_jset_SUBMIT_COMMAND) then
      LicenseRegistrationTextBox_jset_SUBMIT_COMMAND = .true.
      jtemp2 => StringUtil_jm_getInstance_0()
    LicenseRegistrationTextBox_jcell_SUBMIT_COMMAND => Command_jnew_4('Submit', jtemp2%f_EMPTY_STRING, Command_jstatic_SCREEN(), 3)
    end if
    jresult => LicenseRegistrationTextBox_jcell_SUBMIT_COMMAND
  end function

  subroutine LicenseRegistrationTextBox_jsetstatic_SUBMIT_COMMAND(jvalue)
    class(Command), target, optional :: jvalue
    LicenseRegistrationTextBox_jset_SUBMIT_COMMAND = .true.
    if (present(jvalue)) then
      LicenseRegistrationTextBox_jcell_SUBMIT_COMMAND => jvalue
    else
      LicenseRegistrationTextBox_jcell_SUBMIT_COMMAND => null()
    end if
  end subroutine

  recursive function LicenseRegistrationTextBox_jnew_3(j_cmdListener, j_backgrounBasicColor, j_foregroundBasicColor) result(this)
    class(CommandListener), target, optional :: j_cmdListener
    class(BasicColor), target, optional :: j_backgrounBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(LicenseRegistrationTextBox), pointer :: this
    class(StringUtil), pointer :: jtemp4
    class(BasicColorFactory), pointer :: jtemp3
    allocate(this)
    this%jclass = 'LicenseRegistrationTextBox'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp3 => BasicColorFactory_jm_getInstance_0()
    this%f_pleaseWaitPaintable => SimpleTextPaintable_jnew_2(this%f_commonStrings%f_PLEASE_WAIT, jtemp3%f_WHITE)
    this%f_paintable => NullPaintable_jm_getInstance_0()
        jtemp4 => StringUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine LicenseRegistrationTextBox_jm_initCommands_1(this, j_cmdListener)
    class(LicenseRegistrationTextBox), target :: this
    class(CommandListener), target, optional :: j_cmdListener
    class(GameCommandsFactory), pointer :: jtemp5
    class(GameCommandsFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_removeAllCommands_0()
        jtemp5 => GameCommandsFactory_jm_getInstance_0()
        call this%jm_addCommand_1(jtemp5%f_CLOSE_AND_SHOW_GAME_CANVAS)
        jtemp6 => GameCommandsFactory_jm_getInstance_0()
        call this%jm_addCommand_1(jtemp6%f_TOGGLE_KEYBOARD)
        call this%jm_addCommand_1(LicenseRegistrationTextBox_jstatic_SUBMIT_COMMAND())
        call this%jm_setCommandListener_1(j_cmdListener)
  end subroutine

  recursive subroutine LicenseRegistrationTextBox_jm_open_0(this)
    class(LicenseRegistrationTextBox), target :: this
    class(VirtualKeyboardEventHandler), pointer :: j_virtualKeyboardEventHandler
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_virtualKeyboardEventHandler => VirtualKeyboardEventHandler_jm_getInstance_0()
            call j_virtualKeyboardEventHandler%jm_fireEvent_1(j_virtualKeyboardEventHandler%f_SHOW_EVENT)
        call this%CustomTextBox%jm_open_0()
        this%f_paintable => NullPaintable_jm_getInstance_0()
        call this%jm_repaint_0()
  end subroutine

  recursive subroutine LicenseRegistrationTextBox_jm_close_0(this)
    class(LicenseRegistrationTextBox), target :: this
    class(VirtualKeyboardEventHandler), pointer :: j_virtualKeyboardEventHandler
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_virtualKeyboardEventHandler => VirtualKeyboardEventHandler_jm_getInstance_0()
            call j_virtualKeyboardEventHandler%jm_fireEvent_1(j_virtualKeyboardEventHandler%f_HIDE_EVENT)
        this%f_paintable => this%f_pleaseWaitPaintable
        call this%jm_repaint_0()
        call this%CustomTextBox%jm_close_0()
  end subroutine

  recursive subroutine LicenseRegistrationTextBox_jm_paint_1(this, j_g)
    class(LicenseRegistrationTextBox), target :: this
    class(Graphics), target, optional :: j_g
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%CustomTextBox%jm_paint_1(j_g)
        call this%f_paintable%jm_paint_1(j_g)
  end subroutine

  recursive subroutine LicenseRegistrationTextBox_jm_submit_0(this)
    class(LicenseRegistrationTextBox), target :: this
    class(CommandListener), pointer :: j_commandListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commandListener => this%jm_getCustomCommandListener_0()
        call j_commandListener%jm_commandAction_2(LicenseRegistrationTextBox_jstatic_SUBMIT_COMMAND(), this)
  end subroutine
end module LicenseRegistrationTextBox_m

