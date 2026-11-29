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
! package org.allbinary.game.input
module SelectAdvancedRTSLayerVisitor_m
  use JR_m
  use AssignWaypointsUtil_m
  use AdvancedRTSGameLayer_m
  use RTSLayer_m
  use BuildingLayer_m
  use CollidableDestroyableDamageableLayer_m
  use UnitLayer_m
  use NullUtil_m
  use BasicArrayList_m
  use Visitor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(Visitor) :: SelectAdvancedRTSLayerVisitor
    class(SelectedRTSLayersPlayerGameInput), pointer :: f_selectedRTSLayersPlayerGameInput => null()
  contains
    procedure :: jm_visit_1 => SelectAdvancedRTSLayerVisitor_jm_visit_1
  end type


contains

  function SelectAdvancedRTSLayerVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectAdvancedRTSLayerVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectAdvancedRTSLayerVisitor)
      jresult => object
    end select
  end function

  recursive function SelectAdvancedRTSLayerVisitor_jnew_1(j_selectedRTSLayersPlayerGameInput) result(this)
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(SelectAdvancedRTSLayerVisitor), pointer :: this
    allocate(this)
    this%jclass = 'SelectAdvancedRTSLayerVisitor'
    
        this%f_selectedRTSLayersPlayerGameInput => j_selectedRTSLayersPlayerGameInput
  end function

  recursive function SelectAdvancedRTSLayerVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(SelectAdvancedRTSLayerVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    class(CollidableDestroyableDamageableLayer), pointer :: j_selectedLayer
    class(AdvancedRTSGameLayer), pointer :: j_rtsGameLayer
    class(AssignWaypointsUtil), pointer :: j_assignWaypointsUtil
    class(BasicArrayList), pointer :: j_list
    class(RTSLayer), pointer :: j_currentRTSLayer
    class(UnitLayer), pointer :: j_unitLayer
    integer(4) :: j_index
    class(NullUtil), pointer :: jtemp1
    logical :: jsc_N78650
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_selectedLayer => CollidableDestroyableDamageableLayer_jcast(j_anyType)
        jsc_N78650 = (.not. JR_same(j_selectedLayer, CollidableDestroyableDamageableLayer_jm_getNullInstance_0()))
        if (jsc_N78650) then
            jsc_N78650 = (j_selectedLayer%jm_getType_0() == BuildingLayer_jm_getStaticType_0())
        end if
        if (jsc_N78650) then
            j_rtsGameLayer => AdvancedRTSGameLayer_jcast(j_selectedLayer)
            j_assignWaypointsUtil => AssignWaypointsUtil_jm_getInstance_0()
            j_list => this%f_selectedRTSLayersPlayerGameInput%jm_getSelectedBasicArrayList_0()
            continue
            continue
            j_index = (j_list%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_currentRTSLayer => RTSLayer_jcast(j_list%jm_get_1(j_index))
                if ((j_currentRTSLayer%jm_getType_0() == UnitLayer_jm_getStaticType_0())) then
                    j_unitLayer => UnitLayer_jcast(j_currentRTSLayer)
                    call j_unitLayer%jm_setParentLayer_1(j_rtsGameLayer)
                    call j_assignWaypointsUtil%jm_set_2(j_unitLayer, j_rtsGameLayer)
                end if
                j_index = j_index - 1
            end do
        end if
        jtemp1 => NullUtil_jm_getInstance_0()
        jresult => jtemp1%f_NULL_OBJECT
        return
  end function
end module SelectAdvancedRTSLayerVisitor_m

