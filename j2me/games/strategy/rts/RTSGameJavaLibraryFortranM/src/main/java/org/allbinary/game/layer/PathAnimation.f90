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
module PathAnimation_m
  use JR_m
  use Graphics_m
  use Animation_m
  use GPoint_m
  use BasicColor_m
  use BasicColorFactory_m
  use CanvasStrings_m
  use LogUtil_m
  use BasicGeographicMap_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use GeographicMapCompositeInterface_m
  use SimpleGeographicMapCellPositionFactory_m
  use BasicArrayList_m
  use LinePathAnimation_m
  use PathFindingLayerInterface_m
  use AllBinaryGameLayerManager_m
  use WaypointBehaviorBase_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(Animation) :: PathAnimation
    class(LogUtil), pointer :: f_logUtil => null()
    class(LinePathAnimation), pointer :: f_linePathAnimation => null()
    class(PathFindingLayerInterface), pointer :: f_pathFindingLayer => null()
    class(AllBinaryGameLayerManager), pointer :: f_allBinaryGameLayerManagerP => null()
    class(BasicColor), pointer :: f_startColor => null()
    class(BasicColor), pointer :: f_middleColor => null()
    class(BasicColor), pointer :: f_endColor => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => PathAnimation_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_nextFrame_0 => PathAnimation_jm_nextFrame_0
    procedure :: jm_paintXY_3 => PathAnimation_jm_paintXY_3
  end type


contains

  function PathAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathAnimation)
      jresult => object
    end select
  end function

  recursive function PathAnimation_jnew_2(j_pathFindingLayer, j_linePathAnimation) result(this)
    class(PathFindingLayerInterface), target, optional :: j_pathFindingLayer
    class(LinePathAnimation), target, optional :: j_linePathAnimation
    class(PathAnimation), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    class(BasicColorFactory), pointer :: jtemp2
    class(BasicColorFactory), pointer :: jtemp3
    allocate(this)
    this%jclass = 'PathAnimation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    this%f_allBinaryGameLayerManagerP => AllBinaryGameLayerManager_jm_getNullInstance_0()
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_startColor => jtemp1%f_RED
    jtemp2 => BasicColorFactory_jm_getInstance_0()
    this%f_middleColor => jtemp2%f_BLUE
    jtemp3 => BasicColorFactory_jm_getInstance_0()
    this%f_endColor => jtemp3%f_GREEN
        this%f_pathFindingLayer => j_pathFindingLayer
        this%f_linePathAnimation => j_linePathAnimation
  end function

  recursive subroutine PathAnimation_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(PathAnimation), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
        this%f_allBinaryGameLayerManagerP => j_allBinaryGameLayerManager
  end subroutine

  recursive subroutine PathAnimation_jm_nextFrame_0(this)
    class(PathAnimation), target :: this
    continue
  end subroutine

  recursive subroutine PathAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(PathAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(WaypointBehaviorBase), pointer :: j_waypointBehaviorBase
    class(GeographicMapCellHistory), pointer :: j_geographicMapCellHistory
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_nextPoint
    class(GPoint), pointer :: j_point
    integer(4) :: j_start
    integer(4) :: j_index
    class(CanvasStrings), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_waypointBehaviorBase => this%f_pathFindingLayer%jm_getWaypointBehavior_0()
            if (associated(j_waypointBehaviorBase)) then
                j_geographicMapCellHistory => j_waypointBehaviorBase%jm_getCurrentGeographicMapCellHistory_0()
                j_list => j_geographicMapCellHistory%jm_getTracked_0()
                j_size = j_list%jm_size_0()
                if ((j_size > 0)) then
                    j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(this%f_allBinaryGameLayerManagerP)
                    associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
                    j_geographicMapInterface => jstaticref1((0) + 1)
                    end associate
                    j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
                    j_geographicMapCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    continue
                    continue
                    j_start = (j_size - 2)
                    j_index = 0
                    do while ((j_index < (j_size - 1)))
                        if ((j_index == j_start)) then
                            call this%jm_setBasicColorP_1(this%f_startColor)
                            call this%f_basicSetColorUtil%jm_setBasicColorP3_3(j_graphics, this%jm_getBasicColorP_0(), this%jm_getColor_0())
                        else if (j_geographicMapCellHistory%jm_isVisited_1(j_geographicMapCellPosition)) then
                            call this%jm_setBasicColorP_1(this%f_endColor)
                            call this%f_basicSetColorUtil%jm_setBasicColorP3_3(j_graphics, this%jm_getBasicColorP_0(), this%jm_getColor_0())
                        else
                            call this%jm_setBasicColorP_1(this%f_middleColor)
                            call this%f_basicSetColorUtil%jm_setBasicColorP3_3(j_graphics, this%jm_getBasicColorP_0(), this%jm_getColor_0())
                        end if
                        j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_list%jm_get_1(j_index))
                        j_point => j_geographicMapCellPosition%jm_getMidPoint_0()
                        j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_list%jm_get_1((j_index + 1)))
                        j_nextPoint => j_geographicMapCellPosition%jm_getMidPoint_0()
                        call this%f_linePathAnimation%jm_paint_4(j_graphics, j_point, j_nextPoint, j_tiledLayer)
                        j_index = j_index + 1
                    end do
                end if
            end if
  end subroutine
end module PathAnimation_m

