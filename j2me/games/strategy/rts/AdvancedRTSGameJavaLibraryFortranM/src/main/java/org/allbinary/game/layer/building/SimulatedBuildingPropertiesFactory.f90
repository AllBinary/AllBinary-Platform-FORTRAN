! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.game.layer.building
module SimulatedBuildingPropertiesFactory_m
  use JR_m
  use DamageFloaters_m
  use TrackingEvent_m
  use TrackingEventHandler_m
  use NullPaintable_m
  use Paintable_m
  use StdUtil_m
  use ABHashtable_m
  use BuildingPropertiesFactory_m
  use BuildingLayer_m
  implicit none

  type, extends(BuildingPropertiesFactory) :: SimulatedBuildingPropertiesFactory
  contains
    procedure :: jm_getEfficiencyPerLevel_1 => SimulatedBuildingPropertiesFactory_jm_getEfficiencyPerLevel_1
    procedure :: jm_getDamageFloaters_1 => SimulatedBuildingPropertiesFactory_jm_getDamageFloaters_1
    procedure :: jm_getHealthBar_1 => SimulatedBuildingPropertiesFactory_jm_getHealthBar_1
    procedure :: jm_getHashtable_0 => SimulatedBuildingPropertiesFactory_jm_getHashtable_0
    procedure :: jm_getTrackingEvent_1 => SimulatedBuildingPropertiesFactory_jm_getTrackingEvent_1
  end type

  class(SimulatedBuildingPropertiesFactory), pointer, save :: SimulatedBuildingPropertiesFactory_jcell_instanceC => null()
  logical, save :: SimulatedBuildingPropertiesFactory_jset_instanceC = .false.

contains

  function SimulatedBuildingPropertiesFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimulatedBuildingPropertiesFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimulatedBuildingPropertiesFactory)
      jresult => object
    end select
  end function

  function SimulatedBuildingPropertiesFactory_jstatic_instanceC() result(jresult)
    class(SimulatedBuildingPropertiesFactory), pointer :: jresult
    if (.not. SimulatedBuildingPropertiesFactory_jset_instanceC) then
      SimulatedBuildingPropertiesFactory_jset_instanceC = .true.
      SimulatedBuildingPropertiesFactory_jcell_instanceC => SimulatedBuildingPropertiesFactory_jnew_0()
    end if
    jresult => SimulatedBuildingPropertiesFactory_jcell_instanceC
  end function

  subroutine SimulatedBuildingPropertiesFactory_jsetstatic_instanceC(jvalue)
    class(SimulatedBuildingPropertiesFactory), target, optional :: jvalue
    SimulatedBuildingPropertiesFactory_jset_instanceC = .true.
    if (present(jvalue)) then
      SimulatedBuildingPropertiesFactory_jcell_instanceC => jvalue
    else
      SimulatedBuildingPropertiesFactory_jcell_instanceC => null()
    end if
  end subroutine

  function SimulatedBuildingPropertiesFactory_jnew_0() result(this)
    class(SimulatedBuildingPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'SimulatedBuildingPropertiesFactory'
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getInstance_0() result(jresult)
    class(SimulatedBuildingPropertiesFactory), pointer :: jresult
        jresult => SimulatedBuildingPropertiesFactory_jstatic_instanceC()
        return
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getEfficiencyPerLevel_1(this, j_buildingLayer) result(jresult)
    class(SimulatedBuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getDamageFloaters_1(this, j_buildingLayer) result(jresult)
    class(SimulatedBuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(DamageFloaters), pointer :: jresult
    class(DamageFloaters), pointer :: j_damageFloaters
        j_damageFloaters => DamageFloaters_jm_getInstance_0()
        this%f_damageFloatersPaintableInterface => j_damageFloaters
        jresult => j_damageFloaters
        return
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getHealthBar_1(this, j_buildingLayer) result(jresult)
    class(SimulatedBuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(Paintable), pointer :: jresult
        jresult => NullPaintable_jm_getInstance_0()
        return
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getHashtable_0(this) result(jresult)
    class(SimulatedBuildingPropertiesFactory), target :: this
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
        jtemp1 => StdUtil_jm_getInstance_0()
        jresult => jtemp1%f_NULL_TABLE
        return
  end function

  recursive function SimulatedBuildingPropertiesFactory_jm_getTrackingEvent_1(this, j_buildingLayer) result(jresult)
    class(SimulatedBuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(TrackingEvent), pointer :: jresult
        jresult => TrackingEvent_jnew_1(TrackingEventHandler_jm_getInstance_0())
        return
  end function
end module SimulatedBuildingPropertiesFactory_m

function SimulatedBuildingPropertiesFactory_jnew_0_jext() result(this)
  use SimulatedBuildingPropertiesFactory_m, only: JObject, SimulatedBuildingPropertiesFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SimulatedBuildingPropertiesFactory_jnew_0()
end function

