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
module LogConfigData_m
  use JR_m
  implicit none

  type, extends(JObject) :: LogConfigData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
    character(len=:), allocatable :: f_FILE
  end type

  class(LogConfigData), pointer, save :: LogConfigData_jcell_instance => null()
  logical, save :: LogConfigData_jset_instance = .false.

contains

  function LogConfigData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigData)
      jresult => object
    end select
  end function

  function LogConfigData_jstatic_instance() result(jresult)
    class(LogConfigData), pointer :: jresult
    if (.not. LogConfigData_jset_instance) then
      LogConfigData_jset_instance = .true.
      LogConfigData_jcell_instance => LogConfigData_jnew_0()
    end if
    jresult => LogConfigData_jcell_instance
  end function

  subroutine LogConfigData_jsetstatic_instance(jvalue)
    class(LogConfigData), target, optional :: jvalue
    LogConfigData_jset_instance = .true.
    if (present(jvalue)) then
      LogConfigData_jcell_instance => jvalue
    else
      LogConfigData_jcell_instance => null()
    end if
  end subroutine

  recursive function LogConfigData_jnew_0() result(this)
    class(LogConfigData), pointer :: this
    allocate(this)
    this%jclass = 'LogConfigData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_FILE = ''
    this%f_NAME = 'LOG_CONFIG_NAME'
    this%f_DESCRIPTION = 'LOG_CONFIG_DESCRIPTION'
    this%f_FILE = 'LOG_CONFIG_FILE'
        continue
  end function

  recursive function LogConfigData_jm_getInstance_0() result(jresult)
    class(LogConfigData), pointer :: jresult
        jresult => LogConfigData_jstatic_instance()
        return
  end function
end module LogConfigData_m

