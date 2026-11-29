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
! package org.allbinary.game.input.form
module RTSFormInput_m
  use JR_m
  use GroupCommonFactory_m
  use RTSLayer_m
  use RTSPlayerLayerInterface_m
  use LayerInterfaceFactoryImageItem_m
  use ABCustomItem_m
  use LogUtil_m
  use DirectionFactory_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use ScrollSelectionForm_m
  use AllBinaryLayerManager_m
  use LayerInterfaceFactoryInterface_m
  use StdUtil_m
  use StringMaker_m
  use StringUtil_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: RTSFormInput
    class(LogUtil), pointer :: f_logUtil => null()
    class(GroupCommonFactory), pointer :: f_groupCommonFactory => null()
    class(ABHashtable), pointer :: f_hashtable => null()
    type(JRef), allocatable :: f_newUnconstructedRTSLayerInterfaceArray(:)
    type(JRef), allocatable :: f_groupInterfaceArray(:)
    class(GeographicMapCellPosition), pointer :: f_selectedGeographicCellPosition => null()
    logical :: f_stickyItemSelected = .false.
    integer(4) :: f_selectedStickyItemIndex = 0
    class(ABCustomItem), pointer :: f_selectedStickyItem => null()
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => RTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processAtPoint_4 => RTSFormInput_jm_processAtPoint_4
    procedure :: jm_process_1 => RTSFormInput_jm_process_1
    procedure :: jm_processGameSpecific_5 => RTSFormInput_jm_processGameSpecific_5
    procedure :: jm_processSticky_4 => RTSFormInput_jm_processSticky_4
    procedure :: jm_processStickyGameSpecific_5 => RTSFormInput_jm_processStickyGameSpecific_5
    procedure :: jm_getItemAt_2 => RTSFormInput_jm_getItemAt_2
    procedure :: jm_getIndexAt_2 => RTSFormInput_jm_getIndexAt_2
    procedure :: jm_getInstance_3 => RTSFormInput_jm_getInstance_3
    procedure :: jm_getSelectedGeographicCellPosition_0 => RTSFormInput_jm_getSelectedGeographicCellPosition_0
    procedure :: jm_setSelectedGeographicCellPosition_1 => RTSFormInput_jm_setSelectedGeographicCellPosition_1
    procedure :: jm_isStickyItemSelected_0 => RTSFormInput_jm_isStickyItemSelected_0
    procedure :: jm_setStickyItemSelected_1 => RTSFormInput_jm_setStickyItemSelected_1
    procedure :: jm_getSelectedStickyItem_0 => RTSFormInput_jm_getSelectedStickyItem_0
    procedure :: jm_setSelectedStickyItem_1 => RTSFormInput_jm_setSelectedStickyItem_1
    procedure :: jm_getSelectedStickyItemIndex_0 => RTSFormInput_jm_getSelectedStickyItemIndex_0
    procedure :: jm_setSelectedStickyItemIndex_1 => RTSFormInput_jm_setSelectedStickyItemIndex_1
    procedure :: jm_getHashtable_0 => RTSFormInput_jm_getHashtable_0
  end type


contains

  function RTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSFormInput)
      jresult => object
    end select
  end function

  recursive function RTSFormInput_jnew_1(j_groupInterfaceArray) result(this)
    type(JRef) :: j_groupInterfaceArray(:)
    class(RTSFormInput), pointer :: this
    integer(4) :: j_size
    integer(4) :: j_index
    class(DirectionFactory), pointer :: jtemp2
    class(DirectionFactory), pointer :: jtemp3
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RTSFormInput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_groupCommonFactory => GroupCommonFactory_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp1%jm_createHashtable_0()
    this%f_newUnconstructedRTSLayerInterfaceArray = JR_newRefArray(7)
    
    this%f_selectedGeographicCellPosition => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
    
    
    this%f_selectedStickyItem => ABCustomItem_jm_getNullInstance_0()
        j_size = size(this%f_newUnconstructedRTSLayerInterfaceArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            this%f_newUnconstructedRTSLayerInterfaceArray((j_index) + 1)%v => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
            j_index = j_index + 1
        end do
        this%f_groupInterfaceArray = j_groupInterfaceArray
        jtemp2 => DirectionFactory_jm_getInstance_0()
        jtemp3 => DirectionFactory_jm_getInstance_0()
        jdiscardRef => this%f_hashtable%jm_put_2(jtemp2%f_NAME, jtemp3%f_DOWN)
        if (.true.) then
            jdiscardRef => this%f_hashtable%jm_put_2(this%f_groupCommonFactory%f_ID, j_groupInterfaceArray)
        end if
  end function

  recursive subroutine RTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(RTSFormInput), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    continue
  end subroutine

  recursive subroutine RTSFormInput_jm_processAtPoint_4(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
    class(RTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GPoint), target, optional :: j_point
    integer(4) :: j_index
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    class(ABCustomItem), pointer :: j_item
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%jm_getIndexAt_2(j_rtsPlayerLayerInterface, j_point)
        if ((j_index < 0)) then
            return
        end if
        j_scrollSelectionForm => j_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        j_item => j_scrollSelectionForm%jm_get_1(j_index)
        if ((.not. associated(j_item))) then
            return
        end if
        call this%jm_processGameSpecific_5(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
  end subroutine

  recursive subroutine RTSFormInput_jm_process_1(this, j_layerManager)
    class(RTSFormInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setAllBinaryGameLayerManager_1(AllBinaryGameLayerManager_jcast(j_layerManager))
  end subroutine

  recursive subroutine RTSFormInput_jm_processGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(RTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    continue
  end subroutine

  recursive function RTSFormInput_jm_processSticky_4(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point) result(jresult)
    class(RTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GPoint), target, optional :: j_point
    logical :: jresult
    integer(4) :: j_index
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    class(ABCustomItem), pointer :: j_item
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%jm_getIndexAt_2(j_rtsPlayerLayerInterface, j_point)
        if ((j_index < 0)) then
            jresult = .false.
            return
        end if
        j_scrollSelectionForm => j_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        j_item => j_scrollSelectionForm%jm_get_1(j_index)
        if ((.not. associated(j_item))) then
            jresult = .false.
            return
        end if
        call this%jm_processStickyGameSpecific_5(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
        jresult = .true.
        return
  end function

  recursive subroutine RTSFormInput_jm_processStickyGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(RTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    continue
  end subroutine

  recursive function RTSFormInput_jm_getItemAt_2(this, j_rtsPlayerLayerInterface, j_point) result(jresult)
    class(RTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(GPoint), target, optional :: j_point
    class(ABCustomItem), pointer :: jresult
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp7 => StringUtil_jm_getInstance_0()
        jtemp6 => StringMaker_jnew_0()
        jtemp5 => jtemp6%jm_append_1('Point: ')
        jtemp4 => jtemp5%jm_append_1(jtemp7%jm_toString_1(j_point))
        call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, 'getItemAt')
        j_scrollSelectionForm => j_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        jresult => j_scrollSelectionForm%jm_getSelectedItem_1(j_point)
        return
  end function

  recursive function RTSFormInput_jm_getIndexAt_2(this, j_rtsPlayerLayerInterface, j_point) result(jresult)
    class(RTSFormInput), target :: this
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(GPoint), target, optional :: j_point
    integer(4) :: jresult
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringUtil), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp11 => StringUtil_jm_getInstance_0()
        jtemp10 => StringMaker_jnew_0()
        jtemp9 => jtemp10%jm_append_1('Point: ')
        jtemp8 => jtemp9%jm_append_1(jtemp11%jm_toString_1(j_point))
        call this%f_logUtil%jm_putF_3(jtemp8%jm_toString_0(), this, 'getItemAt')
        j_scrollSelectionForm => j_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        jresult = j_scrollSelectionForm%jm_getSelectedIndexForPoint_1(j_point)
        return
  end function

  recursive function RTSFormInput_jm_getInstance_3(this, j_layerManager, j_aItem, j_geographicMapCellPosition) result(jresult)
    class(RTSFormInput), target :: this
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_aItem
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(CollidableDestroyableDamageableLayer), pointer :: jresult
    class(LayerInterfaceFactoryImageItem), pointer :: j_item
    class(LayerInterfaceFactoryInterface), pointer :: j_layerInterfaceFactoryInterface
    class(GPoint), pointer :: j_cellPoint
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_item => LayerInterfaceFactoryImageItem_jcast(j_aItem)
        j_layerInterfaceFactoryInterface => j_item%jm_getLayerInterfaceFactoryInterface_0()
        j_cellPoint => j_geographicMapCellPosition%jm_getPoint_0()
        if (associated(j_layerInterfaceFactoryInterface)) then
            jdiscardRef => this%f_hashtable%jm_put_2(AllBinaryGameLayerManager_jstatic_ID(), j_layerManager)
            jresult => RTSLayer_jcast(j_layerInterfaceFactoryInterface%jm_getNextInstance_4(this%jm_getHashtable_0(), j_cellPoint%jm_getX_0(), j_cellPoint%jm_getY_0(), j_cellPoint%jm_getZ_0()))
            return
        end if
        jresult => CollidableDestroyableDamageableLayer_jm_getNullInstance_0()
        return
  end function

  recursive function RTSFormInput_jm_getSelectedGeographicCellPosition_0(this) result(jresult)
    class(RTSFormInput), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%f_selectedGeographicCellPosition
        return
  end function

  recursive subroutine RTSFormInput_jm_setSelectedGeographicCellPosition_1(this, j_selectedGeographicCellPosition)
    class(RTSFormInput), target :: this
    class(GeographicMapCellPosition), target, optional :: j_selectedGeographicCellPosition
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp14 => StringMaker_jnew_0()
        jtemp13 => jtemp14%jm_append_1('Selected GeographicMapCellPosition: ')
        jtemp12 => jtemp13%jm_append_1(j_selectedGeographicCellPosition%jm_toString_0())
        call this%f_logUtil%jm_putF_3(jtemp12%jm_toString_0(), this, 'setSelectedGeographicCellPosition')
        this%f_selectedGeographicCellPosition => j_selectedGeographicCellPosition
  end subroutine

  recursive function RTSFormInput_jm_isStickyItemSelected_0(this) result(jresult)
    class(RTSFormInput), target :: this
    logical :: jresult
        jresult = this%f_stickyItemSelected
        return
  end function

  recursive subroutine RTSFormInput_jm_setStickyItemSelected_1(this, j_stickyItemSelected)
    class(RTSFormInput), target :: this
    logical, value :: j_stickyItemSelected
        this%f_stickyItemSelected = j_stickyItemSelected
  end subroutine

  recursive function RTSFormInput_jm_getSelectedStickyItem_0(this) result(jresult)
    class(RTSFormInput), target :: this
    class(ABCustomItem), pointer :: jresult
        jresult => this%f_selectedStickyItem
        return
  end function

  recursive subroutine RTSFormInput_jm_setSelectedStickyItem_1(this, j_selectedStickyItem)
    class(RTSFormInput), target :: this
    class(ABCustomItem), target, optional :: j_selectedStickyItem
        this%f_selectedStickyItem => j_selectedStickyItem
  end subroutine

  recursive function RTSFormInput_jm_getSelectedStickyItemIndex_0(this) result(jresult)
    class(RTSFormInput), target :: this
    integer(4) :: jresult
        jresult = this%f_selectedStickyItemIndex
        return
  end function

  recursive subroutine RTSFormInput_jm_setSelectedStickyItemIndex_1(this, j_selectedStickyItemIndex)
    class(RTSFormInput), target :: this
    integer(4), value :: j_selectedStickyItemIndex
        this%f_selectedStickyItemIndex = j_selectedStickyItemIndex
  end subroutine

  recursive function RTSFormInput_jm_getHashtable_0(this) result(jresult)
    class(RTSFormInput), target :: this
    class(ABHashtable), pointer :: jresult
        jresult => this%f_hashtable
        return
  end function
end module RTSFormInput_m

