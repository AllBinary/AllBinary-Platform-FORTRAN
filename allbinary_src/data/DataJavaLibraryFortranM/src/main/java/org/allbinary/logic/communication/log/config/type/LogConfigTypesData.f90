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
module LogConfigTypesData_m
  use JR_m
  implicit none

  type, extends(JObject) :: LogConfigTypesData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_DESCRIPTION
  end type

  class(LogConfigTypesData), pointer, save :: LogConfigTypesData_jcell_instance => null()
  logical, save :: LogConfigTypesData_jset_instance = .false.

contains

  function LogConfigTypesData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigTypesData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigTypesData)
      jresult => object
    end select
  end function

  function LogConfigTypesData_jstatic_instance() result(jresult)
    class(LogConfigTypesData), pointer :: jresult
    if (.not. LogConfigTypesData_jset_instance) then
      LogConfigTypesData_jset_instance = .true.
      LogConfigTypesData_jcell_instance => LogConfigTypesData_jnew_0()
    end if
    jresult => LogConfigTypesData_jcell_instance
  end function

  subroutine LogConfigTypesData_jsetstatic_instance(jvalue)
    class(LogConfigTypesData), target, optional :: jvalue
    LogConfigTypesData_jset_instance = .true.
    if (present(jvalue)) then
      LogConfigTypesData_jcell_instance => jvalue
    else
      LogConfigTypesData_jcell_instance => null()
    end if
  end subroutine

  function LogConfigTypesData_jnew_0() result(this)
    class(LogConfigTypesData), pointer :: this
    allocate(this)
    this%jclass = 'LogConfigTypesData'
    this%f_NAME = ''
    this%f_DESCRIPTION = ''
    this%f_NAME = 'LOG_CONFIG_TYPES_NAME'
    this%f_DESCRIPTION = 'LOG_CONFIG_TYPES_DESCRIPTION'
  end function

  recursive function LogConfigTypesData_jm_getInstance_0() result(jresult)
    class(LogConfigTypesData), pointer :: jresult
        jresult => LogConfigTypesData_jstatic_instance()
        return
  end function
end module LogConfigTypesData_m

