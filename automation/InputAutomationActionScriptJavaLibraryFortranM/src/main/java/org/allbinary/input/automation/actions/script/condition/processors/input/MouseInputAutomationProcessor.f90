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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module MouseInputAutomationProcessor_m
  use JR_m
  use InputRobotInterface_m
  use LogUtil_m
  use StringMaker_m
  use CommonStrings_m
  use Thread_m
  use MouseActionScriptInputInterface_m
  use Point_m
  implicit none

  type, extends(JObject) :: MouseInputAutomationProcessor
  end type


contains

  function MouseInputAutomationProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MouseInputAutomationProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MouseInputAutomationProcessor)
      jresult => object
    end select
  end function

  recursive function MouseInputAutomationProcessor_jnew_0() result(this)
    class(MouseInputAutomationProcessor), pointer :: this
    allocate(this)
    this%jclass = 'MouseInputAutomationProcessor'
        continue
  end function

  recursive subroutine MouseInputAutomationProcessor_jm_process_1(j_mouseActionScriptInputInterface)
    class(MouseActionScriptInputInterface), target, optional :: j_mouseActionScriptInputInterface
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(Point), pointer :: jtemp6
    class(Point), pointer :: jtemp7
    class(Point), pointer :: jtemp8
    logical :: jsc_N69950
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp6 => j_mouseActionScriptInputInterface%jm_getPoint_0()
        jtemp5 => StringMaker_jnew_0()
        jtemp4 => jtemp5%jm_append_1('Start - Processing Mouse Input at: ')
        jtemp3 => jtemp4%jm_append_1(jtemp6%jm_toString_0())
        jtemp2 => jtemp3%jm_append_1(' clicks: ')
        jtemp1 => jtemp2%jm_appendint_1(j_mouseActionScriptInputInterface%jm_getButtonClicks_0())
        call j_logUtil%jm_putF_3(jtemp1%jm_toString_0(), JR_boxString('MouseInputAutomationProcessor'), j_commonStrings%f_PROCESS)
        j_inputRobotInterface => j_mouseActionScriptInputInterface%jm_getInputRobotInterface_0()
        jtemp7 => j_mouseActionScriptInputInterface%jm_getPoint_0()
        jsc_N69950 = (jtemp7%f_x /= (-1))
        if (jsc_N69950) then
            jtemp8 => j_mouseActionScriptInputInterface%jm_getPoint_0()
            jsc_N69950 = (jtemp8%f_y /= (-1))
        end if
        if (jsc_N69950) then
            call j_inputRobotInterface%jm_mouseMove_1(j_mouseActionScriptInputInterface%jm_getPoint_0())
        end if
        call Thread_jm_sleep_1(j_mouseActionScriptInputInterface%jm_getTime_0())
        if ((j_mouseActionScriptInputInterface%jm_getButtonClicks_0() /= 0)) then
            call j_inputRobotInterface%jm_mousePress_1(j_mouseActionScriptInputInterface%jm_getButtonClicks_0())
            call Thread_jm_sleep_1(j_mouseActionScriptInputInterface%jm_getTime_0())
            call j_inputRobotInterface%jm_mouseRelease_1(j_mouseActionScriptInputInterface%jm_getButtonClicks_0())
        end if
        call Thread_jm_sleep_1(j_mouseActionScriptInputInterface%jm_getTime_0())
  end subroutine
end module MouseInputAutomationProcessor_m

