! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module DemoLockedWithCostLayerInterfaceFactoryInterface_m
  use JR_m
  use CostLayerInterfaceFactoryInterface_m
  implicit none

  type, extends(CostLayerInterfaceFactoryInterface) :: DemoLockedWithCostLayerInterfaceFactoryInterface
  contains
    procedure :: jm_isDemoLocked_0 => DemoLockedWithCostLayerInterfaceFactoryInterface_jm_is_b2e287fc
  end type


contains

  function DemoLockedWithCostLayerInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DemoLockedWithCostLayerInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DemoLockedWithCostLayerInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function DemoLockedWithCostLayerInterfaceFactoryInterface_jnew_0() result(this)
    class(DemoLockedWithCostLayerInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'DemoLockedWithCostLayerInterfaceFactoryInterface'
  end function

  recursive function DemoLockedWithCostLayerInterfaceFactoryInterface_jm_is_b2e287fc(this) result(jresult)
    class(DemoLockedWithCostLayerInterfaceFactoryInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: DemoLockedWithCostLayerInterfaceFactoryInterface.isDemoLocked'
  end function
end module DemoLockedWithCostLayerInterfaceFactoryInterface_m

