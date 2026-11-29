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
module RTSLayerUtil_m
  use JR_m
  use GroupCommonFactory_m
  use BasicArrayList_m
  use LogUtil_m
  use DirectionFactory_m
  use GameInfo_m
  use WeaponProperties_m
  use BasicGroupFactory_m
  use PartInterface_m
  use BasicWeaponPart_m
  use StdUtil_m
  use StringMaker_m
  use BasicGeographicMap_m
  use BaseRaceTrackGeographicMap_m
  use ABHashtable_m
  use Integer_m
  use RTSLayer_m
  use FakeLayerManager_m
  use AllBinaryGameLayerManager_m
  use BasicDecimal_m
  implicit none

  type, extends(JObject) :: RTSLayerUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(GroupCommonFactory), pointer :: f_groupCommonFactory => null()
    integer(8) :: f_MAX_RELOAD_TIME = 0_8
  contains
    procedure :: jm_createWeaponProperties_3 => RTSLayerUtil_jm_createWeaponProperties_3
    procedure :: jm_downgrade_1 => RTSLayerUtil_jm_downgrade_1
    procedure :: jm_upgrade_1 => RTSLayerUtil_jm_upgrade_1
    procedure :: jm_getCostExponential_1 => RTSLayerUtil_jm_getCostExponential_1
    procedure :: jm_getWeaponPropertiesCost_1 => RTSLayerUtil_jm_getWeaponPropertiesCost_1
    procedure :: jm_getCost_1 => RTSLayerUtil_jm_getCost_1
    procedure :: jm_getDowngradeCost_1 => RTSLayerUtil_jm_getDowngradeCost_1
    procedure :: jm_getUpgradeCost_1 => RTSLayerUtil_jm_getUpgradeCost_1
    procedure :: jm_destroyAndClear_1 => RTSLayerUtil_jm_destroyAndClear_1
    procedure :: jm_createFakeRTSLayerHashtable_1 => RTSLayerUtil_jm_createFakeRTSLayerHashtable_1
  end type

  class(RTSLayerUtil), pointer, save :: RTSLayerUtil_jcell_instance => null()
  logical, save :: RTSLayerUtil_jset_instance = .false.

contains

  function RTSLayerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerUtil)
      jresult => object
    end select
  end function

  function RTSLayerUtil_jstatic_instance() result(jresult)
    class(RTSLayerUtil), pointer :: jresult
    if (.not. RTSLayerUtil_jset_instance) then
      RTSLayerUtil_jset_instance = .true.
      RTSLayerUtil_jcell_instance => RTSLayerUtil_jnew_0()
    end if
    jresult => RTSLayerUtil_jcell_instance
  end function

  subroutine RTSLayerUtil_jsetstatic_instance(jvalue)
    class(RTSLayerUtil), target, optional :: jvalue
    RTSLayerUtil_jset_instance = .true.
    if (present(jvalue)) then
      RTSLayerUtil_jcell_instance => jvalue
    else
      RTSLayerUtil_jcell_instance => null()
    end if
  end subroutine

  function RTSLayerUtil_jnew_0() result(this)
    class(RTSLayerUtil), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_groupCommonFactory => GroupCommonFactory_jm_getInstance_0()
    this%f_MAX_RELOAD_TIME = (int(Integer_jstatic_MAX_VALUE(), 8) / 100000_8)
  end function

  recursive function RTSLayerUtil_jm_getInstance_0() result(jresult)
    class(RTSLayerUtil), pointer :: jresult
        jresult => RTSLayerUtil_jstatic_instance()
        return
  end function

  recursive function RTSLayerUtil_jm_createWeaponProperties_3(this, j_weaponProperties, j_currentLevel, j_lastLevel) result(jresult)
    class(RTSLayerUtil), target :: this
    class(WeaponProperties), target, optional :: j_weaponProperties
    integer(4), value :: j_currentLevel
    integer(4), value :: j_lastLevel
    class(WeaponProperties), pointer :: jresult
    integer(8) :: j_reloadTime
    class(WeaponProperties), pointer :: j_newWeaponProperties
    class(BasicDecimal), pointer :: jtemp1
        j_reloadTime = j_weaponProperties%jm_getReloadTime_0()
        if ((j_lastLevel > j_currentLevel)) then
            j_reloadTime = (j_reloadTime + 50_8)
        else if ((j_lastLevel < j_currentLevel)) then
            j_reloadTime = (j_reloadTime - 50_8)
        end if
        jtemp1 => j_weaponProperties%jm_getSpeed_0()
        j_newWeaponProperties => WeaponProperties_jnew_5(j_reloadTime, j_weaponProperties%jm_getTargetingTime_0(), jtemp1%jm_getUnscaled_0(), ((j_weaponProperties%jm_getDamage_0() / j_lastLevel) * j_currentLevel), j_weaponProperties%jm_getDissipation_0())
        jresult => j_newWeaponProperties
        return
  end function

  recursive subroutine RTSLayerUtil_jm_downgrade_1(this, j_rtsLayer)
    class(RTSLayerUtil), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    type(JRef), allocatable :: j_partInterfaceArray(:)
    integer(4) :: j_size
    class(BasicWeaponPart), pointer :: j_partInterface
    integer(4) :: j_index
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_rtsLayer%jm_setLevel_1((j_rtsLayer%jm_getLevel_0() - 1))
        j_partInterfaceArray = j_rtsLayer%jm_getPartInterfaceArray_0()
        j_size = size(j_partInterfaceArray, 1)
        continue
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            j_partInterface => BasicWeaponPart_jcast(PartInterface_jcast(j_partInterfaceArray((j_index) + 1)%v))
            call j_partInterface%jm_setWeaponProperties_1(this%jm_createWeaponProperties_3(j_partInterface%jm_getWeaponProperties_0(), j_rtsLayer%jm_getLevel_0(), (j_rtsLayer%jm_getLevel_0() + 1)))
        end do
        call j_rtsLayer%jm_select_0()
  end subroutine

  recursive subroutine RTSLayerUtil_jm_upgrade_1(this, j_rtsLayer)
    class(RTSLayerUtil), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    type(JRef), allocatable :: j_partInterfaceArray(:)
    integer(4) :: j_size
    class(BasicWeaponPart), pointer :: j_partInterface
    integer(4) :: j_index
    integer(4) :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_rtsLayer%jm_setLevel_1((j_rtsLayer%jm_getLevel_0() + 1))
        j_partInterfaceArray = j_rtsLayer%jm_getPartInterfaceArray_0()
        j_size = size(j_partInterfaceArray, 1)
        continue
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp3 = j_index
            if (.not. ((jtemp3 >= 0))) exit
            j_partInterface => BasicWeaponPart_jcast(PartInterface_jcast(j_partInterfaceArray((j_index) + 1)%v))
            call j_partInterface%jm_setWeaponProperties_1(this%jm_createWeaponProperties_3(j_partInterface%jm_getWeaponProperties_0(), j_rtsLayer%jm_getLevel_0(), (j_rtsLayer%jm_getLevel_0() - 1)))
        end do
        call j_rtsLayer%jm_select_0()
  end subroutine

  recursive function RTSLayerUtil_jm_getCostExponential_1(this, j_cost) result(jresult)
    class(RTSLayerUtil), target :: this
    integer(8), value :: j_cost
    integer(8) :: jresult
        jresult = (((((j_cost * j_cost) * j_cost)) / ((j_cost * 1000_8))))
        return
  end function

  recursive function RTSLayerUtil_jm_getWeaponPropertiesCost_1(this, j_weaponProperties) result(jresult)
    class(RTSLayerUtil), target :: this
    class(WeaponProperties), target, optional :: j_weaponProperties
    integer(4) :: jresult
    integer(8) :: j_cost
        j_cost = ((int((j_weaponProperties%jm_getDamage_0() + j_weaponProperties%jm_getRange_0()), 8) + (shifta(((this%f_MAX_RELOAD_TIME / j_weaponProperties%jm_getReloadTime_0())), iand(1, 63)))))
        j_cost = this%jm_getCostExponential_1(j_cost)
        jresult = JR_l2i(j_cost)
        return
  end function

  recursive function RTSLayerUtil_jm_getCost_1(this, j_rtsLayer) result(jresult)
    class(RTSLayerUtil), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    integer(4) :: jresult
    integer(4) :: j_total
    type(JRef), allocatable :: j_partInterfaceArray(:)
    integer(4) :: j_size
    class(BasicWeaponPart), pointer :: j_partInterface
    class(WeaponProperties), pointer :: j_weaponProperties
    integer(4) :: j_index
        j_total = 0
        j_partInterfaceArray = j_rtsLayer%jm_getPartInterfaceArray_0()
        j_size = size(j_partInterfaceArray, 1)
        continue
        continue
        j_index = (j_size - 1)
        do while ((j_index >= 0))
            j_partInterface => BasicWeaponPart_jcast(PartInterface_jcast(j_partInterfaceArray((j_index) + 1)%v))
            j_weaponProperties => j_partInterface%jm_getWeaponProperties_0()
            j_total = (j_total + this%jm_getWeaponPropertiesCost_1(j_weaponProperties))
            j_index = j_index - 1
        end do
        jresult = j_total
        return
  end function

  recursive function RTSLayerUtil_jm_getDowngradeCost_1(this, j_rtsLayer) result(jresult)
    class(RTSLayerUtil), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    integer(4) :: jresult
    type(JRef), allocatable :: j_partInterfaceArray(:)
    integer(4) :: j_size
    integer(4) :: j_downgradeCost
    class(BasicWeaponPart), pointer :: j_partInterface
    class(WeaponProperties), pointer :: j_weaponProperties
    integer(4) :: j_downgradeWeaponCost
    integer(4) :: j_currentWeaponCost
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_partInterfaceArray = j_rtsLayer%jm_getPartInterfaceArray_0()
        j_size = size(j_partInterfaceArray, 1)
        j_downgradeCost = 0
        continue
        continue
        continue
        continue
        j_index = (j_size - 1)
        do while ((j_index >= 0))
            j_partInterface => BasicWeaponPart_jcast(PartInterface_jcast(j_partInterfaceArray((j_index) + 1)%v))
            j_weaponProperties => j_partInterface%jm_getWeaponProperties_0()
            j_downgradeWeaponCost = this%jm_getWeaponPropertiesCost_1(this%jm_createWeaponProperties_3(j_weaponProperties, (j_rtsLayer%jm_getLevel_0() - 1), j_rtsLayer%jm_getLevel_0()))
            j_currentWeaponCost = this%jm_getWeaponPropertiesCost_1(j_weaponProperties)
            j_downgradeCost = (j_downgradeCost + ((j_currentWeaponCost - j_downgradeWeaponCost)))
            j_index = j_index - 1
        end do
        j_downgradeCost = ((j_downgradeCost * 9) / 10)
        jtemp6 => StringMaker_jnew_0()
        jtemp5 => jtemp6%jm_append_1('Total Cost: ')
        jtemp4 => jtemp5%jm_appendint_1(j_downgradeCost)
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, 'getDowngradeCost')
        jresult = j_downgradeCost
        return
  end function

  recursive function RTSLayerUtil_jm_getUpgradeCost_1(this, j_rtsLayer) result(jresult)
    class(RTSLayerUtil), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    integer(4) :: jresult
    integer(4) :: j_upgradeCost
    type(JRef), allocatable :: j_partInterfaceArray(:)
    integer(4) :: j_size
    class(BasicWeaponPart), pointer :: j_partInterface
    class(WeaponProperties), pointer :: j_weaponProperties
    integer(4) :: j_upgradedWeaponCost
    integer(4) :: j_currentWeaponCost
    integer(4) :: j_index
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_upgradeCost = 0
        j_partInterfaceArray = j_rtsLayer%jm_getPartInterfaceArray_0()
        j_size = size(j_partInterfaceArray, 1)
        continue
        continue
        continue
        continue
        j_index = (j_size - 1)
        do while ((j_index >= 0))
            j_partInterface => BasicWeaponPart_jcast(PartInterface_jcast(j_partInterfaceArray((j_index) + 1)%v))
            j_weaponProperties => j_partInterface%jm_getWeaponProperties_0()
            j_upgradedWeaponCost = this%jm_getWeaponPropertiesCost_1(this%jm_createWeaponProperties_3(j_weaponProperties, (j_rtsLayer%jm_getLevel_0() + 1), j_rtsLayer%jm_getLevel_0()))
            j_currentWeaponCost = this%jm_getWeaponPropertiesCost_1(j_weaponProperties)
            j_upgradeCost = (j_upgradeCost + ((j_upgradedWeaponCost - j_currentWeaponCost)))
            j_index = j_index - 1
        end do
        jtemp9 => StringMaker_jnew_0()
        jtemp8 => jtemp9%jm_append_1('Total Cost: ')
        jtemp7 => jtemp8%jm_appendint_1(j_upgradeCost)
        call this%f_logUtil%jm_putF_3(jtemp7%jm_toString_0(), this, 'getUpgradeCost')
        jresult = j_upgradeCost
        return
  end function

  recursive subroutine RTSLayerUtil_jm_destroyAndClear_1(this, j_list)
    class(RTSLayerUtil), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(RTSLayer), pointer :: j_rtsLayer
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_rtsLayer => RTSLayer_jcast(j_list%jm_get_1(j_index))
            call j_rtsLayer%jm_setDestroyed_1(.true.)
            j_index = j_index - 1
        end do
        call j_list%jm_clear_0()
  end subroutine

  recursive function RTSLayerUtil_jm_createFakeRTSLayerHashtable_1(this, j_baseRaceTrackGeographicMap) result(jresult)
    class(RTSLayerUtil), target :: this
    class(BaseRaceTrackGeographicMap), target, optional :: j_baseRaceTrackGeographicMap
    class(ABHashtable), pointer :: jresult
    class(ABHashtable), pointer :: j_hashtable
    class(FakeLayerManager), pointer :: j_layerManager
    class(StdUtil), pointer :: jtemp10
    class(DirectionFactory), pointer :: jtemp11
    class(DirectionFactory), pointer :: jtemp12
    class(BasicGroupFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StdUtil_jm_getInstance_0()
        j_hashtable => jtemp10%jm_createHashtable_0()
        j_layerManager => FakeLayerManager_jnew_1(GameInfo_jstatic_NONE())
        call j_layerManager%jm_setGeographicMapInterface_1([JRef :: JRef(j_baseRaceTrackGeographicMap)])
        jdiscardRef => j_hashtable%jm_put_2(AllBinaryGameLayerManager_jstatic_ID(), j_layerManager)
        jtemp11 => DirectionFactory_jm_getInstance_0()
        jtemp12 => DirectionFactory_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(jtemp11%f_NAME, jtemp12%f_LEFT)
        jtemp13 => BasicGroupFactory_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(this%f_groupCommonFactory%f_ID, jtemp13%f_NONE_ARRAY)
        jresult => j_hashtable
        return
  end function
end module RTSLayerUtil_m

