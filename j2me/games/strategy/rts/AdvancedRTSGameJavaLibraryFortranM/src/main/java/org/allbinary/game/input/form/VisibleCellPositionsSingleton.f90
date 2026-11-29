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
module VisibleCellPositionsSingleton_m
  use JR_m
  use SimpleTiledLayer_m
  use Graphics_m
  use RTSLayerEvent_m
  use BuildingEventListenerInterface_m
  use LocalPlayerBuildingEventHandler_m
  use BasicArrayList_m
  use ForcedLogUtil_m
  use CellPosition_m
  use ScrollMapEvent_m
  use ScrollMapEventHandler_m
  use ScrollMapEventListenerInterface_m
  use NullUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  implicit none

  type, extends(BuildingEventListenerInterface) :: VisibleCellPositionsSingleton
    integer(4), allocatable :: f_stationaryVisibleCellPositions(:,:)
    integer(4), allocatable :: f_visibleCellPositions(:,:)
    integer(4), allocatable :: f_currentlyVisibleCellPositions(:,:)
    class(SimpleTiledLayer), pointer :: f_ALL_VISIBLE_TILEDLAYER => null()
    class(SimpleTiledLayer), pointer :: f_simpleTiledLayer => null()
    class(SimpleTiledLayer), pointer :: f_paintSimpleTiledLayer => null()
    integer(4) :: f_currentIndex = 0
  contains
    procedure :: jm_init_1 => VisibleCellPositionsSingleton_jm_init_1
    procedure :: jm_onEvent_1 => VisibleCellPositionsSingleton_jm_onEvent_1
    procedure :: jm_onBuildingEvent_1 => VisibleCellPositionsSingleton_jm_onBuildingEvent_1
    procedure :: jm_onMoveEvent_1 => VisibleCellPositionsSingleton_jm_onMoveEvent_1
    procedure :: jm_addStationaryCellPositions_1 => VisibleCellPositionsSingleton_jm_addStationaryCellPositions_1
    procedure :: jm_removeStationaryCellPositions_1 => VisibleCellPositionsSingleton_jm_removeStationaryCellP_19ef0e30
    procedure :: jm_update_0 => VisibleCellPositionsSingleton_jm_update_0
    procedure :: jm_shouldProcess_0 => VisibleCellPositionsSingleton_jm_shouldProcess_0
    procedure :: jm_addCellPositions_1 => VisibleCellPositionsSingleton_jm_addCellPositions_1
    procedure :: jm_isVisible_1 => VisibleCellPositionsSingleton_jm_isVisible_1
    procedure :: jm_move_2 => VisibleCellPositionsSingleton_jm_move_2
    procedure :: jm_paint_1 => VisibleCellPositionsSingleton_jm_paint_1
    procedure :: jm_setSimpleTiledLayer_1 => VisibleCellPositionsSingleton_jm_setSimpleTiledLayer_1
    procedure :: jm_getSimpleTiledLayer_0 => VisibleCellPositionsSingleton_jm_getSimpleTiledLayer_0
  end type

  ! VisibleCellPositionsSingleton used as a ScrollMapEventListenerInterface
  type, extends(ScrollMapEventListenerInterface) :: VisibleCellPositionsSingleton_jas_ScrollMapEventListen_3d8ebecd
    class(VisibleCellPositionsSingleton), pointer :: jtarget => null()
  contains
    procedure :: jm_onMoveEvent_1 => VisibleCellPositionsSingleton_jas_ScrollMapEventListen_ba55cc92
  end type

  class(VisibleCellPositionsSingleton), pointer, save :: VisibleCellPositionsSingleton_jcell_instance => null()
  logical, save :: VisibleCellPositionsSingleton_jset_instance = .false.

contains

  function VisibleCellPositionsSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VisibleCellPositionsSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VisibleCellPositionsSingleton)
      jresult => object
    class is (VisibleCellPositionsSingleton_jas_ScrollMapEventListen_3d8ebecd)
      jresult => object%jtarget
    end select
  end function

  function VisibleCellPositionsSingleton_jas_ScrollMapEventListen_a7360b28(object) result(jresult)
    class(VisibleCellPositionsSingleton), target :: object
    class(VisibleCellPositionsSingleton_jas_ScrollMapEventListen_3d8ebecd), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'VisibleCellPositionsSingleton'
    jresult%jtarget => object
  end function

  recursive subroutine VisibleCellPositionsSingleton_jas_ScrollMapEventListen_ba55cc92(this, j_layerManagerEvent)
    class(VisibleCellPositionsSingleton_jas_ScrollMapEventListen_3d8ebecd), target :: this
    class(ScrollMapEvent), target, optional :: j_layerManagerEvent
    call this%jtarget%jm_onMoveEvent_1(j_layerManagerEvent)
  end subroutine

  function VisibleCellPositionsSingleton_jstatic_instance() result(jresult)
    class(VisibleCellPositionsSingleton), pointer :: jresult
    if (.not. VisibleCellPositionsSingleton_jset_instance) then
      VisibleCellPositionsSingleton_jset_instance = .true.
      VisibleCellPositionsSingleton_jcell_instance => VisibleCellPositionsSingleton_jnew_0()
    end if
    jresult => VisibleCellPositionsSingleton_jcell_instance
  end function

  subroutine VisibleCellPositionsSingleton_jsetstatic_instance(jvalue)
    class(VisibleCellPositionsSingleton), target, optional :: jvalue
    VisibleCellPositionsSingleton_jset_instance = .true.
    if (present(jvalue)) then
      VisibleCellPositionsSingleton_jcell_instance => jvalue
    else
      VisibleCellPositionsSingleton_jcell_instance => null()
    end if
  end subroutine

  recursive function VisibleCellPositionsSingleton_jnew_0() result(this)
    class(VisibleCellPositionsSingleton), pointer :: this
    class(LocalPlayerBuildingEventHandler), pointer :: jtemp4
    class(ScrollMapEventHandler), pointer :: jtemp5
    class(NullUtil), pointer :: jtemp1
    class(NullUtil), pointer :: jtemp2
    class(NullUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'VisibleCellPositionsSingleton'
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_stationaryVisibleCellPositions = jtemp1%f_NULL_SHORT_ARRAY_ARRAY
    jtemp2 => NullUtil_jm_getInstance_0()
    this%f_visibleCellPositions = jtemp2%f_NULL_SHORT_ARRAY_ARRAY
    jtemp3 => NullUtil_jm_getInstance_0()
    this%f_currentlyVisibleCellPositions = jtemp3%f_NULL_SHORT_ARRAY_ARRAY
    this%f_ALL_VISIBLE_TILEDLAYER => SimpleTiledLayer_jnew_4(0, 0, 0, 0)
    this%f_simpleTiledLayer => this%f_ALL_VISIBLE_TILEDLAYER
    this%f_paintSimpleTiledLayer => this%f_ALL_VISIBLE_TILEDLAYER
    
        jtemp4 => LocalPlayerBuildingEventHandler_jm_getInstance_0()
        call jtemp4%jm_addListenerInterface_1(this)
        jtemp5 => ScrollMapEventHandler_jm_getInstance_0()
        call jtemp5%jm_addListenerInterface_1(this)
  end function

  recursive function VisibleCellPositionsSingleton_jm_getInstance_0() result(jresult)
    class(VisibleCellPositionsSingleton), pointer :: jresult
        jresult => VisibleCellPositionsSingleton_jstatic_instance()
        return
  end function

  recursive subroutine VisibleCellPositionsSingleton_jm_init_1(this, j_simpleTiledLayer)
    class(VisibleCellPositionsSingleton), target :: this
    class(SimpleTiledLayer), target, optional :: j_simpleTiledLayer
    integer(4) :: j_rows
    integer(4) :: j_columns
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_paintSimpleTiledLayer => this%f_ALL_VISIBLE_TILEDLAYER
        this%f_currentIndex = 0
        j_rows = j_simpleTiledLayer%jm_getRows_0()
        j_columns = j_simpleTiledLayer%jm_getColumns_0()
        this%f_stationaryVisibleCellPositions = JR_newIntArray2(j_rows, j_columns)
        this%f_visibleCellPositions = JR_newIntArray2(j_rows, j_columns)
        this%f_currentlyVisibleCellPositions = JR_newIntArray2(j_rows, j_columns)
        call this%jm_setSimpleTiledLayer_1(j_simpleTiledLayer)
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_onEvent_1(this, j_eventObject)
    class(VisibleCellPositionsSingleton), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp6%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_onBuildingEvent_1(this, j_event)
    class(VisibleCellPositionsSingleton), target :: this
    class(RTSLayerEvent), target, optional :: j_event
        this%f_paintSimpleTiledLayer => this%f_simpleTiledLayer
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_onMoveEvent_1(this, j_scrollMapEvent)
    class(VisibleCellPositionsSingleton), target :: this
    class(ScrollMapEvent), target, optional :: j_scrollMapEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_move_2(j_scrollMapEvent%jm_getDx_0(), j_scrollMapEvent%jm_getDy_0())
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_addStationaryCellPositions_1(this, j_list)
    class(VisibleCellPositionsSingleton), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(CellPosition), pointer :: j_cellPosition
    integer(4) :: j_index
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_cellPosition => CellPosition_jcast(j_list%jm_get_1(j_index))
            this%f_stationaryVisibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) = this%f_stationaryVisibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) + 1
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_removeStationaryCellP_19ef0e30(this, j_list)
    class(VisibleCellPositionsSingleton), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(CellPosition), pointer :: j_cellPosition
    integer(4) :: j_index
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_cellPosition => CellPosition_jcast(j_list%jm_get_1(j_index))
            this%f_stationaryVisibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) = this%f_stationaryVisibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) - 1
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_update_0(this)
    class(VisibleCellPositionsSingleton), target :: this
    integer(4), allocatable :: j_temp(:,:)
    integer(4) :: j_index2
    integer(4) :: j_index
        if ((this%f_currentIndex == 0)) then
            j_temp = this%f_currentlyVisibleCellPositions
            this%f_currentlyVisibleCellPositions = this%f_visibleCellPositions
            this%f_visibleCellPositions = j_temp
            j_index = (size(this%f_visibleCellPositions, 1) - 1)
            do while ((j_index >= 0))
                j_index2 = (size(this%f_visibleCellPositions((0) + 1, :), 1) - 1)
                do while ((j_index2 >= 0))
                    this%f_visibleCellPositions((j_index) + 1, (j_index2) + 1) = this%f_stationaryVisibleCellPositions((j_index) + 1, (j_index2) + 1)
                    j_index2 = j_index2 - 1
                end do
                j_index = j_index - 1
            end do
        end if
        this%f_currentIndex = this%f_currentIndex + 1
        if ((this%f_currentIndex > 10)) then
            this%f_currentIndex = 0
        end if
  end subroutine

  recursive function VisibleCellPositionsSingleton_jm_shouldProcess_0(this) result(jresult)
    class(VisibleCellPositionsSingleton), target :: this
    logical :: jresult
        if ((this%f_currentIndex == 0)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine VisibleCellPositionsSingleton_jm_addCellPositions_1(this, j_list)
    class(VisibleCellPositionsSingleton), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(CellPosition), pointer :: j_cellPosition
    integer(4) :: j_index
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_cellPosition => CellPosition_jcast(j_list%jm_get_1(j_index))
            this%f_visibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) = this%f_visibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) + 1
            j_index = j_index - 1
        end do
  end subroutine

  recursive function VisibleCellPositionsSingleton_jm_isVisible_1(this, j_cellPosition) result(jresult)
    class(VisibleCellPositionsSingleton), target :: this
    class(CellPosition), target, optional :: j_cellPosition
    logical :: jresult
        if ((this%f_visibleCellPositions((j_cellPosition%jm_getRow_0()) + 1, (j_cellPosition%jm_getColumn_0()) + 1) > 0)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive subroutine VisibleCellPositionsSingleton_jm_move_2(this, j_dx, j_dy)
    class(VisibleCellPositionsSingleton), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(SimpleTiledLayer), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => this%jm_getSimpleTiledLayer_0()
        call jtemp7%jm_moveDXY_2(j_dx, j_dy)
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_paint_1(this, j_graphics)
    class(VisibleCellPositionsSingleton), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_paintSimpleTiledLayer%jm_paint_2(j_graphics, this%f_currentlyVisibleCellPositions)
  end subroutine

  recursive subroutine VisibleCellPositionsSingleton_jm_setSimpleTiledLayer_1(this, j_simpleTiledLayer)
    class(VisibleCellPositionsSingleton), target :: this
    class(SimpleTiledLayer), target, optional :: j_simpleTiledLayer
        this%f_simpleTiledLayer => j_simpleTiledLayer
  end subroutine

  recursive function VisibleCellPositionsSingleton_jm_getSimpleTiledLayer_0(this) result(jresult)
    class(VisibleCellPositionsSingleton), target :: this
    class(SimpleTiledLayer), pointer :: jresult
        jresult => this%f_simpleTiledLayer
        return
  end function
end module VisibleCellPositionsSingleton_m

