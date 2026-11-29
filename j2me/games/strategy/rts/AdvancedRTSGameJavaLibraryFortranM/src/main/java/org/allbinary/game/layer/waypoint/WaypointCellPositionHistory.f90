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
module WaypointCellPositionHistory_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CellPosition_m
  use AllBinaryLayer_m
  implicit none

  type, extends(JObject) :: WaypointCellPositionHistory
    class(BasicArrayList), pointer :: f_positionList => null()
    class(BasicArrayList), pointer :: f_layerList => null()
  contains
    procedure :: jm_add_2 => WaypointCellPositionHistory_jm_add_2
    procedure :: jm_addList_2 => WaypointCellPositionHistory_jm_addList_2
    procedure :: jm_remove_1 => WaypointCellPositionHistory_jm_remove_1
    procedure :: jm_removeLayer_1 => WaypointCellPositionHistory_jm_removeLayer_1
    procedure :: jm_clear_0 => WaypointCellPositionHistory_jm_clear_0
    procedure :: jm_isCellPositionWithDrop_1 => WaypointCellPositionHistory_jm_isCellPositionWithDrop_1
    procedure :: jm_anyCellPositionWithDrop_1 => WaypointCellPositionHistory_jm_anyCellPositionWithDrop_1
    procedure :: jm_getLayerInterface_1 => WaypointCellPositionHistory_jm_getLayerInterface_1
  end type

  class(WaypointCellPositionHistory), pointer, save :: WaypointCellPositionHistory_jcell_SINGLETON => null()
  logical, save :: WaypointCellPositionHistory_jset_SINGLETON = .false.

contains

  function WaypointCellPositionHistory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WaypointCellPositionHistory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WaypointCellPositionHistory)
      jresult => object
    end select
  end function

  function WaypointCellPositionHistory_jstatic_SINGLETON() result(jresult)
    class(WaypointCellPositionHistory), pointer :: jresult
    if (.not. WaypointCellPositionHistory_jset_SINGLETON) then
      WaypointCellPositionHistory_jset_SINGLETON = .true.
      WaypointCellPositionHistory_jcell_SINGLETON => WaypointCellPositionHistory_jnew_0()
    end if
    jresult => WaypointCellPositionHistory_jcell_SINGLETON
  end function

  subroutine WaypointCellPositionHistory_jsetstatic_SINGLETON(jvalue)
    class(WaypointCellPositionHistory), target, optional :: jvalue
    WaypointCellPositionHistory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      WaypointCellPositionHistory_jcell_SINGLETON => jvalue
    else
      WaypointCellPositionHistory_jcell_SINGLETON => null()
    end if
  end subroutine

  function WaypointCellPositionHistory_jnew_0() result(this)
    class(WaypointCellPositionHistory), pointer :: this
    allocate(this)
    this%jclass = 'WaypointCellPositionHistory'
    this%f_positionList => BasicArrayListD_jnew_0()
    this%f_layerList => BasicArrayListD_jnew_0()
  end function

  recursive function WaypointCellPositionHistory_jm_getInstance_0() result(jresult)
    class(WaypointCellPositionHistory), pointer :: jresult
        jresult => WaypointCellPositionHistory_jstatic_SINGLETON()
        return
  end function

  recursive subroutine WaypointCellPositionHistory_jm_add_2(this, j_cellPosition, j_layerInterface)
    class(WaypointCellPositionHistory), target :: this
    class(CellPosition), target, optional :: j_cellPosition
    class(AllBinaryLayer), target, optional :: j_layerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_positionList%jm_add_1(j_cellPosition)
        jdiscardBoolean = this%f_layerList%jm_add_1(j_layerInterface)
  end subroutine

  recursive subroutine WaypointCellPositionHistory_jm_addList_2(this, j_list, j_layerInterface)
    class(WaypointCellPositionHistory), target :: this
    class(BasicArrayList), target, optional :: j_list
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            call this%jm_add_2(CellPosition_jcast(j_list%jm_get_1(j_index)), j_layerInterface)
            j_index = j_index - 1
        end do
  end subroutine

  recursive subroutine WaypointCellPositionHistory_jm_remove_1(this, j_cellPosition)
    class(WaypointCellPositionHistory), target :: this
    class(CellPosition), target, optional :: j_cellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_positionList%jm_indexOf_1(j_cellPosition)
        if ((j_index >= 0)) then
            jdiscardRef => this%f_positionList%jm_removeAt_1(j_index)
            jdiscardRef => this%f_layerList%jm_removeAt_1(j_index)
        end if
  end subroutine

  recursive subroutine WaypointCellPositionHistory_jm_removeLayer_1(this, j_layerInterface)
    class(WaypointCellPositionHistory), target :: this
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = 0
        do while ((j_index /= (-1)))
            j_index = this%f_layerList%jm_indexOf_1(j_layerInterface)
            if ((j_index >= 0)) then
                jdiscardRef => this%f_positionList%jm_removeAt_1(j_index)
                jdiscardRef => this%f_layerList%jm_removeAt_1(j_index)
            end if
        end do
  end subroutine

  recursive subroutine WaypointCellPositionHistory_jm_clear_0(this)
    class(WaypointCellPositionHistory), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_positionList%jm_clear_0()
        call this%f_layerList%jm_clear_0()
  end subroutine

  recursive function WaypointCellPositionHistory_jm_isCellPositionWithDrop_1(this, j_cellPosition) result(jresult)
    class(WaypointCellPositionHistory), target :: this
    class(CellPosition), target, optional :: j_cellPosition
    logical :: jresult
        jresult = this%f_positionList%jm_contains_1(j_cellPosition)
        return
  end function

  recursive function WaypointCellPositionHistory_jm_anyCellPositionWithDrop_1(this, j_list) result(jresult)
    class(WaypointCellPositionHistory), target :: this
    class(BasicArrayList), target, optional :: j_list
    logical :: jresult
    integer(4) :: j_index
        j_index = (j_list%jm_size_0() - 1)
        do while ((j_index >= 0))
            if (this%jm_isCellPositionWithDrop_1(CellPosition_jcast(j_list%jm_get_1(j_index)))) then
                jresult = .true.
                return
            end if
            j_index = j_index - 1
        end do
        jresult = .false.
        return
  end function

  recursive function WaypointCellPositionHistory_jm_getLayerInterface_1(this, j_cellPosition) result(jresult)
    class(WaypointCellPositionHistory), target :: this
    class(CellPosition), target, optional :: j_cellPosition
    class(AllBinaryLayer), pointer :: jresult
    integer(4) :: j_index
        j_index = this%f_positionList%jm_indexOf_1(j_cellPosition)
        if ((j_index >= 0)) then
            jresult => AllBinaryLayer_jcast(this%f_layerList%jm_get_1(j_index))
            return
        else
            jresult => AllBinaryLayer_jstatic_NULL_ALLBINARY_LAYER()
            return
        end if
  end function
end module WaypointCellPositionHistory_m

