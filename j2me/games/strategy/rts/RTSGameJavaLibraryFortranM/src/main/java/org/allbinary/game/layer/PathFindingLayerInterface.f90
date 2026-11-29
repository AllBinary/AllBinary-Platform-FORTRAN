! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module PathFindingLayerInterface_m
  use JR_m
  use DestroyableInterface_m
  use GroupInterfaceCompositeInterface_m
  use GameKeyEventSourceInterface_m
  use WaypointLayerInterface_m
  use BasicArrayList_m
  use GeographicMapCellPositionAreaBase_m
  use SelectionHudPaintable_m
  use RTSLayer2LogHelper_m
  implicit none

  type, extends(WaypointLayerInterface) :: PathFindingLayerInterface
  contains
    procedure :: jm_getEndGeographicMapCellPositionList_0 => PathFindingLayerInterface_jm_getEndGeographicMapCellPo_6b6d9091
    procedure :: jm_shouldHandleStartSameAsEnd_0 => PathFindingLayerInterface_jm_shouldHandleStartSameAsEnd_0
    procedure :: jm_getGeographicMapCellPositionArea_0 => PathFindingLayerInterface_jm_getGeographicMapCellPositionArea_0
    procedure :: jm_getHudPaintable_0 => PathFindingLayerInterface_jm_getHudPaintable_0
    procedure :: jm_handleCost_1 => PathFindingLayerInterface_jm_handleCost_1
    procedure :: jm_getParentLayer_0 => PathFindingLayerInterface_jm_getParentLayer_0
    procedure :: jm_getRTSLayer2LogHelper_0 => PathFindingLayerInterface_jm_getRTSLayer2LogHelper_0
    procedure :: jm_setTarget_1 => PathFindingLayerInterface_jm_setTarget_1
  end type


contains

  function PathFindingLayerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingLayerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingLayerInterface)
      jresult => object
    end select
  end function

  function PathFindingLayerInterface_jnew_0() result(this)
    class(PathFindingLayerInterface), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingLayerInterface'
  end function

  recursive function PathFindingLayerInterface_jm_getEndGeographicMapCellPo_6b6d9091(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.getEndGeographicMapCellPositionList'
  end function

  recursive function PathFindingLayerInterface_jm_shouldHandleStartSameAsEnd_0(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.shouldHandleStartSameAsEnd'
  end function

  recursive function PathFindingLayerInterface_jm_getGeographicMapCellPositionArea_0(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.getGeographicMapCellPositionArea'
  end function

  recursive function PathFindingLayerInterface_jm_getHudPaintable_0(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    class(SelectionHudPaintable), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.getHudPaintable'
  end function

  recursive subroutine PathFindingLayerInterface_jm_handleCost_1(this, j_ownerLayer)
    class(PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), target, optional :: j_ownerLayer
    error stop 'AbstractMethodError: PathFindingLayerInterface.handleCost'
  end subroutine

  recursive function PathFindingLayerInterface_jm_getParentLayer_0(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.getParentLayer'
  end function

  recursive function PathFindingLayerInterface_jm_getRTSLayer2LogHelper_0(this) result(jresult)
    class(PathFindingLayerInterface), target :: this
    class(RTSLayer2LogHelper), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingLayerInterface.getRTSLayer2LogHelper'
  end function

  recursive subroutine PathFindingLayerInterface_jm_setTarget_1(this, j_targetGameLayer)
    class(PathFindingLayerInterface), target :: this
    class(PathFindingLayerInterface), target, optional :: j_targetGameLayer
    error stop 'AbstractMethodError: PathFindingLayerInterface.setTarget'
  end subroutine
end module PathFindingLayerInterface_m

