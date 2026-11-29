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
module VehicleProperties_m
  use JR_m
  use VelocityProperties_m
  use VehicleFrictionProperties_m
  implicit none

  type, extends(JObject) :: VehicleProperties
    class(VelocityProperties), pointer :: f_velocityProperties => null()
    class(VehicleFrictionProperties), pointer :: f_vehicleFrictionProperties => null()
  contains
    procedure :: jm_getVehicleFrictionProperties_0 => VehicleProperties_jm_getVehicleFrictionProperties_0
    procedure :: jm_setVehicleFrictionProperties_1 => VehicleProperties_jm_setVehicleFrictionProperties_1
    procedure :: jm_getVelocityProperties_0 => VehicleProperties_jm_getVelocityProperties_0
  end type


contains

  function VehicleProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VehicleProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VehicleProperties)
      jresult => object
    end select
  end function

  recursive function VehicleProperties_jnew_2(j_velocityProperties, j_vehicleFrictionProperties) result(this)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(VehicleFrictionProperties), target, optional :: j_vehicleFrictionProperties
    class(VehicleProperties), pointer :: this
    allocate(this)
    this%jclass = 'VehicleProperties'
    
    
        this%f_velocityProperties => j_velocityProperties
        this%f_vehicleFrictionProperties => j_vehicleFrictionProperties
  end function

  recursive function VehicleProperties_jm_getVehicleFrictionProperties_0(this) result(jresult)
    class(VehicleProperties), target :: this
    class(VehicleFrictionProperties), pointer :: jresult
        jresult => this%f_vehicleFrictionProperties
        return
  end function

  recursive subroutine VehicleProperties_jm_setVehicleFrictionProperties_1(this, j_vehicleFrictionProperties)
    class(VehicleProperties), target :: this
    class(VehicleFrictionProperties), target, optional :: j_vehicleFrictionProperties
        this%f_vehicleFrictionProperties => j_vehicleFrictionProperties
  end subroutine

  recursive function VehicleProperties_jm_getVelocityProperties_0(this) result(jresult)
    class(VehicleProperties), target :: this
    class(VelocityProperties), pointer :: jresult
        jresult => this%f_velocityProperties
        return
  end function
end module VehicleProperties_m

