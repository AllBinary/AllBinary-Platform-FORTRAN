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
module CellPositionsUtil_m
  use JR_m
  use BasicArrayList_m
  use AllBinaryTiledLayer_m
  use BasicArrayListS_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  implicit none

  type, extends(JObject) :: CellPositionsUtil
    class(BasicArrayList), pointer :: f_reusableSingleThreadedSurroundingList => null()
    integer(4), allocatable :: f_surroundArray(:,:)
  contains
    procedure :: jm_getAll_5 => CellPositionsUtil_jm_getAll_5
    procedure :: jm_getAllSurrounding_3 => CellPositionsUtil_jm_getAllSurrounding_3
    procedure :: jm_getAllSurroundingAt_3 => CellPositionsUtil_jm_getAllSurroundingAt_3
  end type

  class(CellPositionsUtil), pointer, save :: CellPositionsUtil_jcell_instance => null()
  logical, save :: CellPositionsUtil_jset_instance = .false.

contains

  function CellPositionsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CellPositionsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CellPositionsUtil)
      jresult => object
    end select
  end function

  function CellPositionsUtil_jstatic_instance() result(jresult)
    class(CellPositionsUtil), pointer :: jresult
    if (.not. CellPositionsUtil_jset_instance) then
      CellPositionsUtil_jset_instance = .true.
      CellPositionsUtil_jcell_instance => CellPositionsUtil_jnew_0()
    end if
    jresult => CellPositionsUtil_jcell_instance
  end function

  subroutine CellPositionsUtil_jsetstatic_instance(jvalue)
    class(CellPositionsUtil), target, optional :: jvalue
    CellPositionsUtil_jset_instance = .true.
    if (present(jvalue)) then
      CellPositionsUtil_jcell_instance => jvalue
    else
      CellPositionsUtil_jcell_instance => null()
    end if
  end subroutine

  function CellPositionsUtil_jnew_0() result(this)
    class(CellPositionsUtil), pointer :: this
    allocate(this)
    this%jclass = 'CellPositionsUtil'
    this%f_reusableSingleThreadedSurroundingList => BasicArrayListS_jnew_1(8)
    this%f_surroundArray = reshape([integer(4) :: (-1), (-1), 0, (-1), 1, (-1), (-1), 1, 0, 1, 1, 1, 1, 0, (-1), 0], [8, 2], order=[2, 1])
  end function

  recursive function CellPositionsUtil_jm_getInstance_0() result(jresult)
    class(CellPositionsUtil), pointer :: jresult
        jresult => CellPositionsUtil_jstatic_instance()
        return
  end function

  recursive function CellPositionsUtil_jm_getAll_5(this, j_geographicMapInterface, j_topRightGeographicMapCellPosition, j_columns, j_rows, j_reusableList) result(jresult)
    class(CellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_topRightGeographicMapCellPosition
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    integer(4) :: j_lastColumn
    integer(4) :: j_lastRow
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    class(AllBinaryTiledLayer), pointer :: jtemp1
    class(AllBinaryTiledLayer), pointer :: jtemp2
    logical :: jsc_N69277
    logical :: jsc_N69284
    logical :: jsc_N69347
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableList%jm_clear_0()
        j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_lastColumn = (j_topRightGeographicMapCellPosition%jm_getColumn_0() + j_columns)
        j_lastRow = (j_topRightGeographicMapCellPosition%jm_getRow_0() + j_rows)
        jsc_N69284 = (j_columns > 1)
        if (jsc_N69284) then
            jtemp1 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            jsc_N69284 = (j_lastColumn > jtemp1%jm_getColumns_0())
        end if
        jsc_N69277 = (jsc_N69284)
        if (.not. jsc_N69277) then
            jsc_N69347 = (j_rows > 1)
            if (jsc_N69347) then
                jtemp2 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
                jsc_N69347 = (j_lastRow > jtemp2%jm_getRows_0())
            end if
            jsc_N69277 = (jsc_N69347)
        end if
        if (jsc_N69277) then
            jresult => j_reusableList
            return
        end if
        j_rowIndex = 0
        do while ((j_rowIndex < j_rows))
            j_columnIndex = 0
            do while ((j_columnIndex < j_columns))
                j_geographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2((j_topRightGeographicMapCellPosition%jm_getColumn_0() + j_columnIndex), (j_topRightGeographicMapCellPosition%jm_getRow_0() + j_rowIndex))
                jdiscardBoolean = j_reusableList%jm_add_1(j_geographicMapCellPosition)
                j_columnIndex = j_columnIndex + 1
            end do
            j_rowIndex = j_rowIndex + 1
        end do
        jresult => j_reusableList
        return
  end function

  recursive function CellPositionsUtil_jm_getAllSurrounding_3(this, j_geographicMapInterface, j_occupyList, j_reusableList) result(jresult)
    class(CellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicArrayList), target, optional :: j_occupyList
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_layerGeographicMapCellPosition
    class(BasicArrayList), pointer :: j_surroundingGeographicMapCellPositionList
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index2
    integer(4) :: j_index
    logical :: jsc_N70212
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableList%jm_clear_0()
        j_index = (j_occupyList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_layerGeographicMapCellPosition => GeographicMapCellPosition_jcast(j_occupyList%jm_get_1(j_index))
            j_surroundingGeographicMapCellPositionList => this%jm_getAllSurroundingAt_3(j_geographicMapInterface, j_layerGeographicMapCellPosition, this%f_reusableSingleThreadedSurroundingList)
            j_index2 = (j_surroundingGeographicMapCellPositionList%jm_size_0() - 1)
            do while ((j_index2 >= 0))
                j_geographicMapCellPosition => GeographicMapCellPosition_jcast(j_surroundingGeographicMapCellPositionList%jm_get_1(j_index2))
                jsc_N70212 = (.not. j_reusableList%jm_contains_1(j_geographicMapCellPosition))
                if (jsc_N70212) then
                    jsc_N70212 = (.not. j_occupyList%jm_contains_1(j_geographicMapCellPosition))
                end if
                if (jsc_N70212) then
                    jdiscardBoolean = j_reusableList%jm_add_1(j_geographicMapCellPosition)
                end if
                j_index2 = j_index2 - 1
            end do
            j_index = j_index - 1
        end do
        jresult => j_reusableList
        return
  end function

  recursive function CellPositionsUtil_jm_getAllSurroundingAt_3(this, j_geographicMapInterface, j_layerGeographicMapCellPosition, j_reusableSurroundingList) result(jresult)
    class(CellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_layerGeographicMapCellPosition
    class(BasicArrayList), target, optional :: j_reusableSurroundingList
    class(BasicArrayList), pointer :: jresult
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_row
    integer(4) :: j_column
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableSurroundingList%jm_clear_0()
        j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        continue
        continue
        j_index = 0
        do while ((j_index < 8))
            j_column = (j_layerGeographicMapCellPosition%jm_getColumn_0() + this%f_surroundArray((j_index) + 1, (0) + 1))
            j_row = (j_layerGeographicMapCellPosition%jm_getRow_0() + this%f_surroundArray((j_index) + 1, (1) + 1))
            if (j_tiledLayer%jm_isOnTileLayer_2(j_column, j_row)) then
                j_geographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_column, j_row)
                jdiscardBoolean = j_reusableSurroundingList%jm_add_1(j_geographicMapCellPosition)
            end if
            j_index = j_index + 1
        end do
        jresult => j_reusableSurroundingList
        return
  end function
end module CellPositionsUtil_m

