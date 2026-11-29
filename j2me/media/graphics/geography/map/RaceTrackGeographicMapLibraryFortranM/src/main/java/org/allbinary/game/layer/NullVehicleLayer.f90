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
module NullVehicleLayer_m
  use JR_m
  use Graphics_m
  use RotationAnimation_m
  use Group_m
  use BasicDecimal_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPositionTracking_m
  use BasicArrayList_m
  use VehicleLayerInterface_m
  use VehicleProperties_m
  implicit none

  type, extends(VehicleLayerInterface) :: NullVehicleLayer
  contains
    procedure :: jm_getName_0 => NullVehicleLayer_jm_getName_0
    procedure :: jm_getGroupInterface_0 => NullVehicleLayer_jm_getGroupInterface_0
    procedure :: jm_setPosition_3 => NullVehicleLayer_jm_setPosition_3
    procedure :: jm_getHeight_0 => NullVehicleLayer_jm_getHeight_0
    procedure :: jm_getWidth_0 => NullVehicleLayer_jm_getWidth_0
    procedure :: jm_getHalfHeight_0 => NullVehicleLayer_jm_getHalfHeight_0
    procedure :: jm_getHalfWidth_0 => NullVehicleLayer_jm_getHalfWidth_0
    procedure :: jm_getXP_0 => NullVehicleLayer_jm_getXP_0
    procedure :: jm_getYP_0 => NullVehicleLayer_jm_getYP_0
    procedure :: jm_getZP_0 => NullVehicleLayer_jm_getZP_0
    procedure :: jm_getX2_0 => NullVehicleLayer_jm_getX2_0
    procedure :: jm_getY2_0 => NullVehicleLayer_jm_getY2_0
    procedure :: jm_getZ2_0 => NullVehicleLayer_jm_getZ2_0
    procedure :: jm_isVisible_0 => NullVehicleLayer_jm_isVisible_0
    procedure :: jm_moveDXYZ_3 => NullVehicleLayer_jm_moveDXYZ_3
    procedure :: jm_setVisible_1 => NullVehicleLayer_jm_setVisible_1
    procedure :: jm_implmentsTickableInterface_0 => NullVehicleLayer_jm_implmentsTickableInterface_0
    procedure :: jm_implmentsCollidableInterface_0 => NullVehicleLayer_jm_implmentsCollidableInterface_0
    procedure :: jm_implmentsGameInputInterface_0 => NullVehicleLayer_jm_implmentsGameInputInterface_0
    procedure :: jm_implmentsArtificialIntelligenceCompositeInterface_0 => NullVehicleLayer_jm_implmentsArtificialIntelligenceCom_30f599c8
    procedure :: jm_getType_0 => NullVehicleLayer_jm_getType_0
    procedure :: jm_getVehicleProperties_0 => NullVehicleLayer_jm_getVehicleProperties_0
    procedure :: jm_getGameKeyEventList_0 => NullVehicleLayer_jm_getGameKeyEventList_0
    procedure :: jm_getSpeedBasicDecimal_0 => NullVehicleLayer_jm_getSpeedBasicDecimal_0
    procedure :: jm_isReadyForExplosion_0 => NullVehicleLayer_jm_isReadyForExplosion_0
    procedure :: jm_getRotationAnimationInterface_0 => NullVehicleLayer_jm_getRotationAnimationInterface_0
    procedure :: jm_setRotationAnimationInterface_1 => NullVehicleLayer_jm_setRotationAnimationInterface_1
    procedure :: jm_isDestroyed_0 => NullVehicleLayer_jm_isDestroyed_0
    procedure :: jm_isFinish_0 => NullVehicleLayer_jm_isFinish_0
    procedure :: jm_getFinalPosition_0 => NullVehicleLayer_jm_getFinalPosition_0
    procedure :: jm_handleFinish_0 => NullVehicleLayer_jm_handleFinish_0
    procedure :: jm_getGeographicMapCellPositionTracking_0 => NullVehicleLayer_jm_getGeographicMapCellPositionTracking_0
    procedure :: jm_getGeographicMapCellHistoryArray_0 => NullVehicleLayer_jm_getGeographicMapCellHistoryArray_0
    procedure :: jm_setGeographicMapCellHistoryArray_1 => NullVehicleLayer_jm_setGeographicMapCellHistoryArray_1
    procedure :: jm_paint_1 => NullVehicleLayer_jm_paint_1
    procedure :: jm_paintThreed_1 => NullVehicleLayer_jm_paintThreed_1
  end type

  class(NullVehicleLayer), pointer, save :: NullVehicleLayer_jcell_NULL_VEHICLE_LAYER => null()
  logical, save :: NullVehicleLayer_jset_NULL_VEHICLE_LAYER = .false.

contains

  function NullVehicleLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullVehicleLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullVehicleLayer)
      jresult => object
    end select
  end function

  function NullVehicleLayer_jstatic_NULL_VEHICLE_LAYER() result(jresult)
    class(NullVehicleLayer), pointer :: jresult
    if (.not. NullVehicleLayer_jset_NULL_VEHICLE_LAYER) then
      NullVehicleLayer_jset_NULL_VEHICLE_LAYER = .true.
      NullVehicleLayer_jcell_NULL_VEHICLE_LAYER => NullVehicleLayer_jnew_0()
    end if
    jresult => NullVehicleLayer_jcell_NULL_VEHICLE_LAYER
  end function

  subroutine NullVehicleLayer_jsetstatic_NULL_VEHICLE_LAYER(jvalue)
    class(NullVehicleLayer), target, optional :: jvalue
    NullVehicleLayer_jset_NULL_VEHICLE_LAYER = .true.
    if (present(jvalue)) then
      NullVehicleLayer_jcell_NULL_VEHICLE_LAYER => jvalue
    else
      NullVehicleLayer_jcell_NULL_VEHICLE_LAYER => null()
    end if
  end subroutine

  function NullVehicleLayer_jnew_0() result(this)
    class(NullVehicleLayer), pointer :: this
    allocate(this)
    this%jclass = 'NullVehicleLayer'
  end function

  recursive function NullVehicleLayer_jm_getName_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getGroupInterface_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    type(JRef), allocatable :: jresult(:)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullVehicleLayer_jm_setPosition_3(this, j_x, j_y, j_z)
    class(NullVehicleLayer), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullVehicleLayer_jm_getHeight_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getWidth_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getHalfHeight_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getHalfWidth_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getXP_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getYP_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getZP_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getX2_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getY2_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getZ2_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_isVisible_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullVehicleLayer_jm_moveDXYZ_3(this, j_dx, j_dy, j_dz)
    class(NullVehicleLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_dz
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullVehicleLayer_jm_setVisible_1(this, j_visible)
    class(NullVehicleLayer), target :: this
    logical, value :: j_visible
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullVehicleLayer_jm_implmentsTickableInterface_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_implmentsCollidableInterface_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_implmentsGameInputInterface_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_implmentsArtificialIntelligenceCom_30f599c8(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getType_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getVehicleProperties_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    class(VehicleProperties), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getGameKeyEventList_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getSpeedBasicDecimal_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    class(BasicDecimal), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_isReadyForExplosion_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getRotationAnimationInterface_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    class(RotationAnimation), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullVehicleLayer_jm_setRotationAnimationInterface_1(this, j_animationInterface)
    class(NullVehicleLayer), target :: this
    class(RotationAnimation), target, optional :: j_animationInterface
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullVehicleLayer_jm_isDestroyed_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_isFinish_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getFinalPosition_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullVehicleLayer_jm_handleFinish_0(this)
    class(NullVehicleLayer), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function NullVehicleLayer_jm_getGeographicMapCellPositionTracking_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    class(GeographicMapCellPositionTracking), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function NullVehicleLayer_jm_getGeographicMapCellHistoryArray_0(this) result(jresult)
    class(NullVehicleLayer), target :: this
    type(JRef), allocatable :: jresult(:)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine NullVehicleLayer_jm_setGeographicMapCellHistoryArray_1(this, j_geographicMapCellHistory)
    class(NullVehicleLayer), target :: this
    type(JRef) :: j_geographicMapCellHistory(:)
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine NullVehicleLayer_jm_paint_1(this, j_graphics)
    class(NullVehicleLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    continue
  end subroutine

  recursive subroutine NullVehicleLayer_jm_paintThreed_1(this, j_graphics)
    class(NullVehicleLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    continue
  end subroutine
end module NullVehicleLayer_m

