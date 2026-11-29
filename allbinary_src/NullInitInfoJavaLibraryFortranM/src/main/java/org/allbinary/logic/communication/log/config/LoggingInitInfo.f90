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
! package org.allbinary.logic.communication.log.config
module LoggingInitInfo_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogConfig_m
  implicit none

  type, extends(JObject) :: LoggingInitInfo
  contains
    procedure :: jm_isValid_0 => LoggingInitInfo_jm_isValid_0
    procedure :: jm_getNumberOfLogConfigs_0 => LoggingInitInfo_jm_getNumberOfLogConfigs_0
    procedure :: jm_toString_0 => LoggingInitInfo_jm_toString_0
  end type

  class(BasicArrayList), pointer, save :: LoggingInitInfo_jcell_logConfigInfoList => null()
  logical, save :: LoggingInitInfo_jset_logConfigInfoList = .false.
  logical, save :: LoggingInitInfo_jcell_hasRead
  logical, save :: LoggingInitInfo_jset_hasRead = .false.

contains

  function LoggingInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LoggingInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LoggingInitInfo)
      jresult => object
    end select
  end function

  function LoggingInitInfo_jstatic_logConfigInfoList() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. LoggingInitInfo_jset_logConfigInfoList) then
      LoggingInitInfo_jset_logConfigInfoList = .true.
      LoggingInitInfo_jcell_logConfigInfoList => null()
    end if
    jresult => LoggingInitInfo_jcell_logConfigInfoList
  end function

  subroutine LoggingInitInfo_jsetstatic_logConfigInfoList(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    LoggingInitInfo_jset_logConfigInfoList = .true.
    if (present(jvalue)) then
      LoggingInitInfo_jcell_logConfigInfoList => jvalue
    else
      LoggingInitInfo_jcell_logConfigInfoList => null()
    end if
  end subroutine

  function LoggingInitInfo_jstatic_hasRead() result(jresult)
    logical :: jresult
    if (.not. LoggingInitInfo_jset_hasRead) then
      LoggingInitInfo_jset_hasRead = .true.
      LoggingInitInfo_jcell_hasRead = .false.
    end if
    jresult = LoggingInitInfo_jcell_hasRead
  end function

  subroutine LoggingInitInfo_jsetstatic_hasRead(jvalue)
    logical, value :: jvalue
    LoggingInitInfo_jset_hasRead = .true.
    LoggingInitInfo_jcell_hasRead = jvalue
  end subroutine

  recursive function LoggingInitInfo_jnew_0() result(this)
    class(LoggingInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'LoggingInitInfo'
        continue
  end function

  recursive subroutine LoggingInitInfo_jm_write_0()
        continue ! try
            call LoggingInitInfo_jsetstatic_hasRead(.false.)
  end subroutine

  recursive subroutine LoggingInitInfo_jm_read_0()
        continue ! try
            continue
  end subroutine

  recursive subroutine LoggingInitInfo_jm_setHasRead_1(j_value)
    logical, value :: j_value
        call LoggingInitInfo_jsetstatic_hasRead(j_value)
  end subroutine

  recursive subroutine LoggingInitInfo_jm_updateIfNeeded_0()
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. LoggingInitInfo_jstatic_hasRead())) then
            call LoggingInitInfo_jm_read_0()
            call LoggingInitInfo_jsetstatic_hasRead(.true.)
            if ((.not. associated(LoggingInitInfo_jstatic_logConfigInfoList()))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
  end subroutine

  recursive function LoggingInitInfo_jm_isValid_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    logical :: jresult
        continue ! try
            jresult = .true.
            return
  end function

  recursive subroutine LoggingInitInfo_jm_set_1(j_logConfigInfoList)
    class(BasicArrayList), target, optional :: j_logConfigInfoList
        call LoggingInitInfo_jsetstatic_logConfigInfoList(j_logConfigInfoList)
  end subroutine

  recursive function LoggingInitInfo_jm_get_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LoggingInitInfo_jm_updateIfNeeded_0()
        jresult => LoggingInitInfo_jstatic_logConfigInfoList()
        return
  end function

  recursive function LoggingInitInfo_jm_getTypeList_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_allLogTypeVector
    integer(4) :: j_size
    class(LogConfig), pointer :: j_logConfigInfo
    class(BasicArrayList), pointer :: j_logTypeVector
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LoggingInitInfo_jm_updateIfNeeded_0()
        j_allLogTypeVector => BasicArrayListD_jnew_0()
        associate (jstaticref1 => LoggingInitInfo_jstatic_logConfigInfoList())
        j_size = jstaticref1%jm_size_0()
        end associate
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref2 => LoggingInitInfo_jstatic_logConfigInfoList())
            j_logConfigInfo => LogConfig_jcast(jstaticref2%f_objectArray((j_index) + 1)%v)
            end associate
            j_logTypeVector => j_logConfigInfo%jm_getTypeVector_0()
            if (j_logConfigInfo%jm_isEnabled_0()) then
                jdiscardBoolean = j_allLogTypeVector%jm_addAllList_1(j_logTypeVector)
            end if
            j_index = j_index + 1
        end do
        jresult => j_allLogTypeVector
        return
  end function

  recursive function LoggingInitInfo_jm_getNumberOfLogConfigs_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    integer(4) :: jresult
        associate (jstaticref3 => LoggingInitInfo_jstatic_logConfigInfoList())
        jresult = jstaticref3%jm_size_0()
        end associate
        return
  end function

  recursive function LoggingInitInfo_jm_toString_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    character(len=:), allocatable :: jresult
        continue ! try
            jresult = null()
            return
  end function
end module LoggingInitInfo_m

