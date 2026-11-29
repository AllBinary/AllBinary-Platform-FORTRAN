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
! package org.allbinary.input.automation.module.osgi
module InputAutomationModuleServiceConsumer_m
  use JR_m
  use BundleContext_m
  use InputAutomationModuleServiceInterface_m
  use InputAutomationServiceConsumer_m
  use InputAutomationModuleOSGIServiceVisitor_m
  implicit none

  type, extends(InputAutomationServiceConsumer) :: InputAutomationModuleServiceConsumer
  end type


contains

  function InputAutomationModuleServiceConsumer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleServiceConsumer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleServiceConsumer)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleServiceConsumer_jnew_1(j_bundleContext) result(this)
    class(BundleContext), target, optional :: j_bundleContext
    class(InputAutomationModuleServiceConsumer), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleServiceConsumer'
        continue ! super()
  end function
end module InputAutomationModuleServiceConsumer_m

