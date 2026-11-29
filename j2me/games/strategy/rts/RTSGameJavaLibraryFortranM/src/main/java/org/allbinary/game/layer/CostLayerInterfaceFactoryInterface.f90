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
module CostLayerInterfaceFactoryInterface_m
  use JR_m
  use LayerInterfaceFactoryInterface_m
  implicit none

  type, extends(LayerInterfaceFactoryInterface) :: CostLayerInterfaceFactoryInterface
  contains
    procedure :: jm_getCost_0 => CostLayerInterfaceFactoryInterface_jm_getCost_0
  end type


contains

  function CostLayerInterfaceFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CostLayerInterfaceFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CostLayerInterfaceFactoryInterface)
      jresult => object
    end select
  end function

  function CostLayerInterfaceFactoryInterface_jnew_0() result(this)
    class(CostLayerInterfaceFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CostLayerInterfaceFactoryInterface'
  end function

  recursive function CostLayerInterfaceFactoryInterface_jm_getCost_0(this) result(jresult)
    class(CostLayerInterfaceFactoryInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: CostLayerInterfaceFactoryInterface.getCost'
  end function
end module CostLayerInterfaceFactoryInterface_m

