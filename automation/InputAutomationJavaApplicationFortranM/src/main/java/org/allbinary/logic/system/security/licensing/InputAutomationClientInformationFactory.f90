! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.logic.system.security.licensing
module InputAutomationClientInformationFactory_m
  use JR_m
  use InputAutomationClientInformation_m
  implicit none

  type, extends(JObject) :: InputAutomationClientInformationFactory
  end type

  class(InputAutomationClientInformation), pointer, save :: InputAutomationClientInformationFactory_jcell_instance => null()
  logical, save :: InputAutomationClientInformationFactory_jset_instance = .false.

contains

  function InputAutomationClientInformationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationClientInformationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationClientInformationFactory)
      jresult => object
    end select
  end function

  function InputAutomationClientInformationFactory_jstatic_instance() result(jresult)
    class(InputAutomationClientInformation), pointer :: jresult
    if (.not. InputAutomationClientInformationFactory_jset_instance) then
      InputAutomationClientInformationFactory_jset_instance = .true.
      InputAutomationClientInformationFactory_jcell_instance => InputAutomationClientInformation_jnew_0()
    end if
    jresult => InputAutomationClientInformationFactory_jcell_instance
  end function

  subroutine InputAutomationClientInformationFactory_jsetstatic_instance(jvalue)
    class(InputAutomationClientInformation), target, optional :: jvalue
    InputAutomationClientInformationFactory_jset_instance = .true.
    if (present(jvalue)) then
      InputAutomationClientInformationFactory_jcell_instance => jvalue
    else
      InputAutomationClientInformationFactory_jcell_instance => null()
    end if
  end subroutine

  function InputAutomationClientInformationFactory_jnew_0() result(this)
    class(InputAutomationClientInformationFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationClientInformationFactory'
  end function

  recursive function InputAutomationClientInformationFactory_jm_getInstance_0() result(jresult)
    class(InputAutomationClientInformation), pointer :: jresult
        jresult => InputAutomationClientInformationFactory_jstatic_instance()
        return
  end function
end module InputAutomationClientInformationFactory_m

