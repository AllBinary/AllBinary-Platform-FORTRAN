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
! package org.allbinary.logic.system.security.licensing
module ServiceClientInformationInterfaceFactory_m
  use JR_m
  use TestClientInformation_m
  use AbeClientInformationInterface_m
  implicit none

  type, extends(JObject) :: ServiceClientInformationInterfaceFactory
  end type

  class(TestClientInformation), pointer, save :: ServiceClientInformationInterfaceFactory_jcell_instance => null()
  logical, save :: ServiceClientInformationInterfaceFactory_jset_instance = .false.

contains

  function ServiceClientInformationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ServiceClientInformationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ServiceClientInformationInterfaceFactory)
      jresult => object
    end select
  end function

  function ServiceClientInformationInterfaceFactory_jstatic_instance() result(jresult)
    class(TestClientInformation), pointer :: jresult
    if (.not. ServiceClientInformationInterfaceFactory_jset_instance) then
      ServiceClientInformationInterfaceFactory_jset_instance = .true.
      ServiceClientInformationInterfaceFactory_jcell_instance => TestClientInformation_jnew_0()
    end if
    jresult => ServiceClientInformationInterfaceFactory_jcell_instance
  end function

  subroutine ServiceClientInformationInterfaceFactory_jsetstatic_instance(jvalue)
    class(TestClientInformation), target, optional :: jvalue
    ServiceClientInformationInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      ServiceClientInformationInterfaceFactory_jcell_instance => jvalue
    else
      ServiceClientInformationInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  function ServiceClientInformationInterfaceFactory_jnew_0() result(this)
    class(ServiceClientInformationInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'ServiceClientInformationInterfaceFactory'
  end function

  recursive function ServiceClientInformationInterfaceFactory_jm_getInstance_0() result(jresult)
    class(AbeClientInformationInterface), pointer :: jresult
        jresult => ServiceClientInformationInterfaceFactory_jstatic_instance()
        return
  end function
end module ServiceClientInformationInterfaceFactory_m

