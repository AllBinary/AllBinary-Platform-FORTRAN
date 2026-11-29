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
module CompositeRTSFormInput_m
  use JR_m
  use RTSPlayerLayerInterface_m
  use ABCustomItem_m
  use CommonStrings_m
  use Group_m
  use AllBinaryGameLayerManager_m
  use CollidableDestroyableDamageableLayer_m
  use GPoint_m
  use ScrollSelectionForm_m
  use AllBinaryLayerManager_m
  use BasicGeographicMap_m
  use GeographicMapCompositeInterface_m
  use CommonLabels_m
  use RTSFormInput_m
  use WaypointRTSFormInput_m
  use UnitRTSFormInput_m
  implicit none

  type, extends(RTSFormInput) :: CompositeRTSFormInput
    type(JRef), allocatable :: f_rtsFormInputArray(:)
    integer(4), allocatable :: f_itemIndex(:)
    logical :: f_isPrimaryWaypointCreator = .false.
  contains
    procedure :: jm_setAllBinaryGameLayerManager_1 => CompositeRTSFormInput_jm_setAllBinaryGameLayerManager_1
    procedure :: jm_processAtPoint_4 => CompositeRTSFormInput_jm_processAtPoint_4
    procedure :: jm_processGameSpecific_5 => CompositeRTSFormInput_jm_processGameSpecific_5
    procedure :: jm_processSticky_4 => CompositeRTSFormInput_jm_processSticky_4
    procedure :: jm_processStickyGameSpecific_5 => CompositeRTSFormInput_jm_processStickyGameSpecific_5
    procedure :: jm_getSelectedStickyItemIndex_0 => CompositeRTSFormInput_jm_getSelectedStickyItemIndex_0
    procedure :: jm_isStickyItemSelected_0 => CompositeRTSFormInput_jm_isStickyItemSelected_0
    procedure :: jm_setStickyItemSelected_1 => CompositeRTSFormInput_jm_setStickyItemSelected_1
    procedure :: jm_getSelectedStickyItem_0 => CompositeRTSFormInput_jm_getSelectedStickyItem_0
    procedure :: jm_setSelectedStickyItem_1 => CompositeRTSFormInput_jm_setSelectedStickyItem_1
  end type


contains

  function CompositeRTSFormInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CompositeRTSFormInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CompositeRTSFormInput)
      jresult => object
    end select
  end function

  recursive function CompositeRTSFormInput_jnew_3(j_groupInterface, j_isPrimaryWaypointCreator, j_itemIndex) result(this)
    type(JRef) :: j_groupInterface(:)
    logical, value :: j_isPrimaryWaypointCreator
    integer(4) :: j_itemIndex(:)
    class(CompositeRTSFormInput), pointer :: this
    allocate(this)
    this%jclass = 'CompositeRTSFormInput'
    
    
    
        continue ! super()
        this%f_itemIndex = j_itemIndex
        this%f_isPrimaryWaypointCreator = j_isPrimaryWaypointCreator
        this%f_rtsFormInputArray = JR_newRefArray(2)
        this%f_rtsFormInputArray((0) + 1)%v => WaypointRTSFormInput_jnew_2(this%f_groupInterfaceArray, j_isPrimaryWaypointCreator)
        this%f_rtsFormInputArray((1) + 1)%v => UnitRTSFormInput_jnew_1(this%f_groupInterfaceArray)
  end function

  recursive subroutine CompositeRTSFormInput_jm_setAllBinaryGameLayerManager_1(this, j_allBinaryGameLayerManager)
    class(CompositeRTSFormInput), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(GeographicMapCompositeInterface), pointer :: j_geographicMapCompositeInterface
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSFormInput%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
        j_geographicMapCompositeInterface => GeographicMapCompositeInterface_jcast(j_allBinaryGameLayerManager)
        associate (jstaticref1 => j_geographicMapCompositeInterface%jm_getGeographicMapInterface_0())
        j_geographicMapInterface => jstaticref1((0) + 1)
        end associate
        j_size = size(this%f_rtsFormInputArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref2 => RTSFormInput_jcast(this%f_rtsFormInputArray((j_index) + 1)%v))
            call jstaticref2%jm_setAllBinaryGameLayerManager_1(j_allBinaryGameLayerManager)
            end associate
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine CompositeRTSFormInput_jm_processAtPoint_4(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
    class(CompositeRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GPoint), target, optional :: j_point
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    integer(4) :: j_index
    logical :: jsc_N81217
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_scrollSelectionForm => j_rtsPlayerLayerInterface%jm_getCurrentScrollSelectionForm_0()
        j_index = j_scrollSelectionForm%jm_getSelectedIndexForPoint_1(j_point)
        jsc_N81217 = this%jm_isStickyItemSelected_0()
        if (jsc_N81217) then
            jsc_N81217 = JR_same(j_associatedRtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        end if
        if (jsc_N81217) then
            if ((this%jm_getSelectedStickyItemIndex_0() <= this%f_itemIndex((0) + 1))) then
                associate (jstaticref3 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
                call jstaticref3%jm_processAtPoint_4(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
                end associate
            end if
        else if ((j_index > this%f_itemIndex((0) + 1))) then
            associate (jstaticref4 => RTSFormInput_jcast(this%f_rtsFormInputArray((1) + 1)%v))
            call jstaticref4%jm_processAtPoint_4(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
            end associate
        end if
  end subroutine

  recursive subroutine CompositeRTSFormInput_jm_processGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(CompositeRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(CommonLabels), pointer :: jtemp1
    logical :: jsc_N81792
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp1 => CommonLabels_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3((((jtemp1%f_INDEX_LABEL // JR_intString(j_index)) // ' > ') // JR_intString(this%f_itemIndex((0) + 1))), this, j_commonStrings%f_PROCESS)
        jsc_N81792 = this%jm_isStickyItemSelected_0()
        if (jsc_N81792) then
            jsc_N81792 = JR_same(j_associatedRtsLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0())
        end if
        if (jsc_N81792) then
            if ((this%jm_getSelectedStickyItemIndex_0() <= this%f_itemIndex((0) + 1))) then
                associate (jstaticref5 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
                call jstaticref5%jm_processGameSpecific_5(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
                end associate
            end if
        else if ((j_index > this%f_itemIndex((0) + 1))) then
            associate (jstaticref6 => RTSFormInput_jcast(this%f_rtsFormInputArray((1) + 1)%v))
            call jstaticref6%jm_processGameSpecific_5(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
            end associate
        end if
  end subroutine

  recursive function CompositeRTSFormInput_jm_processSticky_4(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point) result(jresult)
    class(CompositeRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(GPoint), target, optional :: j_point
    logical :: jresult
        associate (jstaticref7 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        jresult = jstaticref7%jm_processSticky_4(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_point)
        end associate
        return
  end function

  recursive subroutine CompositeRTSFormInput_jm_processStickyGameSpecific_5(this, j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
    class(CompositeRTSFormInput), target :: this
    class(CollidableDestroyableDamageableLayer), target, optional :: j_associatedRtsLayer
    class(RTSPlayerLayerInterface), target, optional :: j_rtsPlayerLayerInterface
    class(AllBinaryLayerManager), target, optional :: j_layerManager
    class(ABCustomItem), target, optional :: j_item
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref8 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        call jstaticref8%jm_processStickyGameSpecific_5(j_associatedRtsLayer, j_rtsPlayerLayerInterface, j_layerManager, j_item, j_index)
        end associate
  end subroutine

  recursive function CompositeRTSFormInput_jm_getSelectedStickyItemIndex_0(this) result(jresult)
    class(CompositeRTSFormInput), target :: this
    integer(4) :: jresult
        associate (jstaticref9 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        jresult = jstaticref9%jm_getSelectedStickyItemIndex_0()
        end associate
        return
  end function

  recursive function CompositeRTSFormInput_jm_isStickyItemSelected_0(this) result(jresult)
    class(CompositeRTSFormInput), target :: this
    logical :: jresult
        associate (jstaticref10 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        jresult = jstaticref10%jm_isStickyItemSelected_0()
        end associate
        return
  end function

  recursive subroutine CompositeRTSFormInput_jm_setStickyItemSelected_1(this, j_stickyItemSelected)
    class(CompositeRTSFormInput), target :: this
    logical, value :: j_stickyItemSelected
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref11 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        call jstaticref11%jm_setStickyItemSelected_1(j_stickyItemSelected)
        end associate
  end subroutine

  recursive function CompositeRTSFormInput_jm_getSelectedStickyItem_0(this) result(jresult)
    class(CompositeRTSFormInput), target :: this
    class(ABCustomItem), pointer :: jresult
        associate (jstaticref12 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        jresult => jstaticref12%jm_getSelectedStickyItem_0()
        end associate
        return
  end function

  recursive subroutine CompositeRTSFormInput_jm_setSelectedStickyItem_1(this, j_selectedStickyItem)
    class(CompositeRTSFormInput), target :: this
    class(ABCustomItem), target, optional :: j_selectedStickyItem
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref13 => RTSFormInput_jcast(this%f_rtsFormInputArray((0) + 1)%v))
        call jstaticref13%jm_setSelectedStickyItem_1(j_selectedStickyItem)
        end associate
  end subroutine
end module CompositeRTSFormInput_m

