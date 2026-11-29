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
module KeyboardInputAutomationProcessor_m
  use JR_m
  use InputRobotInterface_m
  use LogUtil_m
  use CommonLabels_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use Integer_m
  use Thread_m
  use KeyboardActionScriptInputInterface_m
  implicit none

  type, extends(JObject) :: KeyboardInputAutomationProcessor
  end type


contains

  function KeyboardInputAutomationProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeyboardInputAutomationProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeyboardInputAutomationProcessor)
      jresult => object
    end select
  end function

  recursive function KeyboardInputAutomationProcessor_jnew_0() result(this)
    class(KeyboardInputAutomationProcessor), pointer :: this
    allocate(this)
    this%jclass = 'KeyboardInputAutomationProcessor'
        continue
  end function

  recursive subroutine KeyboardInputAutomationProcessor_jm_process_1(j_keyActionScriptInputInterface)
    class(KeyboardActionScriptInputInterface), target, optional :: j_keyActionScriptInputInterface
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(InputRobotInterface), pointer :: j_inputRobotInterface
    integer(4), allocatable :: j_integer(:)
    class(TimeDelayHelper), pointer :: j_timeHelper
    integer(4) :: j_toLong
    integer(4) :: j_index
    class(CommonLabels), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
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
        jtemp1 => CommonLabels_jm_getInstance_0()
        call j_logUtil%jm_putF_3((jtemp1%f_START // j_keyActionScriptInputInterface%jm_toString_0()), JR_boxString('KeyInputAutomationProcessor'), j_commonStrings%f_PROCESS)
        j_inputRobotInterface => j_keyActionScriptInputInterface%jm_getInputRobotInterface_0()
        j_integer = j_keyActionScriptInputInterface%jm_getKeyArray_0()
        if ((j_keyActionScriptInputInterface%jm_getDelayBetweenKeys_0() == 0)) then
            j_index = 0
            do
                jtemp3 => j_keyActionScriptInputInterface%jm_getKeyArray_0()
                if (.not. ((j_index < size(jtemp3, 1)))) exit
                if (j_keyActionScriptInputInterface%jm_isPress_0()) then
                    call j_inputRobotInterface%jm_keyPress_1(j_integer((j_index) + 1))
                end if
                j_index = j_index + 1
            end do
            call Thread_jm_sleep_1(j_keyActionScriptInputInterface%jm_getTime_0())
            jtemp4 => j_keyActionScriptInputInterface%jm_getKeyArray_0()
            j_index = (size(jtemp4, 1) - 1)
            do while ((j_index >= 0))
                if (j_keyActionScriptInputInterface%jm_isRelease_0()) then
                    call j_inputRobotInterface%jm_keyRelease_1(j_integer((j_index) + 1))
                end if
                j_index = j_index - 1
            end do
        else
            j_index = 0
            do
                jtemp2 => j_keyActionScriptInputInterface%jm_getKeyArray_0()
                if (.not. ((j_index < size(jtemp2, 1)))) exit
                if (j_keyActionScriptInputInterface%jm_isPress_0()) then
                    call j_inputRobotInterface%jm_keyPress_1(j_integer((j_index) + 1))
                end if
                call Thread_jm_sleep_1(j_keyActionScriptInputInterface%jm_getTime_0())
                if (j_keyActionScriptInputInterface%jm_isRelease_0()) then
                    call j_inputRobotInterface%jm_keyRelease_1(j_integer((j_index) + 1))
                end if
                j_timeHelper => TimeDelayHelper_jnew_1(j_keyActionScriptInputInterface%jm_getDelayBetweenKeys_0())
                j_toLong = 0
                do while (((.not. j_timeHelper%jm_isTimeTNT_0()) .or. (j_toLong > 6000)))
                    j_toLong = j_toLong + 1
                    call Thread_jm_sleep_1(50)
                end do
                j_index = j_index + 1
            end do
        end if
  end subroutine
end module KeyboardInputAutomationProcessor_m

