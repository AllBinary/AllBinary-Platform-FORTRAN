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
module RTSPlayerLayerInterface_m
  use JR_m
  use GameNotificationHudCompositeInterface_m
  use BuildMenuCompositeInterface_m
  use RTSFormInput_m
  use Capital_m
  use DestroyedEventListenerInterface_m
  use PlayerGameInputCompositeInterface_m
  use TickableInterface_m
  use Sound_m
  use PathFindingLayerInterface_m
  use PlayerOwnedRTSLayers_m
  implicit none

  type, extends(GameNotificationHudCompositeInterface) :: RTSPlayerLayerInterface
  contains
    procedure :: jm_getCapital_0 => RTSPlayerLayerInterface_jm_getCapital_0
    procedure :: jm_getRTSFormInput_0 => RTSPlayerLayerInterface_jm_getRTSFormInput_0
    procedure :: jm_add_1 => RTSPlayerLayerInterface_jm_add_1
    procedure :: jm_getPlayerOwnedRTSLayers_0 => RTSPlayerLayerInterface_jm_getPlayerOwnedRTSLayers_0
    procedure :: jm_implmentsArtificialIntelligenceCompositeInterface_0 => RTSPlayerLayerInterface_jm_implmentsArtificialIntellig_17d4aaba
  end type


contains

  function RTSPlayerLayerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSPlayerLayerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSPlayerLayerInterface)
      jresult => object
    end select
  end function

  function RTSPlayerLayerInterface_jnew_0() result(this)
    class(RTSPlayerLayerInterface), pointer :: this
    allocate(this)
    this%jclass = 'RTSPlayerLayerInterface'
  end function

  recursive function RTSPlayerLayerInterface_jm_getCapital_0(this) result(jresult)
    class(RTSPlayerLayerInterface), target :: this
    class(Capital), pointer :: jresult
    error stop 'AbstractMethodError: RTSPlayerLayerInterface.getCapital'
  end function

  recursive function RTSPlayerLayerInterface_jm_getRTSFormInput_0(this) result(jresult)
    class(RTSPlayerLayerInterface), target :: this
    class(RTSFormInput), pointer :: jresult
    error stop 'AbstractMethodError: RTSPlayerLayerInterface.getRTSFormInput'
  end function

  recursive subroutine RTSPlayerLayerInterface_jm_add_1(this, j_sound)
    class(RTSPlayerLayerInterface), target :: this
    class(Sound), target, optional :: j_sound
    error stop 'AbstractMethodError: RTSPlayerLayerInterface.add'
  end subroutine

  recursive function RTSPlayerLayerInterface_jm_getPlayerOwnedRTSLayers_0(this) result(jresult)
    class(RTSPlayerLayerInterface), target :: this
    class(PlayerOwnedRTSLayers), pointer :: jresult
    error stop 'AbstractMethodError: RTSPlayerLayerInterface.getPlayerOwnedRTSLayers'
  end function

  recursive function RTSPlayerLayerInterface_jm_implmentsArtificialIntellig_17d4aaba(this) result(jresult)
    class(RTSPlayerLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: RTSPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface'
  end function
end module RTSPlayerLayerInterface_m

