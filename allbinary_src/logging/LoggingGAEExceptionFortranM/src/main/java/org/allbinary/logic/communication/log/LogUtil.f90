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
  use Level_m
  use Logger_m
  use CommonStrings_m
  use LogFormatUtil_m
  use PreLogUtil_m
  use Log_m
  implicit none

  type, extends(JObject) :: LogUtil
    class(Logger), pointer :: f_logger => null()
    class(LogFormatUtil), pointer :: f_logFormatUtil => null()
  contains
    procedure :: jm_init_0 => LogUtil_jm_init_0
    procedure :: jm_putL_1 => LogUtil_jm_putL_1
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
    this%f_logger => Logger_jm_getLogger_1('LogUtil'%jm_getName_0())
    this%f_logFormatUtil => LogFormatUtil_jm_getInstance_0()
        continue
  end function

  recursive function LogUtil_jm_getInstance_0() result(jresult)
    class(LogUtil), pointer :: jresult
        jresult => LogUtil_jstatic_instance()
        return
  end function

  recursive subroutine LogUtil_jm_init_0(this)
    class(LogUtil), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call PreLogUtil_jm_put_3('Loggin Initialized', this, 'init()')
  end subroutine

  recursive subroutine LogUtil_jm_putL_1(this, j_log)
    class(LogUtil), target :: this
    class(Log), target, optional :: j_log
    class(JObject), pointer :: j_exception
    character(len=:), allocatable :: j_specialMessage
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_functionName
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_clazz
    character(len=:), allocatable :: j_message
    class(CommonStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_exception => j_log%jm_getThrowable_0()
        continue ! try
            if (associated(j_exception)) then
                j_specialMessage = j_log%jm_getSpecialMessage_0()
                j_anyType => j_log%jm_getObject_0()
                j_functionName = j_log%jm_getFunctionName_0()
                jtemp1 => CommonStrings_jm_getInstance_0()
                j_className = jtemp1%f_EMPTY
                j_clazz = JR_className(j_anyType)
                if (.true.) then
                    j_className = j_clazz
                end if
                j_message = this%f_logFormatUtil%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
                call this%f_logger%jm_log_2(Level_jstatic_INFO(), j_message)
            end if
  end subroutine

  recursive subroutine LogUtil_jm_put_4(this, j_specialMessage, j_anyType, j_functionName, j_exception)
    class(LogUtil), target :: this
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_clazz
    character(len=:), allocatable :: j_message
    class(CommonStrings), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => CommonStrings_jm_getInstance_0()
            j_className = jtemp2%f_EMPTY
            j_clazz = JR_className(j_anyType)
            if (.true.) then
                j_className = j_clazz
            end if
            j_message = this%f_logFormatUtil%jm_getS_3(j_className, j_functionName, j_specialMessage)
            if (present(j_exception)) then
                call this%f_logger%jm_log_3(Level_jstatic_SEVERE(), j_message, j_exception)
            else
                call this%f_logger%jm_log_2(Level_jstatic_INFO(), j_message)
            end if
  end subroutine
end module LogUtil_m

