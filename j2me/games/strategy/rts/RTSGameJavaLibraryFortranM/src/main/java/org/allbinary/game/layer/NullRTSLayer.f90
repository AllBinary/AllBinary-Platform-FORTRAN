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
! package org.allbinary.game.layer
module NullRTSLayer_m
  use JR_m
  use GameNotificationHud_m
  use DestroyedEvent_m
  use PlayerGameInput_m
  use NullRTSFormInputFactory_m
  use RTSFormInput_m
  use Capital_m
  use ScrollSelectionForm_m
  use AllBinaryLayerManager_m
  use AllBinaryEventObject_m
  use Sound_m
  use NullPathFindingLayer_m
  use RTSPlayerLayerInterface_m
  use PlayerOwnedRTSLayers_m
  implicit none

  type, extends(NullPathFindingLayer) :: NullRTSLayer
  contains
    procedure :: jm_getName_0 => NullRTSLayer_jm_getName_0
    procedure :: jm_processInput_1 => NullRTSLayer_jm_processInput_1
    procedure :: jm_initInputProcessors_0 => NullRTSLayer_jm_initInputProcessors_0
    procedure :: jm_getGameNotificationHud_0 => NullRTSLayer_jm_getGameNotificationHud_0
    procedure :: jm_getCurrentScrollSelectionForm_0 => NullRTSLayer_jm_getCurrentScrollSelectionForm_0
    procedure :: jm_setCurrentScrollSelectionForm_1 => NullRTSLayer_jm_setCurrentScrollSelectionForm_1
    procedure :: jm_getBuildingScrollSelectionForm_0 => NullRTSLayer_jm_getBuildingScrollSelectionForm_0
    procedure :: jm_getPlayerGameInput_0 => NullRTSLayer_jm_getPlayerGameInput_0
    procedure :: jm_onEvent_1 => NullRTSLayer_jm_onEvent_1
    procedure :: jm_onDestroyed_1 => NullRTSLayer_jm_onDestroyed_1
    procedure :: jm_processTick_1 => NullRTSLayer_jm_processTick_1
    procedure :: jm_getCapital_0 => NullRTSLayer_jm_getCapital_0
    procedure :: jm_getRTSFormInput_0 => NullRTSLayer_jm_getRTSFormInput_0
    procedure :: jm_add_1 => NullRTSLayer_jm_add_1
    procedure :: jm_getPlayerOwnedRTSLayers_0 => NullRTSLayer_jm_getPlayerOwnedRTSLayers_0
    procedure :: jm_implmentsArtificialIntelligenceCompositeInterface_0 => NullRTSLayer_jm_implmentsArtificialIntelligenceComposi_76afd80d
  end type

  ! NullRTSLayer used as a RTSPlayerLayerInterface
  type, extends(RTSPlayerLayerInterface) :: NullRTSLayer_jas_RTSPlayerLayerInterface
    class(NullRTSLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_getCapital_0 => NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getCapital_0
    procedure :: jm_getRTSFormInput_0 => NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getRTSFormInput_0
    procedure :: jm_add_1 => NullRTSLayer_jas_RTSPlayerLayerInterface_jm_add_1
    procedure :: jm_getPlayerOwnedRTSLayers_0 => NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getPlayerO_afd28f7a
    procedure :: jm_implmentsArtificialIntelligenceCompositeInterface_0 => NullRTSLayer_jas_RTSPlayerLayerInterface_jm_implmentsA_bf280655
  end type

  class(NullRTSLayer), pointer, save :: NullRTSLayer_jcell_NULL_RTS_LAYER => null()
  logical, save :: NullRTSLayer_jset_NULL_RTS_LAYER = .false.

contains

  function NullRTSLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullRTSLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullRTSLayer)
      jresult => object
    class is (NullRTSLayer_jas_RTSPlayerLayerInterface)
      jresult => object%jtarget
    end select
  end function

  function NullRTSLayer_jas_RTSPlayerLayerInterface_jnew(object) result(jresult)
    class(NullRTSLayer), target :: object
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NullRTSLayer'
    jresult%jtarget => object
  end function

  recursive function NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getCapital_0(this) result(jresult)
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), target :: this
    class(Capital), pointer :: jresult
    jresult => this%jtarget%jm_getCapital_0()
  end function

  recursive function NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getRTSFormInput_0(this) result(jresult)
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), target :: this
    class(RTSFormInput), pointer :: jresult
    jresult => this%jtarget%jm_getRTSFormInput_0()
  end function

  recursive subroutine NullRTSLayer_jas_RTSPlayerLayerInterface_jm_add_1(this, j_sound)
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), target :: this
    class(Sound), target, optional :: j_sound
    call this%jtarget%jm_add_1(j_sound)
  end subroutine

  recursive function NullRTSLayer_jas_RTSPlayerLayerInterface_jm_getPlayerO_afd28f7a(this) result(jresult)
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), target :: this
    class(PlayerOwnedRTSLayers), pointer :: jresult
    jresult => this%jtarget%jm_getPlayerOwnedRTSLayers_0()
  end function

  recursive function NullRTSLayer_jas_RTSPlayerLayerInterface_jm_implmentsA_bf280655(this) result(jresult)
    class(NullRTSLayer_jas_RTSPlayerLayerInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_implmentsArtificialIntelligenceCompositeInterface_0()
  end function

  function NullRTSLayer_jstatic_NULL_RTS_LAYER() result(jresult)
    class(NullRTSLayer), pointer :: jresult
    if (.not. NullRTSLayer_jset_NULL_RTS_LAYER) then
      NullRTSLayer_jset_NULL_RTS_LAYER = .true.
      NullRTSLayer_jcell_NULL_RTS_LAYER => NullRTSLayer_jnew_0()
    end if
    jresult => NullRTSLayer_jcell_NULL_RTS_LAYER
  end function

  subroutine NullRTSLayer_jsetstatic_NULL_RTS_LAYER(jvalue)
    class(NullRTSLayer), target, optional :: jvalue
    NullRTSLayer_jset_NULL_RTS_LAYER = .true.
    if (present(jvalue)) then
      NullRTSLayer_jcell_NULL_RTS_LAYER => jvalue
    else
      NullRTSLayer_jcell_NULL_RTS_LAYER => null()
    end if
  end subroutine

  function NullRTSLayer_jnew_0() result(this)
    class(NullRTSLayer), pointer :: this
    allocate(this)
    this%jclass = 'NullRTSLayer'
  end function

  recursive function NullRTSLayer_jm_getName_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRTSLayer_jm_processInput_1(this, j_layerManager)
    class(NullRTSLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullRTSLayer_jm_initInputProcessors_0(this)
    class(NullRTSLayer), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRTSLayer_jm_getGameNotificationHud_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(GameNotificationHud), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRTSLayer_jm_getCurrentScrollSelectionForm_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(ScrollSelectionForm), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRTSLayer_jm_setCurrentScrollSelectionForm_1(this, j_currentScrollSelectionForm)
    class(NullRTSLayer), target :: this
    class(ScrollSelectionForm), target, optional :: j_currentScrollSelectionForm
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRTSLayer_jm_getBuildingScrollSelectionForm_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(ScrollSelectionForm), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRTSLayer_jm_getPlayerGameInput_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(PlayerGameInput), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullRTSLayer_jm_onEvent_1(this, j_eventObject)
    class(NullRTSLayer), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullRTSLayer_jm_onDestroyed_1(this, j_destroyedEvent)
    class(NullRTSLayer), target :: this
    class(DestroyedEvent), target, optional :: j_destroyedEvent
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullRTSLayer_jm_processTick_1(this, j_allBinaryLayerManager)
    class(NullRTSLayer), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRTSLayer_jm_getCapital_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(Capital), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRTSLayer_jm_getRTSFormInput_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(RTSFormInput), pointer :: jresult
        jresult => NullRTSFormInputFactory_jm_getInstance_0()
        return
  end function

  recursive subroutine NullRTSLayer_jm_add_1(this, j_sound)
    class(NullRTSLayer), target :: this
    class(Sound), target, optional :: j_sound
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullRTSLayer_jm_getPlayerOwnedRTSLayers_0(this) result(jresult)
    class(NullRTSLayer), target :: this
    class(PlayerOwnedRTSLayers), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullRTSLayer_jm_implmentsArtificialIntelligenceComposi_76afd80d(this) result(jresult)
    class(NullRTSLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module NullRTSLayer_m

function NullRTSLayer_jnew_0_jext() result(this)
  use NullRTSLayer_m, only: JObject, NullRTSLayer_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NullRTSLayer_jnew_0()
end function

