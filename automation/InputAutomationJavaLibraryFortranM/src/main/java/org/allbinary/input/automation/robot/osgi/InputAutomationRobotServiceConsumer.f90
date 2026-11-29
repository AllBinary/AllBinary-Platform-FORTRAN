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
! package org.allbinary.input.automation.robot.osgi
module InputAutomationRobotServiceConsumer_m
  use JR_m
  use BundleContext_m
  use InputAutomationRobotServiceInterface_m
  use InputAutomationServiceConsumer_m
  use InputAutomationRobotOSGIServiceVisitor_m
  implicit none

  type, extends(InputAutomationServiceConsumer) :: InputAutomationRobotServiceConsumer
  end type


contains

  function InputAutomationRobotServiceConsumer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationRobotServiceConsumer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationRobotServiceConsumer)
      jresult => object
    end select
  end function

  recursive function InputAutomationRobotServiceConsumer_jnew_1(j_bundleContext) result(this)
    class(BundleContext), target, optional :: j_bundleContext
    class(InputAutomationRobotServiceConsumer), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationRobotServiceConsumer'
        continue ! super()
  end function
end module InputAutomationRobotServiceConsumer_m

