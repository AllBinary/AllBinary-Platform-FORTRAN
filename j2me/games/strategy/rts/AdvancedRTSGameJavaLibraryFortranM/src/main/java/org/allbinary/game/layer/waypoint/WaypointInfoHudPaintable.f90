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
! package org.allbinary.game.layer.waypoint
module WaypointInfoHudPaintable_m
  use JR_m
  use Font_m
  use Graphics_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  use RTSLayer_m
  use SelectionHudPaintable_m
  use KeyValueDrawString_m
  use Animation_m
  implicit none

  type, extends(SelectionHudPaintable) :: WaypointInfoHudPaintable
    class(KeyValueDrawString), pointer :: f_keyvalueDrawString => null()
    class(PathFindingLayerInterface), pointer :: f_rtsLayerP => null()
    integer(4) :: f_textLine2Y = 0
  contains
    procedure :: jm_updateMeasurement_1 => WaypointInfoHudPaintable_jm_updateMeasurement_1
    procedure :: jm_updateSelectionInfo_0 => WaypointInfoHudPaintable_jm_updateSelectionInfo_0
    procedure :: jm_setRtsLayer_1 => WaypointInfoHudPaintable_jm_setRtsLayer_1
    procedure :: jm_getRtsLayer_0 => WaypointInfoHudPaintable_jm_getRtsLayer_0
    procedure :: jm_paint_1 => WaypointInfoHudPaintable_jm_paint_1
  end type


contains

  function WaypointInfoHudPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointInfoHudPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointInfoHudPaintable)
      jresult => object
    end select
  end function

  recursive function WaypointInfoHudPaintable_jnew_0() result(this)
    class(WaypointInfoHudPaintable), pointer :: this
    allocate(this)
    this%jclass = 'WaypointInfoHudPaintable'
    
    this%f_rtsLayerP => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
    
        this%f_keyvalueDrawString => KeyValueDrawString_jnew_2('Owner: ', this%f_textX)
  end function

  recursive subroutine WaypointInfoHudPaintable_jm_updateMeasurement_1(this, j_graphics)
    class(WaypointInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_updateMeasurement_1(j_graphics)
        j_font => j_graphics%jm_getFont_0()
        this%f_textLine2Y = ((this%f_y + j_font%jm_getHeight_0()))
  end subroutine

  recursive subroutine WaypointInfoHudPaintable_jm_updateSelectionInfo_0(this)
    class(WaypointInfoHudPaintable), target :: this
    class(RTSLayer), pointer :: j_rtsLayer
    class(PathFindingLayerInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rtsLayer => RTSLayer_jcast(this%f_rtsLayerP)
        call this%jm_setName_1(j_rtsLayer%jm_getName_0())
        call this%jm_setAnimationInterface_1(j_rtsLayer%jm_getVerticleBuildAnimationInterface_0())
        jtemp1 => j_rtsLayer%jm_getParentLayer_0()
        call this%f_keyvalueDrawString%jm_update_1(jtemp1%jm_getName_0())
  end subroutine

  recursive subroutine WaypointInfoHudPaintable_jm_setRtsLayer_1(this, j_rtsLayer)
    class(WaypointInfoHudPaintable), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
        this%f_rtsLayerP => j_rtsLayer
  end subroutine

  recursive function WaypointInfoHudPaintable_jm_getRtsLayer_0(this) result(jresult)
    class(WaypointInfoHudPaintable), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        jresult => this%f_rtsLayerP
        return
  end function

  recursive subroutine WaypointInfoHudPaintable_jm_paint_1(this, j_graphics)
    class(WaypointInfoHudPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Animation), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SelectionHudPaintable%jm_paint_1(j_graphics)
        call this%f_keyvalueDrawString%jm_paint_2(j_graphics, this%f_textLine2Y)
        jtemp2 => this%jm_getAnimationInterface_0()
        call jtemp2%jm_paintXY_3(j_graphics, this%f_imageX, this%f_y)
  end subroutine
end module WaypointInfoHudPaintable_m

function WaypointInfoHudPaintable_jnew_0_jext() result(this)
  use WaypointInfoHudPaintable_m, only: JObject, WaypointInfoHudPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WaypointInfoHudPaintable_jnew_0()
end function

