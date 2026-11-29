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
module LayerPartialCellPositionsUtil_m
  use JR_m
  use BasicArrayList_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  implicit none

  type, extends(JObject) :: LayerPartialCellPositionsUtil
  contains
    procedure :: jm_getAll_3 => LayerPartialCellPositionsUtil_jm_getAll_3
    procedure :: jm_getAllDXY_5 => LayerPartialCellPositionsUtil_jm_getAllDXY_5
  end type

  class(LayerPartialCellPositionsUtil), pointer, save :: LayerPartialCellPositionsUtil_jcell_instance => null()
  logical, save :: LayerPartialCellPositionsUtil_jset_instance = .false.

contains

  function LayerPartialCellPositionsUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerPartialCellPositionsUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerPartialCellPositionsUtil)
      jresult => object
    end select
  end function

  function LayerPartialCellPositionsUtil_jstatic_instance() result(jresult)
    class(LayerPartialCellPositionsUtil), pointer :: jresult
    if (.not. LayerPartialCellPositionsUtil_jset_instance) then
      LayerPartialCellPositionsUtil_jset_instance = .true.
      LayerPartialCellPositionsUtil_jcell_instance => LayerPartialCellPositionsUtil_jnew_0()
    end if
    jresult => LayerPartialCellPositionsUtil_jcell_instance
  end function

  subroutine LayerPartialCellPositionsUtil_jsetstatic_instance(jvalue)
    class(LayerPartialCellPositionsUtil), target, optional :: jvalue
    LayerPartialCellPositionsUtil_jset_instance = .true.
    if (present(jvalue)) then
      LayerPartialCellPositionsUtil_jcell_instance => jvalue
    else
      LayerPartialCellPositionsUtil_jcell_instance => null()
    end if
  end subroutine

  function LayerPartialCellPositionsUtil_jnew_0() result(this)
    class(LayerPartialCellPositionsUtil), pointer :: this
    allocate(this)
    this%jclass = 'LayerPartialCellPositionsUtil'
  end function

  recursive function LayerPartialCellPositionsUtil_jm_getAll_3(this, j_geographicMapInterface, j_layerInterface, j_reusableList) result(jresult)
    class(LayerPartialCellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(AllBinaryLayer), target, optional :: j_layerInterface
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_topLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_topRightGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomRightGeographicMapCellPosition
    logical :: jsc_N70607
    logical :: jsc_N70715
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableList%jm_clear_0()
        j_topLeftGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2(j_layerInterface%jm_getXP_0(), j_layerInterface%jm_getYP_0())
        j_topRightGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2((j_layerInterface%jm_getXP_0() + j_layerInterface%jm_getWidth_0()), j_layerInterface%jm_getYP_0())
        j_bottomLeftGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2(j_layerInterface%jm_getXP_0(), (j_layerInterface%jm_getYP_0() + j_layerInterface%jm_getHeight_0()))
        j_bottomRightGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2((j_layerInterface%jm_getXP_0() + j_layerInterface%jm_getWidth_0()), (j_layerInterface%jm_getYP_0() + j_layerInterface%jm_getHeight_0()))
        if ((.not. JR_same(j_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_topLeftGeographicMapCellPosition)
        end if
        if (((.not. JR_same(j_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) .and. (.not. JR_same(j_topLeftGeographicMapCellPosition, j_topRightGeographicMapCellPosition)))) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_topRightGeographicMapCellPosition)
        end if
        jsc_N70607 = (.not. JR_same(j_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))
        if (jsc_N70607) then
            jsc_N70607 = (.not. j_reusableList%jm_contains_1(j_bottomLeftGeographicMapCellPosition))
        end if
        if (jsc_N70607) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_bottomLeftGeographicMapCellPosition)
        end if
        jsc_N70715 = (.not. JR_same(j_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))
        if (jsc_N70715) then
            jsc_N70715 = (.not. j_reusableList%jm_contains_1(j_bottomRightGeographicMapCellPosition))
        end if
        if (jsc_N70715) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_bottomRightGeographicMapCellPosition)
        end if
        jresult => j_reusableList
        return
  end function

  recursive function LayerPartialCellPositionsUtil_jm_getAllDXY_5(this, j_geographicMapInterface, j_layerInterface, j_dx, j_dy, j_reusableList) result(jresult)
    class(LayerPartialCellPositionsUtil), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(BasicArrayList), target, optional :: j_reusableList
    class(BasicArrayList), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_topLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_topRightGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomLeftGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_bottomRightGeographicMapCellPosition
    logical :: jsc_N71630
    logical :: jsc_N71738
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_reusableList%jm_clear_0()
        j_topLeftGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2((j_layerInterface%jm_getXP_0() + j_dx), (j_layerInterface%jm_getYP_0() + j_dy))
        j_topRightGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2(((j_layerInterface%jm_getXP_0() + j_layerInterface%jm_getWidth_0()) + j_dx), (j_layerInterface%jm_getYP_0() + j_dy))
        j_bottomLeftGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2((j_layerInterface%jm_getXP_0() + j_dx), ((j_layerInterface%jm_getYP_0() + j_layerInterface%jm_getHeight_0()) + j_dy))
        j_bottomRightGeographicMapCellPosition => j_geographicMapInterface%jm_getCellPositionAtXYNoThrow_2(((j_layerInterface%jm_getXP_0() + j_layerInterface%jm_getWidth_0()) + j_dx), ((j_layerInterface%jm_getYP_0() + j_layerInterface%jm_getHeight_0()) + j_dy))
        if ((.not. JR_same(j_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_topLeftGeographicMapCellPosition)
        end if
        if (((.not. JR_same(j_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219())) .and. (.not. JR_same(j_topLeftGeographicMapCellPosition, j_topRightGeographicMapCellPosition)))) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_topRightGeographicMapCellPosition)
        end if
        jsc_N71630 = (.not. JR_same(j_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))
        if (jsc_N71630) then
            jsc_N71630 = (.not. j_reusableList%jm_contains_1(j_bottomLeftGeographicMapCellPosition))
        end if
        if (jsc_N71630) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_bottomLeftGeographicMapCellPosition)
        end if
        jsc_N71738 = (.not. JR_same(j_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()))
        if (jsc_N71738) then
            jsc_N71738 = (.not. j_reusableList%jm_contains_1(j_bottomRightGeographicMapCellPosition))
        end if
        if (jsc_N71738) then
            jdiscardBoolean = j_reusableList%jm_add_1(j_bottomRightGeographicMapCellPosition)
        end if
        jresult => j_reusableList
        return
  end function

  recursive function LayerPartialCellPositionsUtil_jm_getInstance_0() result(jresult)
    class(LayerPartialCellPositionsUtil), pointer :: jresult
        jresult => LayerPartialCellPositionsUtil_jstatic_instance()
        return
  end function
end module LayerPartialCellPositionsUtil_m

