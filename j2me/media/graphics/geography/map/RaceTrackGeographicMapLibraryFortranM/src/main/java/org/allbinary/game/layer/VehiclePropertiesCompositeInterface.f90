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
! package org.allbinary.game.layer
module VehiclePropertiesCompositeInterface_m
  use JR_m
  use VehicleProperties_m
  implicit none

  type, extends(JObject) :: VehiclePropertiesCompositeInterface
  contains
    procedure :: jm_getVehicleProperties_0 => VehiclePropertiesCompositeInterface_jm_getVehicleProperties_0
  end type


contains

  function VehiclePropertiesCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VehiclePropertiesCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VehiclePropertiesCompositeInterface)
      jresult => object
    end select
  end function

  function VehiclePropertiesCompositeInterface_jnew_0() result(this)
    class(VehiclePropertiesCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'VehiclePropertiesCompositeInterface'
  end function

  recursive function VehiclePropertiesCompositeInterface_jm_getVehicleProperties_0(this) result(jresult)
    class(VehiclePropertiesCompositeInterface), target :: this
    class(VehicleProperties), pointer :: jresult
    error stop 'AbstractMethodError: VehiclePropertiesCompositeInterface.getVehicleProperties'
  end function
end module VehiclePropertiesCompositeInterface_m

