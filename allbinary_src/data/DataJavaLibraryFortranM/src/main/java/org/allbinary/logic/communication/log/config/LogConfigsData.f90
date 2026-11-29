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
module LogConfigsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: LogConfigsData
    character(len=:), allocatable :: f_NAME
  end type

  class(LogConfigsData), pointer, save :: LogConfigsData_jcell_instance => null()
  logical, save :: LogConfigsData_jset_instance = .false.

contains

  function LogConfigsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigsData)
      jresult => object
    end select
  end function

  function LogConfigsData_jstatic_instance() result(jresult)
    class(LogConfigsData), pointer :: jresult
    if (.not. LogConfigsData_jset_instance) then
      LogConfigsData_jset_instance = .true.
      LogConfigsData_jcell_instance => LogConfigsData_jnew_0()
    end if
    jresult => LogConfigsData_jcell_instance
  end function

  subroutine LogConfigsData_jsetstatic_instance(jvalue)
    class(LogConfigsData), target, optional :: jvalue
    LogConfigsData_jset_instance = .true.
    if (present(jvalue)) then
      LogConfigsData_jcell_instance => jvalue
    else
      LogConfigsData_jcell_instance => null()
    end if
  end subroutine

  function LogConfigsData_jnew_0() result(this)
    class(LogConfigsData), pointer :: this
    allocate(this)
    this%jclass = 'LogConfigsData'
    this%f_NAME = ''
    this%f_NAME = 'LOG_CONFIGS_NAME'
  end function

  recursive function LogConfigsData_jm_getInstance_0() result(jresult)
    class(LogConfigsData), pointer :: jresult
        jresult => LogConfigsData_jstatic_instance()
        return
  end function
end module LogConfigsData_m

