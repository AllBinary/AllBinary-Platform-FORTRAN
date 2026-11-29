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
! package org.allbinary.game.input.form
module TechRTSFormInput_m
  use JR_m
  use RTSGameStrings_m
  use RTSInterface_m
  use RTSPlayerLayerInterface_m
  use TechnologyRTSInterfaceImageItem_m
  use Capital_m
  use TechEventHandler_m
  use ABCustomItem_m
  use BuildingSound_m
  use CommonStrings_m
  use BooleanFactory_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use GameNotificationEvent_m
  use GameNotificationEventHandler_m
  use CollidableDestroyableDamageableLayer_m
  use BasicColorFactory_m
  use AllBinaryLayerManager_m
  use AllBinaryEventObject_m
  use SmallIntegerSingletonFactory_m
  use StringMaker_m
  use ErrorSound_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  use RTSFormInput_m
  implicit none

  type, extends(RTSFormInput) :: TechRTSFormInput
    class(AllBinaryEventObject), pointer :: f_EVENT => null()
    class(GameNotificationEvent), pointer :: f_noMoneyGameNotificationEvent => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => TechRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processGameSpecific_5 => TechRTSFormInput_jm_processGameSpecific_5
  end type


contains

  function TechRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TechRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TechRTSFormInput)
      jresult => object
    end select
  end function

  recursive function TechRTSFormInput_jnew_1(j_groupInterface) result(this)
    type(JRef) :: j_groupInterface(:)
    class(TechRTSFormInput), pointer :: this
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(RTSGameStrings), pointer :: jtemp1
    class(SmallIntegerSingletonFactory), pointer :: jtemp2
    class(BooleanFactory), pointer :: jtemp3
    allocate(this)
    this%jclass = 'TechRTSFormInput'
    this%f_EVENT => AllBinaryEventObject_jnew_1(this)
    
        continue ! super()
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        jtemp1 => RTSGameStrings_jm_getInstance_0()
        jtemp2 => SmallIntegerSingletonFactory_jm_getInstance_0()
        jtemp3 => BooleanFactory_jm_getInstance_0()
        this%f_noMoneyGameNotificationEvent => GameNotificationEvent_jnew_5(this, jtemp1%f_NO_MONEY, jtemp2%jm_getAt_1(2), j_basicColorFactory%f_WHITE, jtemp3%f_FALSE)
  end function

  recursive subroutine TechRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(TechRTSFormInput), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        call this%f_noMoneyGameNotificationEvent%jm_setBasicColorP_1(j_geographicMapInterface%jm_getForegroundBasicColor_0())
  end subroutine

  recursive subroutine TechRTSFormInput_jm_processGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(TechRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(StringMaker), pointer :: j_stringMaker
    class(TechnologyRTSInterfaceImageItem), pointer :: j_technologyRTSInterfaceImageItem
    class(RTSInterface), pointer :: j_rtsInterface
    integer(4) :: j_cost
    class(Capital), pointer :: j_capital
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(GameNotificationEventHandler), pointer :: jtemp9
    class(TechEventHandler), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_process_1(j_layerManager)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_stringMaker => StringMaker_jnew_0()
        j_technologyRTSInterfaceImageItem => TechnologyRTSInterfaceImageItem_jcast(j_item)
        j_rtsInterface => j_technologyRTSInterfaceImageItem%jm_getRtsInterface_0()
        jtemp5 => j_stringMaker%jm_append_1('isUpgradeable: ')
        jtemp4 => jtemp5%jm_appendboolean_1(j_rtsInterface%jm_isUpgradeable_0())
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, j_commonStrings%f_PROCESS)
        if (j_rtsInterface%jm_isUpgradeable_0()) then
            j_cost = j_rtsInterface%jm_getUpgradeCost_0()
            j_capital => j_rtsPlayerLayerInterface%jm_getCapital_0()
            jdiscardRef => j_stringMaker%jm_delete_2(0, j_stringMaker%jm_length_0())
            jtemp8 => j_stringMaker%jm_appendint_1(j_cost)
            jtemp7 => jtemp8%jm_append_1('<=')
            jtemp6 => jtemp7%jm_appendint_1(j_capital%jm_getTotalMoney_0())
            call this%f_logUtil%jm_putF_3(jtemp6%jm_toString_0(), this, j_commonStrings%f_PROCESS)
            if ((j_cost <= j_capital%jm_getTotalMoney_0())) then
                call j_rtsPlayerLayerInterface%jm_add_1(BuildingSound_jm_getInstance_0())
                call j_capital%jm_removeMoney_1(j_cost)
                call j_rtsInterface%jm_upgrade_0()
                call j_technologyRTSInterfaceImageItem%jm_update_0()
                jtemp10 => TechEventHandler_jm_getInstance_0()
                call jtemp10%jm_fireEvent_1(this%f_EVENT)
            else
                call j_rtsPlayerLayerInterface%jm_add_1(ErrorSound_jm_getInstance_0())
                if ((.not. j_rtsPlayerLayerInterface%jm_implmentsArtificialIntelligenceCompositeInterface_0())) then
                    jtemp9 => GameNotificationEventHandler_jm_getInstance_0()
                    call jtemp9%jm_fireEvent_1(this%f_noMoneyGameNotificationEvent)
                end if
            end if
        end if
  end subroutine
end module TechRTSFormInput_m

