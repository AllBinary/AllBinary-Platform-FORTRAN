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
! package org.allbinary.logic.communication.log.config.type
module LogConfigTypeData_m
  use JR_m
  implicit none

  type, extends(JObject) :: LogConfigTypeData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
  end type

  class(LogConfigTypeData), pointer, save :: LogConfigTypeData_jcell_instance => null()
  logical, save :: LogConfigTypeData_jset_instance = .false.

contains

  function LogConfigTypeData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigTypeData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigTypeData)
      jresult => object
    end select
  end function

  function LogConfigTypeData_jstatic_instance() result(jresult)
    class(LogConfigTypeData), pointer :: jresult
    if (.not. LogConfigTypeData_jset_instance) then
      LogConfigTypeData_jset_instance = .true.
      LogConfigTypeData_jcell_instance => LogConfigTypeData_jnew_0()
    end if
    jresult => LogConfigTypeData_jcell_instance
  end function

  subroutine LogConfigTypeData_jsetstatic_instance(jvalue)
    class(LogConfigTypeData), target, optional :: jvalue
    LogConfigTypeData_jset_instance = .true.
    if (present(jvalue)) then
      LogConfigTypeData_jcell_instance => jvalue
    else
      LogConfigTypeData_jcell_instance => null()
    end if
  end subroutine

  recursive function LogConfigTypeData_jnew_0() result(this)
    class(LogConfigTypeData), pointer :: this
    allocate(this)
    this%jclass = 'LogConfigTypeData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_NAME = 'LOG_CONFIG_TYPE_NAME'
    this%f_DESCRIPTION = 'LOG_CONFIG_TYPE_DESCRIPTION'
        continue
  end function

  recursive function LogConfigTypeData_jm_getInstance_0() result(jresult)
    class(LogConfigTypeData), pointer :: jresult
        jresult => LogConfigTypeData_jstatic_instance()
        return
  end function
end module LogConfigTypeData_m

