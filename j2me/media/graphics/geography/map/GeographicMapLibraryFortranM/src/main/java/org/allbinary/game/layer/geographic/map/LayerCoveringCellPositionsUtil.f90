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
module LayerCoveringCellPositionsUtil_m
  use JR_m
  use BasicArrayList_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use CellPositionsUtil_m
  use GeographicMapCellPosition_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(JObject) :: LayerCoveringCellPositionsUtil
    class(CellPositionsUtil), pointer :: f_cellPositionsUtil => null()
  contains
    procedure :: jm_getAllXY_5 => LayerCoveringCellPositionsUtil_jm_getAllXY_5
    procedure :: jm_getAll_4 => LayerCoveringCellPositionsUtil_jm_getAll_4
  end type

  class(LayerCoveringCellPositionsUtil), pointer, save :: LayerCoveringCellPositionsUtil_jcell_instance => null()
  logical, save :: LayerCoveringCellPositionsUtil_jset_instance = .false.

contains

  function LayerCoveringCellPositionsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerCoveringCellPositionsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerCoveringCellPositionsUtil)
      jresult => object
    end select
  end function

  function LayerCoveringCellPositionsUtil_jstatic_instance() result(jresult)
    class(LayerCoveringCellPositionsUtil), pointer :: jresult
    if (.not. LayerCoveringCellPositionsUtil_jset_instance) then
      LayerCoveringCellPositionsUtil_jset_instance = .true.
      LayerCoveringCellPositionsUtil_jcell_instance => LayerCoveringCellPositionsUtil_jnew_0()
    end if
    jresult => LayerCoveringCellPositionsUtil_jcell_instance
  end function

  subroutine LayerCoveringCellPositionsUtil_jsetstatic_instance(jvalue)
    class(LayerCoveringCellPositionsUtil), target, optional :: jvalue
    LayerCoveringCellPositionsUtil_jset_instance = .true.
    if (present(jvalue)) then
      LayerCoveringCellPositionsUtil_jcell_instance => jvalue
    else
      LayerCoveringCellPositionsUtil_jcell_instance => null()
    end if
  end subroutine

  function LayerCoveringCellPositionsUtil_jnew_0() result(this)
    class(LayerCoveringCellPositionsUtil), pointer :: this
    allocate(this)
    this%jclass = 'LayerCoveringCellPositionsUtil'
    this%f_cellPositionsUtil => CellPositionsUtil_jm_getInstance_0()
  end function

  recursive function LayerCoveringCellPositionsUtil_jm_getInstance_0() result(jresult)
    class(LayerCoveringCellPositionsUtil), pointer :: jresult
        jresult => LayerCoveringCellPositionsUtil_jstatic_instance()
        return
  end function

  recursive function LayerCoveringCellPositionsUtil_jm_getAllXY_5(this, j_geographicMapInterface, j_layerInterface, j_x, j_y, j_reusableList) result(jresult)
    class(LayerCoveringCellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_topLeftGeographicMapCellPosition
        j_topLeftGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXY_2(j_x, j_y)
        jresult => this%jm_getAll_4(j_geographicMapInterface, j_topLeftGeographicMapCellPosition, j_layerInterface, j_reusableList)
        return
  end function

  recursive function LayerCoveringCellPositionsUtil_jm_getAll_4(this, j_geographicMapInterface, j_topLeftGeographicMapCellPosition, j_layerInterface, j_reusableList) result(jresult)
    class(LayerCoveringCellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_topLeftGeographicMapCellPosition
    class(AllBinaryLayer), target, optional :: j_layerInterface
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    integer(4) :: j_columns
    integer(4) :: j_rows
    class(AllBinaryTiledLayer), pointer :: jtemp1
    class(AllBinaryTiledLayer), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableList%jm_clear_0()
        jtemp1 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_columns = (j_layerInterface%jm_getWidth_0() / jtemp1%jm_getCellWidth_0())
        jtemp2 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_rows = (j_layerInterface%jm_getHeight_0() / jtemp2%jm_getCellHeight_0())
        if ((j_columns == 0)) then
            j_columns = 1
        end if
        if ((j_rows == 0)) then
            j_rows = 1
        end if
        jresult => this%f_cellPositionsUtil%jm_getAll_5(j_geographicMapInterface, j_topLeftGeographicMapCellPosition, j_columns, j_rows, j_reusableList)
        return
  end function
end module LayerCoveringCellPositionsUtil_m

