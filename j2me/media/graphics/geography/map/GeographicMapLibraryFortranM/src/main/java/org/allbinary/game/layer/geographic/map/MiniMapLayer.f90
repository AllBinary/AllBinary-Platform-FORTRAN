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
! package org.allbinary.game.layer.geographic.map
module MiniMapLayer_m
  use JR_m
  use Graphics_m
  use StringUtil_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ForcedLogUtil_m
  use CircleFilledAnimation_m
  use AllBinaryTiledLayer_m
  use GPoint_m
  use PointFactory_m
  use Rectangle_m
  use BasicColor_m
  use BasicColorFactory_m
  use ColorCompositeInterface_m
  use AllBinaryLayer_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use GeographicMapCellPositionEvent_m
  use GeographicMapCellPositionEventHandler_m
  use GeographicMapCellPositionEventListenerInterface_m
  use ViewPositionBase_m
  implicit none

  type, extends(AllBinaryLayer) :: MiniMapLayer
    class(AllBinaryTiledLayer), pointer :: f_allBinaryTiledLayer => null()
    class(BasicGeographicMapCellPositionFactory), pointer :: f_geographicMapCellPositionFactory => null()
    class(BasicArrayList), pointer :: f_list => null()
    class(BasicArrayList), pointer :: f_basicColorList => null()
    class(BasicArrayList), pointer :: f_positionList => null()
    class(CircleFilledAnimation), pointer :: f_animationInterface => null()
  contains
    procedure :: jm_init_0 => MiniMapLayer_jm_init_0
    procedure :: jm_onEvent_1 => MiniMapLayer_jm_onEvent_1
    procedure :: jm_onRemoveGeographicMapCellPositionEvent_1 => MiniMapLayer_jm_onRemoveGeographicMapCellPositionEvent_1
    procedure :: jm_onGeographicMapCellPositionEvent_1 => MiniMapLayer_jm_onGeographicMapCellPositionEvent_1
    procedure :: jm_paintDots_1 => MiniMapLayer_jm_paintDots_1
    procedure :: jm_paint_1 => MiniMapLayer_jm_paint_1
  end type

  ! MiniMapLayer used as a GeographicMapCellPositionEventListenerInterface
  type, extends(GeographicMapCellPositionEventListenerInterface) :: MiniMapLayer_jas_GeographicMapCellPositionEventListene_9a1fde25
    class(MiniMapLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_onRemoveGeographicMapCellPositionEvent_1 => MiniMapLayer_jas_GeographicMapCellPositionEventListene_0f4dc4c1
    procedure :: jm_onGeographicMapCellPositionEvent_1 => MiniMapLayer_jas_GeographicMapCellPositionEventListene_fe1804dd
  end type


contains

  function MiniMapLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MiniMapLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MiniMapLayer)
      jresult => object
    class is (MiniMapLayer_jas_GeographicMapCellPositionEventListene_9a1fde25)
      jresult => object%jtarget
    end select
  end function

  function MiniMapLayer_jas_GeographicMapCellPositionEventListene_f9aac2d0(object) result(jresult)
    class(MiniMapLayer), target :: object
    class(MiniMapLayer_jas_GeographicMapCellPositionEventListene_9a1fde25), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MiniMapLayer'
    jresult%jtarget => object
  end function

  recursive subroutine MiniMapLayer_jas_GeographicMapCellPositionEventListene_0f4dc4c1(this, j_geographicMapCellPositionEvent)
    class(MiniMapLayer_jas_GeographicMapCellPositionEventListene_9a1fde25), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    call this%jtarget%jm_onRemoveGeographicMapCellPositionEvent_1(j_geographicMapCellPositionEvent)
  end subroutine

  recursive subroutine MiniMapLayer_jas_GeographicMapCellPositionEventListene_fe1804dd(this, j_geographicMapCellPositionEvent)
    class(MiniMapLayer_jas_GeographicMapCellPositionEventListene_9a1fde25), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    call this%jtarget%jm_onGeographicMapCellPositionEvent_1(j_geographicMapCellPositionEvent)
  end subroutine

  recursive function MiniMapLayer_jnew_2(j_geographicMapInterface, j_viewPosition) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(ViewPositionBase), target, optional :: j_viewPosition
    class(MiniMapLayer), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(PointFactory), pointer :: jtemp2
    class(AllBinaryTiledLayer), pointer :: jtemp3
    class(AllBinaryTiledLayer), pointer :: jtemp4
    class(BasicColorFactory), pointer :: jtemp5
    class(GeographicMapCellPositionEventHandler), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MiniMapLayer'
    
    
    
    
    
    
        jtemp2 => PointFactory_jm_getInstance_0()
        jtemp3 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        jtemp4 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        jtemp1 => StringUtil_jm_getInstance_0()
        continue ! super()
        this%f_allBinaryTiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        this%f_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        jtemp5 => BasicColorFactory_jm_getInstance_0()
        this%f_animationInterface => CircleFilledAnimation_jnew_3(this%f_allBinaryTiledLayer%jm_getCellWidth_0(), this%f_allBinaryTiledLayer%jm_getCellHeight_0(), jtemp5%f_WHITE)
        this%f_list => BasicArrayListD_jnew_0()
        this%f_basicColorList => BasicArrayListD_jnew_0()
        this%f_positionList => BasicArrayListD_jnew_0()
        jtemp6 => GeographicMapCellPositionEventHandler_jm_getInstance_0()
        call jtemp6%jm_addListener_1(this)
        call this%jm_init_0()
  end function

  recursive subroutine MiniMapLayer_jm_init_0(this)
    class(MiniMapLayer), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_allBinaryTiledLayer%jm_setPosition_3(this%f_x, this%f_y, this%f_z)
  end subroutine

  recursive subroutine MiniMapLayer_jm_onEvent_1(this, j_eventObject)
    class(MiniMapLayer), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp7%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine MiniMapLayer_jm_onRemoveGeographicMapCellPositionEvent_1(this, j_geographicMapCellPositionEvent)
    class(MiniMapLayer), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    class(ColorCompositeInterface), pointer :: j_colorCompositeInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_colorCompositeInterface => ColorCompositeInterface_jcast(j_geographicMapCellPositionEvent%jm_getSource_0())
        j_index = this%f_list%jm_indexOf_1(j_colorCompositeInterface)
        if ((j_index >= 0)) then
            jdiscardRef => this%f_list%jm_removeAt_1(j_index)
            jdiscardRef => this%f_basicColorList%jm_removeAt_1(j_index)
            jdiscardRef => this%f_positionList%jm_removeAt_1(j_index)
        end if
  end subroutine

  recursive subroutine MiniMapLayer_jm_onGeographicMapCellPositionEvent_1(this, j_geographicMapCellPositionEvent)
    class(MiniMapLayer), target :: this
    class(GeographicMapCellPositionEvent), target, optional :: j_geographicMapCellPositionEvent
    class(ColorCompositeInterface), pointer :: j_colorCompositeInterface
    integer(4) :: j_layerIndex
    integer(4) :: j_size
    class(ColorCompositeInterface), pointer :: j_nextColorCompositeInterface
    integer(4) :: j_index
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(GPoint), pointer :: j_point
    class(BasicColor), pointer :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_colorCompositeInterface => ColorCompositeInterface_jcast(j_geographicMapCellPositionEvent%jm_getSource_0())
        j_layerIndex = (-1)
        j_size = this%f_list%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_nextColorCompositeInterface => ColorCompositeInterface_jcast(this%f_list%jm_get_1(j_index))
            if (JR_same(j_nextColorCompositeInterface, j_colorCompositeInterface)) then
                j_layerIndex = j_index
                exit
            end if
            j_index = j_index + 1
        end do
        j_geographicMapCellPosition => this%f_geographicMapCellPositionFactory%jm_getInstance_1(j_geographicMapCellPositionEvent%jm_getGeographicMapCellPosition_0())
        j_point => j_geographicMapCellPosition%jm_getPoint_0()
        if ((j_layerIndex == (-1))) then
            jdiscardBoolean = this%f_list%jm_add_1(j_colorCompositeInterface)
            j_basicColor => j_colorCompositeInterface%jm_getBasicColorP_0()
            jdiscardBoolean = this%f_basicColorList%jm_add_1(j_basicColor)
            jdiscardBoolean = this%f_positionList%jm_add_1(j_point)
            j_layerIndex = (this%f_basicColorList%jm_size_0() - 1)
        else
            jdiscardRef => this%f_positionList%jm_set_2(j_layerIndex, j_point)
        end if
  end subroutine

  recursive subroutine MiniMapLayer_jm_paintDots_1(this, j_graphics)
    class(MiniMapLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(BasicArrayList), pointer :: j_localPositionList
    class(BasicArrayList), pointer :: j_localBasicColorList
    integer(4) :: j_length
    class(GPoint), pointer :: j_point
    class(BasicColor), pointer :: j_basicColor
    integer(4) :: j_index
    integer(4) :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_localPositionList => this%f_positionList
        j_localBasicColorList => this%f_basicColorList
        j_length = j_localPositionList%jm_size_0()
        continue
        continue
        j_index = j_length
        do
            j_index = j_index - 1
        jtemp8 = j_index
            if (.not. ((jtemp8 >= 0))) exit
            j_point => GPoint_jcast(j_localPositionList%jm_get_1(j_index))
            j_basicColor => BasicColor_jcast(j_localBasicColorList%jm_get_1(j_index))
            call j_graphics%jm_setColor_1(j_basicColor%jm_intValue_0())
            call this%f_animationInterface%jm_setBasicColorP_1(j_basicColor)
            call this%f_animationInterface%jm_paintXY_3(j_graphics, (j_point%jm_getX_0() + this%f_x), (j_point%jm_getY_0() + this%f_y))
        end do
  end subroutine

  recursive subroutine MiniMapLayer_jm_paint_1(this, j_graphics)
    class(MiniMapLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_allBinaryTiledLayer%jm_paint_1(j_graphics)
        call this%jm_paintDots_1(j_graphics)
  end subroutine
end module MiniMapLayer_m

