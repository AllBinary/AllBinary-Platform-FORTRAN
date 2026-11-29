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
! package org.allbinary.game.input
module ScrollMapPlayerGameInput_m
  use JR_m
  use Canvas_m
  use Graphics_m
  use BasicArrayList_m
  use Features_m
  use InputFeatureFactory_m
  use GameKeyEvent_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use DisplayInfoSingleton_m
  use AllBinaryLayerManager_m
  use ScrollMapEvent_m
  use ScrollMapEventHandler_m
  use BasicGeographicMap_m
  use BasicArrayListD_m
  use PlayerGameInput_m
  use GameInputProcessor_m
  use InputFactory_m
  use ScrollMapUpGameInputProcessor_m
  use ScrollMapDownGameInputProcessor_m
  use ScrollMapRightGameInputProcessor_m
  use ScrollMapLeftGameInputProcessor_m
  use GameInputProcessorUtil_m
  implicit none

  type, extends(PlayerGameInput) :: ScrollMapPlayerGameInput
    type(JRef), allocatable :: f_inputProcessorArray(:)
    integer(4) :: f_border = 0
    class(BasicArrayList), pointer :: f_inputList => null()
    logical :: f_isSingleKeyProcessing = .false.
    class(BasicGeographicMap), pointer :: f_geographicMapInterface => null()
    integer(4) :: f_maxBottom = 0
    integer(4) :: f_maxRight = 0
    class(ScrollMapEvent), pointer :: f_scrollMapEvent => null()
  contains
    procedure :: jm_move_2 => ScrollMapPlayerGameInput_jm_move_2
    procedure :: jm_init_0 => ScrollMapPlayerGameInput_jm_init_0
    procedure :: jm_scrollMiddleX_0 => ScrollMapPlayerGameInput_jm_scrollMiddleX_0
    procedure :: jm_scrollY_1 => ScrollMapPlayerGameInput_jm_scrollY_1
    procedure :: jm_up_0 => ScrollMapPlayerGameInput_jm_up_0
    procedure :: jm_down_0 => ScrollMapPlayerGameInput_jm_down_0
    procedure :: jm_right_0 => ScrollMapPlayerGameInput_jm_right_0
    procedure :: jm_left_0 => ScrollMapPlayerGameInput_jm_left_0
    procedure :: jm_initInputProcessors_0 => ScrollMapPlayerGameInput_jm_initInputProcessors_0
    procedure :: jm_processInputKey_1 => ScrollMapPlayerGameInput_jm_processInputKey_1
    procedure :: jm_processInput_1 => ScrollMapPlayerGameInput_jm_processInput_1
    procedure :: jm_getSpecialHeight_0 => ScrollMapPlayerGameInput_jm_getSpecialHeight_0
    procedure :: jm_getSpecialWidth_0 => ScrollMapPlayerGameInput_jm_getSpecialWidth_0
    procedure :: jm_keepOnMapMaxY_1 => ScrollMapPlayerGameInput_jm_keepOnMapMaxY_1
    procedure :: jm_keepOnMapMinY_1 => ScrollMapPlayerGameInput_jm_keepOnMapMinY_1
    procedure :: jm_keepOnMapMaxX_1 => ScrollMapPlayerGameInput_jm_keepOnMapMaxX_1
    procedure :: jm_keepOnMapMinX_1 => ScrollMapPlayerGameInput_jm_keepOnMapMinX_1
  end type


contains

  function ScrollMapPlayerGameInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScrollMapPlayerGameInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScrollMapPlayerGameInput)
      jresult => object
    end select
  end function

  recursive function ScrollMapPlayerGameInput_jnew_3(j_geographicMapInterface, j_list, j_playerInputId) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicArrayList), target, optional :: j_list
    integer(4), value :: j_playerInputId
    class(ScrollMapPlayerGameInput), pointer :: this
    class(InputFactory), pointer :: jtemp1
    class(Features), pointer :: jtemp2
    class(InputFeatureFactory), pointer :: jtemp3
    class(Features), pointer :: jtemp4
    class(InputFeatureFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ScrollMapPlayerGameInput'
    jtemp1 => InputFactory_jm_getInstance_0()
    this%f_inputProcessorArray = JR_newRefArray(jtemp1%f_MAX)
    this%f_border = 150
    
    jtemp3 => InputFeatureFactory_jm_getInstance_0()
    jtemp5 => InputFeatureFactory_jm_getInstance_0()
    jtemp2 => Features_jm_getInstance_0()
    jtemp4 => Features_jm_getInstance_0()
    this%f_isSingleKeyProcessing = (jtemp2%jm_isFeature_1(jtemp3%f_SINGLE_KEY_REPEAT_PRESS) .or. jtemp4%jm_isFeature_1(jtemp5%f_SINGLE_KEY_PRESS))
    
    
    
    this%f_scrollMapEvent => ScrollMapEvent_jnew_1(this)
        continue ! super()
        call this%jm_initInputProcessors_0()
        this%f_geographicMapInterface => j_geographicMapInterface
        this%f_inputList => j_list
        call this%jm_init_0()
  end function

  recursive subroutine ScrollMapPlayerGameInput_jm_move_2(this, j_dx, j_dy)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AllBinaryTiledLayer), pointer :: j_terrainTiledLayer
    class(ScrollMapEventHandler), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_terrainTiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        call j_terrainTiledLayer%jm_moveDXY_2((-j_dx), (-j_dy))
        call this%f_scrollMapEvent%jm_setDxDy_2((-j_dx), (-j_dy))
        jtemp6 => ScrollMapEventHandler_jm_getInstance_0()
        call jtemp6%jm_fireEvent_1(this%f_scrollMapEvent)
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_init_0(this)
    class(ScrollMapPlayerGameInput), target :: this
        this%f_maxBottom = this%jm_getSpecialHeight_0()
        this%f_maxRight = this%jm_getSpecialWidth_0()
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_scrollMiddleX_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    class(AllBinaryTiledLayer), pointer :: j_terrainTiledLayer
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    integer(4) :: j_diffX
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_terrainTiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        call this%jm_move_2((-j_terrainTiledLayer%jm_getXP_0()), 0)
        if ((j_terrainTiledLayer%jm_getWidth_0() < j_displayInfo%jm_getLastWidth_0())) then
            j_diffX = (shifta(((j_displayInfo%jm_getLastWidth_0() - j_terrainTiledLayer%jm_getWidth_0())), iand(1, 31)))
            call this%jm_move_2((-j_diffX), 0)
        else
            j_diffX = (shifta(((j_terrainTiledLayer%jm_getWidth_0() - j_displayInfo%jm_getLastWidth_0())), iand(1, 31)))
            call this%jm_move_2(j_diffX, 0)
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_scrollY_1(this, j_anchor)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_anchor
    class(AllBinaryTiledLayer), pointer :: j_terrainTiledLayer
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    integer(4) :: j_diffY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_terrainTiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        if ((j_anchor == Graphics_jstatic_TOP())) then
            call this%f_logUtil%jm_putF_3('Top', this, 'scrollY')
        else if ((j_anchor == Graphics_jstatic_BOTTOM())) then
            call this%f_logUtil%jm_putF_3('Bottom', this, 'scrollY')
            j_diffY = ((j_terrainTiledLayer%jm_getHeight_0() - j_displayInfo%jm_getLastHeight_0()))
            call this%jm_move_2(0, j_diffY)
        else if ((j_anchor == Graphics_jstatic_VCENTER())) then
            call this%f_logUtil%jm_putF_3('Center', this, 'scrollY')
            j_diffY = (((j_terrainTiledLayer%jm_getHeight_0() - j_displayInfo%jm_getLastHeight_0())) / 2)
            call this%jm_move_2(0, j_diffY)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_up_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: j_y
    class(AllBinaryTiledLayer), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_y = (jtemp7%jm_getYP_0() - 10)
        if (this%jm_keepOnMapMinY_1(j_y)) then
            call this%jm_move_2(0, (-10))
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_down_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: j_y
    class(AllBinaryTiledLayer), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_y = ((-jtemp8%jm_getYP_0()) + 10)
        if (this%jm_keepOnMapMaxY_1(j_y)) then
            call this%jm_move_2(0, 10)
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_right_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: j_x
    class(AllBinaryTiledLayer), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp9 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_x = (jtemp9%jm_getYP_0() + 10)
        if (this%jm_keepOnMapMinX_1(j_x)) then
            call this%jm_move_2(10, 0)
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_left_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: j_x
    class(AllBinaryTiledLayer), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_x = ((-jtemp10%jm_getYP_0()) - 10)
        if (this%jm_keepOnMapMaxX_1(j_x)) then
            call this%jm_move_2((-10), 0)
        end if
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_initInputProcessors_0(this)
    class(ScrollMapPlayerGameInput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_inputProcessorArray((Canvas_jstatic_UP()) + 1)%v => ScrollMapUpGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_DOWN()) + 1)%v => ScrollMapDownGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM9()) + 1)%v => ScrollMapRightGameInputProcessor_jnew_1(this)
        this%f_inputProcessorArray((Canvas_jstatic_KEY_NUM7()) + 1)%v => ScrollMapLeftGameInputProcessor_jnew_1(this)
        call GameInputProcessorUtil_jm_init_1(this%f_inputProcessorArray)
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_processInputKey_1(this, j_key)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_key
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => GameInputProcessor_jcast(this%f_inputProcessorArray((j_key) + 1)%v))
        call jstaticref1%jm_processEvent_2(AllBinaryGameLayerManager_jm_getNullInstance_0(), GameKeyEvent_jstatic_NONE())
        end associate
  end subroutine

  recursive subroutine ScrollMapPlayerGameInput_jm_processInput_1(this, j_layerManager)
    class(ScrollMapPlayerGameInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    integer(4) :: j_size
    integer(4) :: j_key
    class(GameKeyEvent), pointer :: j_gameKeyEvent
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_size = this%f_inputList%jm_size_0()
            j_key = 0
            j_index = 0
            do while ((j_index < j_size))
                j_gameKeyEvent => GameKeyEvent_jcast(this%f_inputList%jm_get_1(j_index))
                j_key = j_gameKeyEvent%jm_getKey_0()
                call this%jm_processInputKey_1(j_key)
                j_index = j_index + 1
            end do
            if (this%f_isSingleKeyProcessing) then
                call this%jm_clear_0()
            else
                call this%jm_update_0()
            end if
  end subroutine

  recursive function ScrollMapPlayerGameInput_jm_getSpecialHeight_0(this) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: jresult
    class(AllBinaryTiledLayer), pointer :: j_terrainTiledLayer
    class(DisplayInfoSingleton), pointer :: j_displayInfo
        j_terrainTiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        if ((j_terrainTiledLayer%jm_getHeight_0() > j_displayInfo%jm_getLastHeight_0())) then
            jresult = (j_terrainTiledLayer%jm_getHeight_0() - j_displayInfo%jm_getLastHeight_0())
            return
        else
            jresult = ((j_displayInfo%jm_getLastHeight_0() - j_terrainTiledLayer%jm_getHeight_0()) + j_terrainTiledLayer%jm_getCellHeight_0())
            return
        end if
  end function

  recursive function ScrollMapPlayerGameInput_jm_getSpecialWidth_0(this) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4) :: jresult
    class(AllBinaryTiledLayer), pointer :: j_terrainTiledLayer
    class(DisplayInfoSingleton), pointer :: j_displayInfo
        j_terrainTiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        if ((j_terrainTiledLayer%jm_getWidth_0() > j_displayInfo%jm_getLastWidth_0())) then
            jresult = (j_terrainTiledLayer%jm_getWidth_0() - j_displayInfo%jm_getLastWidth_0())
            return
        else
            jresult = ((j_displayInfo%jm_getLastWidth_0() - j_terrainTiledLayer%jm_getWidth_0()) + j_terrainTiledLayer%jm_getCellWidth_0())
            return
        end if
  end function

  recursive function ScrollMapPlayerGameInput_jm_keepOnMapMaxY_1(this, j_newY) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_newY
    logical :: jresult
    integer(4) :: j_y
    class(AllBinaryTiledLayer), pointer :: jtemp11
        jtemp11 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_y = jtemp11%jm_getYP_0()
        if ((j_y > (this%f_maxBottom + this%f_border))) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive function ScrollMapPlayerGameInput_jm_keepOnMapMinY_1(this, j_newY) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_newY
    logical :: jresult
    integer(4) :: j_y
    class(AllBinaryTiledLayer), pointer :: jtemp12
        jtemp12 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_y = jtemp12%jm_getYP_0()
        if ((j_y < (-this%f_border))) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive function ScrollMapPlayerGameInput_jm_keepOnMapMaxX_1(this, j_newX) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_newX
    logical :: jresult
    integer(4) :: j_x
    class(AllBinaryTiledLayer), pointer :: jtemp13
        jtemp13 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_x = jtemp13%jm_getXP_0()
        if ((j_x < ((-this%f_maxRight) - this%f_border))) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive function ScrollMapPlayerGameInput_jm_keepOnMapMinX_1(this, j_newX) result(jresult)
    class(ScrollMapPlayerGameInput), target :: this
    integer(4), value :: j_newX
    logical :: jresult
    integer(4) :: j_x
    class(AllBinaryTiledLayer), pointer :: jtemp14
        jtemp14 => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_x = jtemp14%jm_getXP_0()
        if ((j_x > this%f_border)) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function
end module ScrollMapPlayerGameInput_m

