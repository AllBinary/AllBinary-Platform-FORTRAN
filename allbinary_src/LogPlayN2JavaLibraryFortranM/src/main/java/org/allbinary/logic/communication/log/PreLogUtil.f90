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
module PreLogUtil_m
  use JR_m
  use CommonSeps_m
  use CommonStrings_m
  use StringMaker_m
  use StringUtil_m
  use PlayN_m
  use LogFormatUtil_m
  implicit none

  type, extends(JObject) :: PreLogUtil
  end type

  character(len=:), allocatable, save :: PreLogUtil_jcell_LOG_SUCCESS
  logical, save :: PreLogUtil_jset_LOG_SUCCESS = .false.

contains

  function PreLogUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreLogUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreLogUtil)
      jresult => object
    end select
  end function

  function PreLogUtil_jstatic_LOG_SUCCESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PreLogUtil_jset_LOG_SUCCESS) then
      PreLogUtil_jset_LOG_SUCCESS = .true.
      PreLogUtil_jcell_LOG_SUCCESS = 'org.allbinary: '
    end if
    jresult = PreLogUtil_jcell_LOG_SUCCESS
  end function

  subroutine PreLogUtil_jsetstatic_LOG_SUCCESS(jvalue)
    character(len=*), intent(in) :: jvalue
    PreLogUtil_jset_LOG_SUCCESS = .true.
    PreLogUtil_jcell_LOG_SUCCESS = jvalue
  end subroutine

  recursive function PreLogUtil_jnew_0() result(this)
    class(PreLogUtil), pointer :: this
    allocate(this)
    this%jclass = 'PreLogUtil'
        continue
  end function

  recursive subroutine PreLogUtil_jm_put_3(j_specialMessage, j_anyType, j_functionName)
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    class(CommonStrings), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(CommonSeps), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(LogFormatUtil), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(PlayN), pointer :: jtemp10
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
        jtemp6 => CommonSeps_jm_getInstance_0()
        jtemp5 => StringMaker_jnew_0()
        jtemp7 => StringUtil_jm_getInstance_0()
        jtemp4 => jtemp5%jm_append_1(j_className)
        jtemp3 => jtemp4%jm_append_1(jtemp6%f_FORWARD_SLASH)
        jtemp2 => jtemp3%jm_append_1(jtemp7%jm_toString_1(j_anyType))
        j_className = jtemp2%jm_toString_0()
        jtemp8 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp8%jm_getS_3(j_className, j_functionName, j_specialMessage)
        jtemp10 => PlayN_jm_getInstance_0()
        jtemp9 => jtemp10%jm_log_0()
        call jtemp9%jm_debug_1((PreLogUtil_jstatic_LOG_SUCCESS() // j_message))
  end subroutine

  recursive subroutine PreLogUtil_jm_putOE_4(j_specialMessage, j_anyType, j_functionName, j_exception)
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_message
    class(CommonStrings), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(CommonSeps), pointer :: jtemp16
    class(StringUtil), pointer :: jtemp17
    class(LogFormatUtil), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(PlayN), pointer :: jtemp20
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
            jtemp11 => CommonStrings_jm_getInstance_0()
            j_className = jtemp11%f_EMPTY
        end if
        jtemp16 => CommonSeps_jm_getInstance_0()
        jtemp15 => StringMaker_jnew_0()
        jtemp17 => StringUtil_jm_getInstance_0()
        jtemp14 => jtemp15%jm_append_1(j_className)
        jtemp13 => jtemp14%jm_append_1(jtemp16%f_FORWARD_SLASH)
        jtemp12 => jtemp13%jm_append_1(jtemp17%jm_toString_1(j_anyType))
        j_className = jtemp12%jm_toString_0()
        jtemp18 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp18%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
        jtemp20 => PlayN_jm_getInstance_0()
        jtemp19 => jtemp20%jm_log_0()
        call jtemp19%jm_error_2((PreLogUtil_jstatic_LOG_SUCCESS() // j_message), j_exception)
  end subroutine

  recursive subroutine PreLogUtil_jm_putS_3(j_specialMessage, j_className, j_functionName)
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    character(len=:), allocatable :: j_message
    class(LogFormatUtil), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(PlayN), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp21 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp21%jm_getS_3(j_className, j_functionName, j_specialMessage)
        jtemp23 => PlayN_jm_getInstance_0()
        jtemp22 => jtemp23%jm_log_0()
        call jtemp22%jm_debug_1((PreLogUtil_jstatic_LOG_SUCCESS() // j_message))
  end subroutine

  recursive subroutine PreLogUtil_jm_putSE_4(j_specialMessage, j_className, j_functionName, j_exception)
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_message
    class(LogFormatUtil), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(PlayN), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp24 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp24%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
        jtemp26 => PlayN_jm_getInstance_0()
        jtemp25 => jtemp26%jm_log_0()
        call jtemp25%jm_error_2((PreLogUtil_jstatic_LOG_SUCCESS() // j_message), j_exception)
  end subroutine

  recursive function PreLogUtil_jm_getClassName_1(j_anyType) result(jresult)
    class(JObject), target, optional :: j_anyType
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: PreLogUtil.getClassName'
  end function
end module PreLogUtil_m

