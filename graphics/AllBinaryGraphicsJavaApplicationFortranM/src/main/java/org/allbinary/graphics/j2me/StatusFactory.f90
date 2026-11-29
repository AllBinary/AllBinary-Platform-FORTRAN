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
! package org.allbinary.graphics.j2me
module StatusFactory_m
  use JR_m
  use LogUtil_m
  use MyFrame_m
  implicit none

  type, extends(JObject) :: StatusFactory
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_SETSTATUS
    character(len=:), allocatable :: f_STATUS_LABEL
  contains
    procedure :: jm_setStatusNoLog_1 => StatusFactory_jm_setStatusNoLog_1
    procedure :: jm_setStatus_1 => StatusFactory_jm_setStatus_1
  end type

  class(StatusFactory), pointer, save :: StatusFactory_jcell_instance => null()
  logical, save :: StatusFactory_jset_instance = .false.

contains

  function StatusFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StatusFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StatusFactory)
      jresult => object
    end select
  end function

  function StatusFactory_jstatic_instance() result(jresult)
    class(StatusFactory), pointer :: jresult
    if (.not. StatusFactory_jset_instance) then
      StatusFactory_jset_instance = .true.
      StatusFactory_jcell_instance => StatusFactory_jnew_0()
    end if
    jresult => StatusFactory_jcell_instance
  end function

  subroutine StatusFactory_jsetstatic_instance(jvalue)
    class(StatusFactory), target, optional :: jvalue
    StatusFactory_jset_instance = .true.
    if (present(jvalue)) then
      StatusFactory_jcell_instance => jvalue
    else
      StatusFactory_jcell_instance => null()
    end if
  end subroutine

  function StatusFactory_jnew_0() result(this)
    class(StatusFactory), pointer :: this
    allocate(this)
    this%jclass = 'StatusFactory'
    this%f_SETSTATUS = ''
    this%f_STATUS_LABEL = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_SETSTATUS = 'setStatus'
    this%f_STATUS_LABEL = 'Status: '
  end function

  recursive function StatusFactory_jm_getInstance_0() result(jresult)
    class(StatusFactory), pointer :: jresult
        jresult => StatusFactory_jstatic_instance()
        return
  end function

  recursive subroutine StatusFactory_jm_setStatusNoLog_1(this, j_status)
    class(StatusFactory), target :: this
    character(len=*), intent(in) :: j_status
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => MyFrame_jstatic_statusJLabel())
        call jstaticref1%jm_setText_1(j_status)
        end associate
  end subroutine

  recursive subroutine StatusFactory_jm_setStatus_1(this, j_status)
    class(StatusFactory), target :: this
    character(len=*), intent(in) :: j_status
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setStatusNoLog_1(j_status)
        call this%f_logUtil%jm_putF_3((this%f_STATUS_LABEL // j_status), this, this%f_SETSTATUS)
  end subroutine
end module StatusFactory_m

