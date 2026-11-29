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
module VehicleLayerInterface_m
  use JR_m
  use BasicArrayList_m
  use RotationAnimation_m
  use LayerInterface_m
  use BasicDecimal_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPositionTracking_m
  use VehiclePropertiesCompositeInterface_m
  implicit none

  type, extends(LayerInterface) :: VehicleLayerInterface
  contains
    procedure :: jm_getGameKeyEventList_0 => VehicleLayerInterface_jm_getGameKeyEventList_0
    procedure :: jm_getSpeedBasicDecimal_0 => VehicleLayerInterface_jm_getSpeedBasicDecimal_0
    procedure :: jm_isReadyForExplosion_0 => VehicleLayerInterface_jm_isReadyForExplosion_0
    procedure :: jm_getRotationAnimationInterface_0 => VehicleLayerInterface_jm_getRotationAnimationInterface_0
    procedure :: jm_setRotationAnimationInterface_1 => VehicleLayerInterface_jm_setRotationAnimationInterface_1
    procedure :: jm_isDestroyed_0 => VehicleLayerInterface_jm_isDestroyed_0
    procedure :: jm_isFinish_0 => VehicleLayerInterface_jm_isFinish_0
    procedure :: jm_getFinalPosition_0 => VehicleLayerInterface_jm_getFinalPosition_0
    procedure :: jm_handleFinish_0 => VehicleLayerInterface_jm_handleFinish_0
    procedure :: jm_getGeographicMapCellPositionTracking_0 => VehicleLayerInterface_jm_getGeographicMapCellPositionTracking_0
    procedure :: jm_getGeographicMapCellHistoryArray_0 => VehicleLayerInterface_jm_getGeographicMapCellHistoryArray_0
    procedure :: jm_setGeographicMapCellHistoryArray_1 => VehicleLayerInterface_jm_setGeographicMapCellHistoryArray_1
  end type


contains

  function VehicleLayerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VehicleLayerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VehicleLayerInterface)
      jresult => object
    end select
  end function

  function VehicleLayerInterface_jnew_0() result(this)
    class(VehicleLayerInterface), pointer :: this
    allocate(this)
    this%jclass = 'VehicleLayerInterface'
  end function

  recursive function VehicleLayerInterface_jm_getGameKeyEventList_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.getGameKeyEventList'
  end function

  recursive function VehicleLayerInterface_jm_getSpeedBasicDecimal_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    class(BasicDecimal), pointer :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.getSpeedBasicDecimal'
  end function

  recursive function VehicleLayerInterface_jm_isReadyForExplosion_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.isReadyForExplosion'
  end function

  recursive function VehicleLayerInterface_jm_getRotationAnimationInterface_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    class(RotationAnimation), pointer :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.getRotationAnimationInterface'
  end function

  recursive subroutine VehicleLayerInterface_jm_setRotationAnimationInterface_1(this, j_animationInterface)
    class(VehicleLayerInterface), target :: this
    class(RotationAnimation), target, optional :: j_animationInterface
    error stop 'AbstractMethodError: VehicleLayerInterface.setRotationAnimationInterface'
  end subroutine

  recursive function VehicleLayerInterface_jm_isDestroyed_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.isDestroyed'
  end function

  recursive function VehicleLayerInterface_jm_isFinish_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.isFinish'
  end function

  recursive function VehicleLayerInterface_jm_getFinalPosition_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.getFinalPosition'
  end function

  recursive subroutine VehicleLayerInterface_jm_handleFinish_0(this)
    class(VehicleLayerInterface), target :: this
    error stop 'AbstractMethodError: VehicleLayerInterface.handleFinish'
  end subroutine

  recursive function VehicleLayerInterface_jm_getGeographicMapCellPositionTracking_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    class(GeographicMapCellPositionTracking), pointer :: jresult
    error stop 'AbstractMethodError: VehicleLayerInterface.getGeographicMapCellPositionTracking'
  end function

  recursive function VehicleLayerInterface_jm_getGeographicMapCellHistoryArray_0(this) result(jresult)
    class(VehicleLayerInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: VehicleLayerInterface.getGeographicMapCellHistoryArray'
  end function

  recursive subroutine VehicleLayerInterface_jm_setGeographicMapCellHistoryArray_1(this, j_geographicMapCellHistory)
    class(VehicleLayerInterface), target :: this
    type(JRef) :: j_geographicMapCellHistory(:)
    error stop 'AbstractMethodError: VehicleLayerInterface.setGeographicMapCellHistoryArray'
  end subroutine
end module VehicleLayerInterface_m

