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
! package org.allbinary.logic.communication.log
module LogUtil_m
  use JR_m
  use CommonStrings_m
  use PlayN_m
  use LogFormatUtil_m
  use Log_m
  use PreLogUtil_m
  implicit none

  type, extends(JObject) :: LogUtil
    class(LogFormatUtil), pointer :: f_logFormatUtil => null()
    character(len=:), allocatable :: f_LOG_SUCCESS
  contains
    procedure :: jm_putL_1 => LogUtil_jm_putL_1
    procedure :: jm_putF_3 => LogUtil_jm_putF_3
    procedure :: jm_putFS_3 => LogUtil_jm_putFS_3
    procedure :: jm_put_4 => LogUtil_jm_put_4
  end type

  class(LogUtil), pointer, save :: LogUtil_jcell_instance => null()
  logical, save :: LogUtil_jset_instance = .false.

contains

  function LogUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogUtil)
      jresult => object
    end select
  end function

  function LogUtil_jstatic_instance() result(jresult)
    class(LogUtil), pointer :: jresult
    if (.not. LogUtil_jset_instance) then
      LogUtil_jset_instance = .true.
      LogUtil_jcell_instance => LogUtil_jnew_0()
    end if
    jresult => LogUtil_jcell_instance
  end function

  subroutine LogUtil_jsetstatic_instance(jvalue)
    class(LogUtil), target, optional :: jvalue
    LogUtil_jset_instance = .true.
    if (present(jvalue)) then
      LogUtil_jcell_instance => jvalue
    else
      LogUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function LogUtil_jnew_0() result(this)
    class(LogUtil), pointer :: this
    allocate(this)
    this%jclass = 'LogUtil'
    this%f_LOG_SUCCESS = ''
    this%f_logFormatUtil => LogFormatUtil_jm_getInstance_0()
    this%f_LOG_SUCCESS = 'org.allbinary: '
        continue
  end function

  recursive function LogUtil_jm_getInstance_0() result(jresult)
    class(LogUtil), pointer :: jresult
        jresult => LogUtil_jstatic_instance()
        return
  end function

  recursive subroutine LogUtil_jm_putL_1(this, j_log)
    class(LogUtil), target :: this
    class(Log), target, optional :: j_log
    character(len=:), allocatable :: j_specialMessage
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_functionName
    class(JObject), pointer :: j_exception
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. present(j_log))) then
            return
        end if
        j_specialMessage = j_log%jm_getSpecialMessage_0()
        j_anyType => j_log%jm_getObject_0()
        j_functionName = j_log%jm_getFunctionName_0()
        j_exception => j_log%jm_getThrowable_0()
        call this%jm_put_4(j_specialMessage, j_anyType, j_functionName, j_exception)
  end subroutine

  recursive subroutine LogUtil_jm_putF_3(this, j_specialMessage, j_anyType, j_functionName)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    class(PlayN), pointer :: j_playN
    class(CommonStrings), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_className = PreLogUtil_jm_getClassName_1(j_anyType)
        if (.false.) then
            jtemp1 => CommonStrings_jm_getInstance_0()
            j_className = jtemp1%f_EMPTY
        end if
        j_message = this%f_logFormatUtil%jm_getS_3(j_className, j_functionName, j_specialMessage)
        j_playN => PlayN_jm_getInstance_0()
        jtemp2 => j_playN%jm_log_0()
        call jtemp2%jm_debug_1((this%f_LOG_SUCCESS // j_message))
  end subroutine

  recursive subroutine LogUtil_jm_putFS_3(this, j_specialMessage, j_className, j_functionName)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: j_message
    class(PlayN), pointer :: j_playN
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_message = this%f_logFormatUtil%jm_getS_3(j_className, j_functionName, j_specialMessage)
        j_playN => PlayN_jm_getInstance_0()
        jtemp3 => j_playN%jm_log_0()
        call jtemp3%jm_debug_1((this%f_LOG_SUCCESS // j_message))
  end subroutine

  recursive subroutine LogUtil_jm_put_4(this, j_specialMessage, j_anyType, j_functionName, j_exception)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    class(PlayN), pointer :: j_playN
    class(CommonStrings), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_className = PreLogUtil_jm_getClassName_1(j_anyType)
        if (.false.) then
            jtemp4 => CommonStrings_jm_getInstance_0()
            j_className = jtemp4%f_EMPTY
        end if
        j_message = this%f_logFormatUtil%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
        j_playN => PlayN_jm_getInstance_0()
        if (present(j_exception)) then
            jtemp6 => j_playN%jm_log_0()
            call jtemp6%jm_error_2((this%f_LOG_SUCCESS // j_message), j_exception)
        else
            jtemp5 => j_playN%jm_log_0()
            call jtemp5%jm_debug_1((this%f_LOG_SUCCESS // j_message))
        end if
  end subroutine
end module LogUtil_m

