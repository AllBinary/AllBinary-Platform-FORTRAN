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
! package org.allbinary.business.context.configuration
module ContextConfigurationData_m
  use JR_m
  use CommonDataFileStrings_m
  implicit none

  type, extends(JObject) :: ContextConfigurationData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(ContextConfigurationData), pointer, save :: ContextConfigurationData_jcell_instance => null()
  logical, save :: ContextConfigurationData_jset_instance = .false.

contains

  function ContextConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfigurationData)
      jresult => object
    end select
  end function

  function ContextConfigurationData_jstatic_instance() result(jresult)
    class(ContextConfigurationData), pointer :: jresult
    if (.not. ContextConfigurationData_jset_instance) then
      ContextConfigurationData_jset_instance = .true.
      ContextConfigurationData_jcell_instance => ContextConfigurationData_jnew_0()
    end if
    jresult => ContextConfigurationData_jcell_instance
  end function

  subroutine ContextConfigurationData_jsetstatic_instance(jvalue)
    class(ContextConfigurationData), target, optional :: jvalue
    ContextConfigurationData_jset_instance = .true.
    if (present(jvalue)) then
      ContextConfigurationData_jcell_instance => jvalue
    else
      ContextConfigurationData_jcell_instance => null()
    end if
  end subroutine

  recursive function ContextConfigurationData_jnew_0() result(this)
    class(ContextConfigurationData), pointer :: this
    class(CommonDataFileStrings), pointer :: jtemp1
    class(CommonDataFileStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'ContextConfigurationData'
    this%f_NAME = ''
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_NAME = 'CONTEXT_CONFIGURATION_NAME'
    jtemp1 => CommonDataFileStrings_jm_getInstance_0()
    this%f_UNCRYPTED_EXTENSION = jtemp1%f_UNCRYPTED_EXTENSION
    jtemp2 => CommonDataFileStrings_jm_getInstance_0()
    this%f_ENCRYPTED_EXTENSION = jtemp2%f_ENCRYPTED_EXTENSION
        continue
  end function

  recursive function ContextConfigurationData_jm_getInstance_0() result(jresult)
    class(ContextConfigurationData), pointer :: jresult
        jresult => ContextConfigurationData_jstatic_instance()
        return
  end function
end module ContextConfigurationData_m

