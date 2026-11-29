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
module BuildingPropertiesFactory_m
  use JR_m
  use DamageFloaters_m
  use PtsDamageFloaters_m
  use Features_m
  use GameFeatureFactory_m
  use BasicHudFactory_m
  use HealthBar_m
  use HealthBarTwodAnimation_m
  use TrackingEvent_m
  use NullPaintable_m
  use Paintable_m
  use AllBinaryLayer_m
  use StdUtil_m
  use ABHashtable_m
  use BuildingLayer_m
  implicit none

  type, extends(JObject) :: BuildingPropertiesFactory
    class(Paintable), pointer :: f_damageFloatersPaintableInterface => null()
  contains
    procedure :: jm_getEfficiencyPerLevel_1 => BuildingPropertiesFactory_jm_getEfficiencyPerLevel_1
    procedure :: jm_getDamageFloaters_1 => BuildingPropertiesFactory_jm_getDamageFloaters_1
    procedure :: jm_getHealthBar_1 => BuildingPropertiesFactory_jm_getHealthBar_1
    procedure :: jm_getHashtable_0 => BuildingPropertiesFactory_jm_getHashtable_0
    procedure :: jm_getTrackingEvent_1 => BuildingPropertiesFactory_jm_getTrackingEvent_1
  end type

  class(BuildingPropertiesFactory), pointer, save :: BuildingPropertiesFactory_jcell_instance => null()
  logical, save :: BuildingPropertiesFactory_jset_instance = .false.

contains

  function BuildingPropertiesFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingPropertiesFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingPropertiesFactory)
      jresult => object
    end select
  end function

  function BuildingPropertiesFactory_jstatic_instance() result(jresult)
    class(BuildingPropertiesFactory), pointer :: jresult
    if (.not. BuildingPropertiesFactory_jset_instance) then
      BuildingPropertiesFactory_jset_instance = .true.
      BuildingPropertiesFactory_jcell_instance => BuildingPropertiesFactory_jnew_0()
    end if
    jresult => BuildingPropertiesFactory_jcell_instance
  end function

  subroutine BuildingPropertiesFactory_jsetstatic_instance(jvalue)
    class(BuildingPropertiesFactory), target, optional :: jvalue
    BuildingPropertiesFactory_jset_instance = .true.
    if (present(jvalue)) then
      BuildingPropertiesFactory_jcell_instance => jvalue
    else
      BuildingPropertiesFactory_jcell_instance => null()
    end if
  end subroutine

  function BuildingPropertiesFactory_jnew_0() result(this)
    class(BuildingPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'BuildingPropertiesFactory'
    this%f_damageFloatersPaintableInterface => NullPaintable_jm_getInstance_0()
  end function

  recursive function BuildingPropertiesFactory_jm_getInstance_0() result(jresult)
    class(BuildingPropertiesFactory), pointer :: jresult
        jresult => BuildingPropertiesFactory_jstatic_instance()
        return
  end function

  recursive function BuildingPropertiesFactory_jm_getEfficiencyPerLevel_1(this, j_buildingLayer) result(jresult)
    class(BuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    integer(4) :: jresult
        jresult = ((10000 / j_buildingLayer%jm_getMaxLevel_0()) + mod(10000, j_buildingLayer%jm_getMaxLevel_0()))
        return
  end function

  recursive function BuildingPropertiesFactory_jm_getDamageFloaters_1(this, j_buildingLayer) result(jresult)
    class(BuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(DamageFloaters), pointer :: jresult
    class(DamageFloaters), pointer :: j_damageFloaters
    class(Features), pointer :: jtemp1
    class(GameFeatureFactory), pointer :: jtemp2
        j_damageFloaters => DamageFloaters_jm_getInstance_0()
        jtemp2 => GameFeatureFactory_jm_getInstance_0()
        jtemp1 => Features_jm_getInstance_0()
        if (jtemp1%jm_isFeature_1(jtemp2%f_DAMAGE_FLOATERS)) then
            j_damageFloaters => PtsDamageFloaters_jnew_1(j_buildingLayer)
            this%f_damageFloatersPaintableInterface => j_damageFloaters
        else
            j_damageFloaters => DamageFloaters_jnew_0()
        end if
        jresult => j_damageFloaters
        return
  end function

  recursive function BuildingPropertiesFactory_jm_getHealthBar_1(this, j_buildingLayer) result(jresult)
    class(BuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(Paintable), pointer :: jresult
    class(Paintable), pointer :: j_healthBar
    class(Features), pointer :: jtemp3
    class(GameFeatureFactory), pointer :: jtemp4
    class(BasicHudFactory), pointer :: jtemp5
        j_healthBar => NullPaintable_jm_getInstance_0()
        jtemp4 => GameFeatureFactory_jm_getInstance_0()
        jtemp3 => Features_jm_getInstance_0()
        if (jtemp3%jm_isFeature_1(jtemp4%f_HEALTH_BARS)) then
            jtemp5 => BasicHudFactory_jm_getInstance_0()
            j_healthBar => HealthBar_jnew_4(j_buildingLayer, j_buildingLayer%jm_getHealthInterface_0(), HealthBarTwodAnimation_jnew_2(AllBinaryLayer_jcast(j_buildingLayer), jtemp5%f_BOTTOMLEFT), (-1))
        end if
        jresult => j_healthBar
        return
  end function

  recursive function BuildingPropertiesFactory_jm_getHashtable_0(this) result(jresult)
    class(BuildingPropertiesFactory), target :: this
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp6
        jtemp6 => StdUtil_jm_getInstance_0()
        jresult => jtemp6%jm_createHashtable_0()
        return
  end function

  recursive function BuildingPropertiesFactory_jm_getTrackingEvent_1(this, j_buildingLayer) result(jresult)
    class(BuildingPropertiesFactory), target :: this
    class(BuildingLayer), target, optional :: j_buildingLayer
    class(TrackingEvent), pointer :: jresult
        jresult => TrackingEvent_jnew_1(j_buildingLayer)
        return
  end function
end module BuildingPropertiesFactory_m

