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
! package org.allbinary.media.graphics.geography.map
module BasicGeographicMapUtil_m
  use JR_m
  use ABLayer_m
  use LogUtil_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(JObject) :: BasicGeographicMapUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getBorderingRow_2 => BasicGeographicMapUtil_jm_getBorderingRow_2
    procedure :: jm_getBorderingColumn_2 => BasicGeographicMapUtil_jm_getBorderingColumn_2
    procedure :: jm_isSameCellPosition_2 => BasicGeographicMapUtil_jm_isSameCellPosition_2
    procedure :: jm_createAllBinaryTiledLayerArray_1 => BasicGeographicMapUtil_jm_createAllBinaryTiledLayerArray_1
    procedure :: jm_getAllBinaryTiledLayerArray_3 => BasicGeographicMapUtil_jm_getAllBinaryTiledLayerArray_3
    procedure :: jm_move_3 => BasicGeographicMapUtil_jm_move_3
    procedure :: jm_setPosition_3 => BasicGeographicMapUtil_jm_setPosition_3
  end type

  class(BasicGeographicMapUtil), pointer, save :: BasicGeographicMapUtil_jcell_instance => null()
  logical, save :: BasicGeographicMapUtil_jset_instance = .false.

contains

  function BasicGeographicMapUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMapUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMapUtil)
      jresult => object
    end select
  end function

  function BasicGeographicMapUtil_jstatic_instance() result(jresult)
    class(BasicGeographicMapUtil), pointer :: jresult
    if (.not. BasicGeographicMapUtil_jset_instance) then
      BasicGeographicMapUtil_jset_instance = .true.
      BasicGeographicMapUtil_jcell_instance => BasicGeographicMapUtil_jnew_0()
    end if
    jresult => BasicGeographicMapUtil_jcell_instance
  end function

  subroutine BasicGeographicMapUtil_jsetstatic_instance(jvalue)
    class(BasicGeographicMapUtil), target, optional :: jvalue
    BasicGeographicMapUtil_jset_instance = .true.
    if (present(jvalue)) then
      BasicGeographicMapUtil_jcell_instance => jvalue
    else
      BasicGeographicMapUtil_jcell_instance => null()
    end if
  end subroutine

  function BasicGeographicMapUtil_jnew_0() result(this)
    class(BasicGeographicMapUtil), pointer :: this
    allocate(this)
    this%jclass = 'BasicGeographicMapUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function BasicGeographicMapUtil_jm_getInstance_0() result(jresult)
    class(BasicGeographicMapUtil), pointer :: jresult
        jresult => BasicGeographicMapUtil_jstatic_instance()
        return
  end function

  recursive function BasicGeographicMapUtil_jm_getBorderingRow_2(this, j_direction, j_oldGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMapUtil), target :: this
    integer(4), value :: j_direction
    class(GeographicMapCellPosition), target, optional :: j_oldGeographicMapCellPosition
    integer(4) :: jresult
    integer(4) :: j_LOCATION_CHANGE
        j_LOCATION_CHANGE = 1
        select case (j_direction)
        case (0)
                jresult = j_oldGeographicMapCellPosition%jm_getRow_0()
                return
        case (1)
                jresult = j_oldGeographicMapCellPosition%jm_getRow_0()
                return
        case (2)
                jresult = (j_oldGeographicMapCellPosition%jm_getRow_0() + j_LOCATION_CHANGE)
                return
        case (3)
                jresult = (j_oldGeographicMapCellPosition%jm_getRow_0() - j_LOCATION_CHANGE)
                return
        case default
                error stop JR_toString(JR_newJObject('Exception'))
        end select
  end function

  recursive function BasicGeographicMapUtil_jm_getBorderingColumn_2(this, j_direction, j_oldGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMapUtil), target :: this
    integer(4), value :: j_direction
    class(GeographicMapCellPosition), target, optional :: j_oldGeographicMapCellPosition
    integer(4) :: jresult
    integer(4) :: j_LOCATION_CHANGE
        j_LOCATION_CHANGE = 1
        select case (j_direction)
        case (0)
                jresult = (j_oldGeographicMapCellPosition%jm_getColumn_0() - j_LOCATION_CHANGE)
                return
        case (1)
                jresult = (j_oldGeographicMapCellPosition%jm_getColumn_0() + j_LOCATION_CHANGE)
                return
        case (2)
                jresult = j_oldGeographicMapCellPosition%jm_getColumn_0()
                return
        case (3)
                jresult = j_oldGeographicMapCellPosition%jm_getColumn_0()
                return
        case default
                error stop JR_toString(JR_newJObject('Exception'))
        end select
  end function

  recursive function BasicGeographicMapUtil_jm_isSameCellPosition_2(this, j_fromGeographicMapCellPosition, j_toGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMapUtil), target :: this
    class(GeographicMapCellPosition), target, optional :: j_fromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_toGeographicMapCellPosition
    logical :: jresult
    integer(4) :: j_fromColumn
    integer(4) :: j_fromRow
    integer(4) :: j_goColumn
    integer(4) :: j_goRow
        j_fromColumn = j_fromGeographicMapCellPosition%jm_getColumn_0()
        j_fromRow = j_fromGeographicMapCellPosition%jm_getRow_0()
        j_goColumn = j_toGeographicMapCellPosition%jm_getColumn_0()
        j_goRow = j_toGeographicMapCellPosition%jm_getRow_0()
        if (((j_fromColumn == j_goColumn) .and. (j_fromRow == j_goRow))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function BasicGeographicMapUtil_jm_createAllBinaryTiledLayerArray_1(this, j_geographicMapInterfaceArray) result(jresult)
    class(BasicGeographicMapUtil), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef), allocatable :: jresult(:)
    type(JRef), allocatable :: j_tiledLayerArray(:)
        j_tiledLayerArray = JR_newRefArray(size(j_geographicMapInterfaceArray, 1))
        jresult = this%jm_getAllBinaryTiledLayerArray_3(j_geographicMapInterfaceArray, j_tiledLayerArray, 0)
        return
  end function

  recursive function BasicGeographicMapUtil_jm_getAllBinaryTiledLayerArray_3(this, j_geographicMapInterfaceArray, j_tiledLayerArray, j_startIndex) result(jresult)
    class(BasicGeographicMapUtil), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_tiledLayerArray(:)
    integer(4), value :: j_startIndex
    type(JRef), allocatable :: jresult(:)
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    integer(4) :: j_size
    integer(4) :: j_count
    integer(4) :: j_index
    integer(4) :: jtemp1
    integer(4) :: jtemp2
        continue
        j_size = size(j_geographicMapInterfaceArray, 1)
        j_count = 0
        j_index = (j_size + j_startIndex)
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= j_startIndex))) exit
            j_geographicMapInterface => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v)
            jtemp1 = j_count
            j_count = j_count + 1
            j_tiledLayerArray((jtemp1) + 1)%v => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        end do
        jresult = j_tiledLayerArray
        return
  end function

  recursive subroutine BasicGeographicMapUtil_jm_move_3(this, j_geographicMapInterfaceArray, j_dx, j_dy)
    class(BasicGeographicMapUtil), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    integer(4) :: j_size
    integer(4) :: j_index
    class(AllBinaryTiledLayer), pointer :: jtemp3
    integer(4) :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        j_size = size(j_geographicMapInterfaceArray, 1)
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp4 = j_index
            if (.not. ((jtemp4 >= 0))) exit
            j_geographicMapInterface => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v)
            jtemp3 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            call jtemp3%jm_moveDXY_2(j_dx, j_dy)
        end do
  end subroutine

  recursive subroutine BasicGeographicMapUtil_jm_setPosition_3(this, j_geographicMapInterfaceArray, j_x, j_y)
    class(BasicGeographicMapUtil), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BasicGeographicMap), pointer :: j_geographicMapInterface
    integer(4) :: j_size
    integer(4) :: j_index
    class(AllBinaryTiledLayer), pointer :: jtemp5
    class(AllBinaryTiledLayer), pointer :: jtemp6
    integer(4) :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        j_size = size(j_geographicMapInterfaceArray, 1)
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp7 = j_index
            if (.not. ((jtemp7 >= 0))) exit
            j_geographicMapInterface => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v)
            jtemp6 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            jtemp5 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            call jtemp5%jm_setPosition_3(j_x, j_y, jtemp6%jm_getZP_0())
        end do
  end subroutine
end module BasicGeographicMapUtil_m

