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
  use NullUtil_m
  use LogFormatUtil_m
  use Class_m
  implicit none

  type, extends(JObject) :: PreLogUtil
  end type

  character(len=:), allocatable, save :: PreLogUtil_jcell_LABEL
  logical, save :: PreLogUtil_jset_LABEL = .false.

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

  function PreLogUtil_jstatic_LABEL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. PreLogUtil_jset_LABEL) then
      PreLogUtil_jset_LABEL = .true.
      PreLogUtil_jcell_LABEL = 'org.allbinary'
    end if
    jresult = PreLogUtil_jcell_LABEL
  end function

  subroutine PreLogUtil_jsetstatic_LABEL(jvalue)
    character(len=*), intent(in) :: jvalue
    PreLogUtil_jset_LABEL = .true.
    PreLogUtil_jcell_LABEL = jvalue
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
    class(NullUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => NullUtil_jm_getInstance_0()
        call PreLogUtil_jm_putOE_4(j_specialMessage, j_anyType, j_functionName, jtemp1%f_NULL_OBJECT)
  end subroutine

  recursive subroutine PreLogUtil_jm_putOE_4(j_specialMessage, j_anyType, j_functionName, j_exception)
    character(len=*), intent(in) :: j_specialMessage
    class(JObject), target, optional :: j_anyType
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_className
    character(len=:), allocatable :: j_actualClassName
    character(len=:), allocatable :: j_message
    character(len=:), allocatable :: jtemp2
    class(LogFormatUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_className = PreLogUtil_jstatic_LABEL()
        jtemp2 = JR_className(j_anyType)
        j_actualClassName = jtemp2
        if (.true.) then
            j_className = j_actualClassName
        end if
        jtemp3 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp3%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
        associate (jstaticref1 => android_jstatic_util())
        call jstaticref1%f_Log%jm_i_2(PreLogUtil_jstatic_LABEL(), j_message)
        end associate
  end subroutine

  recursive subroutine PreLogUtil_jm_putS_3(j_specialMessage, j_className, j_functionName)
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    class(NullUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => NullUtil_jm_getInstance_0()
        call PreLogUtil_jm_putSE_4(j_specialMessage, j_className, j_functionName, jtemp4%f_NULL_OBJECT)
  end subroutine

  recursive subroutine PreLogUtil_jm_putSE_4(j_specialMessage, j_className, j_functionName, j_exception)
    character(len=*), intent(in) :: j_specialMessage
    character(len=*), intent(in) :: j_className
    character(len=*), intent(in) :: j_functionName
    class(JObject), target, optional :: j_exception
    character(len=:), allocatable :: j_message
    class(LogFormatUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => LogFormatUtil_jm_getInstance_0()
        j_message = jtemp5%jm_get_4(j_className, j_functionName, j_specialMessage, j_exception)
        associate (jstaticref2 => android_jstatic_util())
        call jstaticref2%f_Log%jm_i_2(j_className, j_message)
        end associate
  end subroutine
end module PreLogUtil_m

