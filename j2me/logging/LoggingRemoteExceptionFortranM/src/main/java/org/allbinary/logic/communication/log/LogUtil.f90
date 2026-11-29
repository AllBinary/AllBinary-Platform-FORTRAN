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
  use IOException_m
  use XmlRpcException_m
  use CommonSeps_m
  use StringMaker_m
  use AbeClientInformationInterface_m
  use SpecialMessageUtil_m
  use CommonStrings_m
  use TimeDelayHelper_m
  use ABHashtable_m
  use System_m
  use Log_m
  use LogFormatUtil_m
  use XmlRpcRemoteLogClient_m
  use String_m
  use Class_m
  implicit none

  type, extends(JObject) :: LogUtil
    character(len=:), allocatable :: f_MESSAGE
    logical :: f_isFirstException = .false.
    class(TimeDelayHelper), pointer :: f_timeDelayHelper => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(StringMaker), pointer :: f_stringBuffer => null()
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
    this%f_MESSAGE = ''
    this%f_MESSAGE = 'message'
    this%f_isFirstException = .true.
    this%f_timeDelayHelper => TimeDelayHelper_jnew_1(200000)
    
    this%f_stringBuffer => StringMaker_jnew_0()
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
    continue
  end subroutine

  recursive subroutine LogUtil_jm_putFS_3(this, j_specialMessage, j_className, j_functionName)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    continue
  end subroutine

  recursive subroutine LogUtil_jm_put_4(this, j_specialMessage, j_anyType, j_functionName, j_exception)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    class(ABHashtable), pointer :: j_hashtable
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(CommonStrings), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    class(LogFormatUtil), pointer :: jtemp8
    class(CommonSeps), pointer :: jtemp9
    class(SpecialMessageUtil), pointer :: jtemp10
    class(XmlRpcRemoteLogClient), pointer :: jtemp11
    logical :: jsc_N70640
    logical :: jsc_N70758
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_exception)) then
            jtemp2 = JR_className(j_exception)
            jtemp1 = jtemp2
            if ((JR_compareTo(jtemp1, 'XmlRpcException'%jm_getName_0()) == 0)) then
                return
            end if
            jtemp4 = JR_className(j_exception)
            jtemp3 = jtemp4
            if ((JR_compareTo(jtemp3, 'IOException'%jm_getName_0()) == 0)) then
                return
            end if
            jsc_N70640 = this%f_isFirstException
            if (.not. jsc_N70640) then
                jsc_N70640 = this%f_timeDelayHelper%jm_isTimeTNT_0()
            end if
            if (jsc_N70640) then
                jtemp5 => CommonStrings_jm_getInstance_0()
                j_className = jtemp5%f_EMPTY
                this%f_isFirstException = .false.
                jsc_N70758 = present(j_anyType)
                if (jsc_N70758) then
                    jtemp6 = JR_className(j_anyType)
                    jsc_N70758 = .true.
                end if
                if (jsc_N70758) then
                    jtemp7 = JR_className(j_anyType)
                    j_className = jtemp7
                end if
                jtemp8 => LogFormatUtil_jm_getInstance_0()
                j_message = jtemp8%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
                continue ! try
                    call JR_println('Eeeek')
                    if ((.not. associated(this%f_abeClientInformation))) then
                        error stop JR_toString(JR_newJObject('RuntimeException'))
                    end if
                    j_hashtable => this%f_abeClientInformation%jm_toHashtable_0()
                    jdiscardRef => this%f_stringBuffer%jm_delete_2(0, this%f_stringBuffer%jm_length_0())
                    jdiscardRef => this%f_stringBuffer%jm_append_1(j_message)
                    jtemp9 => CommonSeps_jm_getInstance_0()
                    jdiscardRef => this%f_stringBuffer%jm_append_1(jtemp9%f_SPACE)
                    jtemp10 => SpecialMessageUtil_jm_getInstance_0()
                    jdiscardRef => this%f_stringBuffer%jm_append_1(jtemp10%jm_get_0())
                    jdiscardRef => j_hashtable%jm_put_2(this%f_MESSAGE, this%f_stringBuffer%jm_toString_0())
                    jtemp11 => XmlRpcRemoteLogClient_jnew_1(this%f_abeClientInformation)
                    jdiscardRef => jtemp11%jm_get_1(j_hashtable)
            end if
        end if
  end subroutine
end module LogUtil_m

