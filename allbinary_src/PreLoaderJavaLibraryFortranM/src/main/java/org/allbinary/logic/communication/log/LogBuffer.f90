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
module LogBuffer_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use Log_m
  implicit none

  type, extends(JObject) :: LogBuffer
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayList), pointer :: f_logEntryVector => null()
  contains
    procedure :: jm_add_1 => LogBuffer_jm_add_1
    procedure :: jm_logAll_0 => LogBuffer_jm_logAll_0
  end type


contains

  function LogBuffer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogBuffer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogBuffer)
      jresult => object
    end select
  end function

  recursive function LogBuffer_jnew_0() result(this)
    class(LogBuffer), pointer :: this
    allocate(this)
    this%jclass = 'LogBuffer'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_logEntryVector => BasicArrayListD_jnew_0()
  end function

  recursive subroutine LogBuffer_jm_add_1(this, j_log)
    class(LogBuffer), target :: this
    class(Log), target, optional :: j_log
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_logEntryVector%jm_add_1(j_log)
  end subroutine

  recursive subroutine LogBuffer_jm_logAll_0(this)
    class(LogBuffer), target :: this
    integer(4) :: j_size
    class(Log), pointer :: j_log
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_logEntryVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_log => Log_jcast(this%f_logEntryVector%jm_get_1(j_index))
            call this%f_logUtil%jm_putL_1(j_log)
            j_index = j_index + 1
        end do
  end subroutine
end module LogBuffer_m

