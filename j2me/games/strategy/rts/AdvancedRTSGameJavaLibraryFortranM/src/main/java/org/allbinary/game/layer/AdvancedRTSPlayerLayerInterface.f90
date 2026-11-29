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
module AdvancedRTSPlayerLayerInterface_m
  use JR_m
  use GameType_m
  use BasicColor_m
  use RTSPlayerLayerInterface_m
  use AdvancedPlayerOwnedRTSLayers_m
  implicit none

  type, extends(RTSPlayerLayerInterface) :: AdvancedRTSPlayerLayerInterface
  contains
    procedure :: jm_getAdvancedPlayerOwnedRTSLayers_0 => AdvancedRTSPlayerLayerInterface_jm_getAdvancedPlayerOw_681f9523
    procedure :: jm_isLocalPlayer_0 => AdvancedRTSPlayerLayerInterface_jm_isLocalPlayer_0
    procedure :: jm_getGameType_0 => AdvancedRTSPlayerLayerInterface_jm_getGameType_0
    procedure :: jm_getDecalBasicColor_0 => AdvancedRTSPlayerLayerInterface_jm_getDecalBasicColor_0
  end type


contains

  function AdvancedRTSPlayerLayerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSPlayerLayerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSPlayerLayerInterface)
      jresult => object
    end select
  end function

  function AdvancedRTSPlayerLayerInterface_jnew_0() result(this)
    class(AdvancedRTSPlayerLayerInterface), pointer :: this
    allocate(this)
    this%jclass = 'AdvancedRTSPlayerLayerInterface'
  end function

  recursive function AdvancedRTSPlayerLayerInterface_jm_getAdvancedPlayerOw_681f9523(this) result(jresult)
    class(AdvancedRTSPlayerLayerInterface), target :: this
    class(AdvancedPlayerOwnedRTSLayers), pointer :: jresult
    error stop 'AbstractMethodError: AdvancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers'
  end function

  recursive function AdvancedRTSPlayerLayerInterface_jm_isLocalPlayer_0(this) result(jresult)
    class(AdvancedRTSPlayerLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AdvancedRTSPlayerLayerInterface.isLocalPlayer'
  end function

  recursive function AdvancedRTSPlayerLayerInterface_jm_getGameType_0(this) result(jresult)
    class(AdvancedRTSPlayerLayerInterface), target :: this
    class(GameType), pointer :: jresult
    error stop 'AbstractMethodError: AdvancedRTSPlayerLayerInterface.getGameType'
  end function

  recursive function AdvancedRTSPlayerLayerInterface_jm_getDecalBasicColor_0(this) result(jresult)
    class(AdvancedRTSPlayerLayerInterface), target :: this
    class(BasicColor), pointer :: jresult
    error stop 'AbstractMethodError: AdvancedRTSPlayerLayerInterface.getDecalBasicColor'
  end function
end module AdvancedRTSPlayerLayerInterface_m

