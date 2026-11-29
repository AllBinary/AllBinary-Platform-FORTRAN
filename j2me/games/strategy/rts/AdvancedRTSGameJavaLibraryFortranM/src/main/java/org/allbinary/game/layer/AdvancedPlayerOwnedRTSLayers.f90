! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
module AdvancedPlayerOwnedRTSLayers_m
  use JR_m
  use StringMaker_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use PlayerOwnedRTSLayers_m
  use RTSLayer_m
  use AllBinaryGameLayer_m
  implicit none

  type, extends(PlayerOwnedRTSLayers) :: AdvancedPlayerOwnedRTSLayers
    class(BasicArrayList), pointer :: f_unitsList => null()
    class(BasicArrayList), pointer :: f_waypointsList => null()
    class(BasicArrayList), pointer :: f_buildingList => null()
    class(BasicArrayList), pointer :: f_baseList => null()
    class(BasicArrayList), pointer :: f_garrisonList => null()
    class(BasicArrayList), pointer :: f_houseList => null()
    class(BasicArrayList), pointer :: f_labList => null()
    class(BasicArrayList), pointer :: f_factoryList => null()
  contains
    procedure :: jm_addUnit_1 => AdvancedPlayerOwnedRTSLayers_jm_addUnit_1
    procedure :: jm_addWaypoint_1 => AdvancedPlayerOwnedRTSLayers_jm_addWaypoint_1
    procedure :: jm_addBase_1 => AdvancedPlayerOwnedRTSLayers_jm_addBase_1
    procedure :: jm_addGarrison_1 => AdvancedPlayerOwnedRTSLayers_jm_addGarrison_1
    procedure :: jm_addHouse_1 => AdvancedPlayerOwnedRTSLayers_jm_addHouse_1
    procedure :: jm_addLab_1 => AdvancedPlayerOwnedRTSLayers_jm_addLab_1
    procedure :: jm_addFactory_1 => AdvancedPlayerOwnedRTSLayers_jm_addFactory_1
    procedure :: jm_removeUnit_1 => AdvancedPlayerOwnedRTSLayers_jm_removeUnit_1
    procedure :: jm_removeWaypoint_1 => AdvancedPlayerOwnedRTSLayers_jm_removeWaypoint_1
    procedure :: jm_getUnitsList_0 => AdvancedPlayerOwnedRTSLayers_jm_getUnitsList_0
    procedure :: jm_getWaypointsList_0 => AdvancedPlayerOwnedRTSLayers_jm_getWaypointsList_0
    procedure :: jm_getBaseList_0 => AdvancedPlayerOwnedRTSLayers_jm_getBaseList_0
    procedure :: jm_getGarrisonList_0 => AdvancedPlayerOwnedRTSLayers_jm_getGarrisonList_0
    procedure :: jm_getHouseList_0 => AdvancedPlayerOwnedRTSLayers_jm_getHouseList_0
    procedure :: jm_getLabList_0 => AdvancedPlayerOwnedRTSLayers_jm_getLabList_0
    procedure :: jm_getFactoryList_0 => AdvancedPlayerOwnedRTSLayers_jm_getFactoryList_0
    procedure :: jm_getTotalBuildings_0 => AdvancedPlayerOwnedRTSLayers_jm_getTotalBuildings_0
    procedure :: jm_removeBuilding_1 => AdvancedPlayerOwnedRTSLayers_jm_removeBuilding_1
    procedure :: jm_toString_0 => AdvancedPlayerOwnedRTSLayers_jm_toString_0
    procedure :: jm_getBuildingList_0 => AdvancedPlayerOwnedRTSLayers_jm_getBuildingList_0
  end type


contains

  function AdvancedPlayerOwnedRTSLayers_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedPlayerOwnedRTSLayers), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedPlayerOwnedRTSLayers)
      jresult => object
    end select
  end function

  function AdvancedPlayerOwnedRTSLayers_jnew_0() result(this)
    class(AdvancedPlayerOwnedRTSLayers), pointer :: this
    allocate(this)
    this%jclass = 'AdvancedPlayerOwnedRTSLayers'
    this%f_unitsList => BasicArrayListD_jnew_0()
    this%f_waypointsList => BasicArrayListD_jnew_0()
    this%f_buildingList => BasicArrayListD_jnew_0()
    this%f_baseList => BasicArrayListD_jnew_0()
    this%f_garrisonList => BasicArrayListD_jnew_0()
    this%f_houseList => BasicArrayListD_jnew_0()
    this%f_labList => BasicArrayListD_jnew_0()
    this%f_factoryList => BasicArrayListD_jnew_0()
  end function

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addUnit_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_unitsList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addWaypoint_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_waypointsList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addBase_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_baseList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addGarrison_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_garrisonList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addHouse_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_houseList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addLab_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_labList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_addFactory_1(this, j_rtsLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_factoryList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_rtsLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_add_1(j_rtsLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_removeUnit_1(this, j_gameLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(AllBinaryGameLayer), target, optional :: j_gameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_unitsList%jm_remove_1(j_gameLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_gameLayer)
  end subroutine

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_removeWaypoint_1(this, j_gameLayer)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(AllBinaryGameLayer), target, optional :: j_gameLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_waypointsList%jm_remove_1(j_gameLayer)
        jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_gameLayer)
  end subroutine

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getUnitsList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_unitsList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getWaypointsList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_waypointsList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getBaseList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_baseList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getGarrisonList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_garrisonList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getHouseList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_houseList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getLabList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_labList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getFactoryList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_factoryList
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getTotalBuildings_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    integer(4) :: jresult
        jresult = ((((this%f_baseList%jm_size_0() + this%f_garrisonList%jm_size_0()) + this%f_houseList%jm_size_0()) + this%f_labList%jm_size_0()) + this%f_factoryList%jm_size_0())
        return
  end function

  recursive subroutine AdvancedPlayerOwnedRTSLayers_jm_removeBuilding_1(this, j_layerInterface)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(AllBinaryGameLayer), target, optional :: j_layerInterface
    class(BasicArrayList), pointer :: jtemp1
    class(BasicArrayList), pointer :: jtemp2
    class(BasicArrayList), pointer :: jtemp3
    class(BasicArrayList), pointer :: jtemp4
    class(BasicArrayList), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_buildingList%jm_add_1(j_layerInterface)
        jtemp1 => this%jm_getBaseList_0()
        if (jtemp1%jm_remove_1(j_layerInterface)) then
            jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_layerInterface)
        else
            jtemp2 => this%jm_getFactoryList_0()
        if (jtemp2%jm_remove_1(j_layerInterface)) then
            jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_layerInterface)
        else
            jtemp3 => this%jm_getGarrisonList_0()
        if (jtemp3%jm_remove_1(j_layerInterface)) then
            jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_layerInterface)
        else
            jtemp4 => this%jm_getLabList_0()
        if (jtemp4%jm_remove_1(j_layerInterface)) then
            jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_layerInterface)
        else
            jtemp5 => this%jm_getHouseList_0()
        if (jtemp5%jm_remove_1(j_layerInterface)) then
            jdiscardBoolean = this%f_rtsLayerList%jm_remove_1(j_layerInterface)
        end if
        end if
        end if
        end if
        end if
  end subroutine

  recursive function AdvancedPlayerOwnedRTSLayers_jm_toString_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: jtemp6
    class(BasicArrayList), pointer :: jtemp7
    class(BasicArrayList), pointer :: jtemp8
    class(BasicArrayList), pointer :: jtemp9
    class(BasicArrayList), pointer :: jtemp10
    class(BasicArrayList), pointer :: jtemp11
    class(BasicArrayList), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%PlayerOwnedRTSLayers%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Bases: ')
        jtemp6 => this%jm_getBaseList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp6%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Factory: ')
        jtemp7 => this%jm_getFactoryList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp7%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Garrison: ')
        jtemp8 => this%jm_getGarrisonList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp8%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Labs: ')
        jtemp9 => this%jm_getLabList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp9%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Houses: ')
        jtemp10 => this%jm_getHouseList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp10%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Waypoints: ')
        jtemp11 => this%jm_getWaypointsList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp11%jm_size_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Units: ')
        jtemp12 => this%jm_getUnitsList_0()
        jdiscardRef => j_stringBuffer%jm_appendint_1(jtemp12%jm_size_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function AdvancedPlayerOwnedRTSLayers_jm_getBuildingList_0(this) result(jresult)
    class(AdvancedPlayerOwnedRTSLayers), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_buildingList
        return
  end function
end module AdvancedPlayerOwnedRTSLayers_m

function AdvancedPlayerOwnedRTSLayers_jnew_0_jext() result(this)
  use AdvancedPlayerOwnedRTSLayers_m, only: JObject, AdvancedPlayerOwnedRTSLayers_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AdvancedPlayerOwnedRTSLayers_jnew_0()
end function

