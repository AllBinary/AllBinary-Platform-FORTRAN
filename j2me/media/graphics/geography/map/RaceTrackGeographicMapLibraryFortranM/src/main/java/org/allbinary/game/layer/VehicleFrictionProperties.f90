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
module VehicleFrictionProperties_m
  use JR_m
  use FrictionProperties_m
  use FrictionData_m
  implicit none

  type, extends(FrictionProperties) :: VehicleFrictionProperties
    integer(4) :: f_TIRE_FRICTION_NOMINATOR = 0
    integer(4) :: f_BRAKE_FRICTION_NOMINATOR = 0
    integer(4) :: f_AIR_FRICTION_NOMINATOR = 0
    integer(4) :: f_CRASH_FRICTION_NOMINATOR = 0
  contains
    procedure :: jm_getTireFrictionNominator_0 => VehicleFrictionProperties_jm_getTireFrictionNominator_0
    procedure :: jm_getBrakeFrictionNominator_0 => VehicleFrictionProperties_jm_getBrakeFrictionNominator_0
    procedure :: jm_getAirFrictionNominator_0 => VehicleFrictionProperties_jm_getAirFrictionNominator_0
    procedure :: jm_getCrashFrictionNominator_0 => VehicleFrictionProperties_jm_getCrashFrictionNominator_0
  end type


contains

  function VehicleFrictionProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VehicleFrictionProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VehicleFrictionProperties)
      jresult => object
    end select
  end function

  recursive function VehicleFrictionProperties_jnew_4(j_tireFriction, j_brakeFriction, j_airFriction, j_crashFriction) result(this)
    integer(4), value :: j_tireFriction
    integer(4), value :: j_brakeFriction
    integer(4), value :: j_airFriction
    integer(4), value :: j_crashFriction
    class(VehicleFrictionProperties), pointer :: this
    allocate(this)
    this%jclass = 'VehicleFrictionProperties'
    
    
    
    
        this%f_TIRE_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_tireFriction)
        this%f_BRAKE_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_brakeFriction)
        this%f_AIR_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_airFriction)
        this%f_CRASH_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_crashFriction)
  end function

  recursive function VehicleFrictionProperties_jm_getTireFrictionNominator_0(this) result(jresult)
    class(VehicleFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_TIRE_FRICTION_NOMINATOR
        return
  end function

  recursive function VehicleFrictionProperties_jm_getBrakeFrictionNominator_0(this) result(jresult)
    class(VehicleFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_BRAKE_FRICTION_NOMINATOR
        return
  end function

  recursive function VehicleFrictionProperties_jm_getAirFrictionNominator_0(this) result(jresult)
    class(VehicleFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_AIR_FRICTION_NOMINATOR
        return
  end function

  recursive function VehicleFrictionProperties_jm_getCrashFrictionNominator_0(this) result(jresult)
    class(VehicleFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_CRASH_FRICTION_NOMINATOR
        return
  end function
end module VehicleFrictionProperties_m

function VehicleFrictionProperties_jnew_4_jext(p1, p2, p3, p4) result(this)
  use VehicleFrictionProperties_m, only: JObject, VehicleFrictionProperties_jnew_4
  implicit none
      integer(4), value :: p1
      integer(4), value :: p2
      integer(4), value :: p3
      integer(4), value :: p4
  class(JObject), pointer :: this
  this => VehicleFrictionProperties_jnew_4(p1, p2, p3, p4)
end function

