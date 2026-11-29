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
! package org.allbinary.game.layer
module GeographicMapCellPositionArea_m
  use JR_m
  use BasicArrayList_m
  use CircularIndexUtil_m
  use LayerCoveringCellPositionsUtil_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use CellPositionsUtil_m
  use GeographicMapCellPosition_m
  use BasicArrayListS_m
  use BasicArrayListUtil_m
  use GeographicMapCellPositionAreaBase_m
  implicit none

  type, extends(GeographicMapCellPositionAreaBase) :: GeographicMapCellPositionArea
    class(CellPositionsUtil), pointer :: f_cellPositionsUtil => null()
    class(LayerCoveringCellPositionsUtil), pointer :: f_layerCoveringCellPositionsUtil => null()
    class(BasicArrayList), pointer :: f_reusableOccupyingGeographicMapCellPositionList => null()
    class(BasicArrayList), pointer :: f_reusableSurroundingGeographicMapCellPositionList => null()
    class(CircularIndexUtil), pointer :: f_surroundingCircularIndexUtil => null()
    class(AllBinaryLayer), pointer :: f_layerInterface => null()
    class(BasicArrayList), pointer :: f_LIST => null()
    class(BasicArrayList), pointer :: f_occupyingGeographicMapCellPositionList => null()
    class(BasicArrayList), pointer :: f_surroundingGeographicMapCellPositionList => null()
  contains
    procedure :: jm_update_1 => GeographicMapCellPositionArea_jm_update_1
    procedure :: jm_getOccupyingGeographicMapCellPositionList_0 => GeographicMapCellPositionArea_jm_getOccupyingGeographi_278eeb28
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => GeographicMapCellPositionArea_jm_getSurroundingGeograp_3c38ebd7
    procedure :: jm_getNextSurroundingGeographicMapCellPosition_0 => GeographicMapCellPositionArea_jm_getNextSurroundingGeo_dce41d6c
  end type


contains

  function GeographicMapCellPositionArea_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionArea), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionArea)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellPositionArea_jnew_1(j_layerInterface) result(this)
    class(AllBinaryLayer), target, optional :: j_layerInterface
    class(GeographicMapCellPositionArea), pointer :: this
    class(BasicArrayListUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GeographicMapCellPositionArea'
    this%f_cellPositionsUtil => CellPositionsUtil_jm_getInstance_0()
    this%f_layerCoveringCellPositionsUtil => LayerCoveringCellPositionsUtil_jm_getInstance_0()
    this%f_reusableOccupyingGeographicMapCellPositionList => BasicArrayListS_jnew_1(4)
    this%f_reusableSurroundingGeographicMapCellPositionList => BasicArrayListS_jnew_1(12)
    this%f_surroundingCircularIndexUtil => CircularIndexUtil_jm_createInstance_1(0)
    
    jtemp1 => BasicArrayListUtil_jm_getInstance_0()
    this%f_LIST => jtemp1%jm_getImmutableInstance_0()
    this%f_occupyingGeographicMapCellPositionList => this%f_LIST
    this%f_surroundingGeographicMapCellPositionList => this%f_LIST
        this%f_layerInterface => j_layerInterface
  end function

  recursive subroutine GeographicMapCellPositionArea_jm_update_1(this, j_geographicMapInterface)
    class(GeographicMapCellPositionArea), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_occupyingGeographicMapCellPositionList => this%f_layerCoveringCellPositionsUtil%jm_getAllXY_5(j_geographicMapInterface, this%f_layerInterface, this%f_layerInterface%jm_getXP_0(), this%f_layerInterface%jm_getYP_0(), this%f_reusableOccupyingGeographicMapCellPositionList)
        this%f_surroundingGeographicMapCellPositionList => this%f_cellPositionsUtil%jm_getAllSurrounding_3(j_geographicMapInterface, this%f_occupyingGeographicMapCellPositionList, this%f_reusableSurroundingGeographicMapCellPositionList)
        call this%f_surroundingCircularIndexUtil%jm_setSize_1(this%f_surroundingGeographicMapCellPositionList%jm_size_0())
  end subroutine

  recursive function GeographicMapCellPositionArea_jm_getOccupyingGeographi_278eeb28(this) result(jresult)
    class(GeographicMapCellPositionArea), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_occupyingGeographicMapCellPositionList
        return
  end function

  recursive function GeographicMapCellPositionArea_jm_getSurroundingGeograp_3c38ebd7(this) result(jresult)
    class(GeographicMapCellPositionArea), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_surroundingGeographicMapCellPositionList
        return
  end function

  recursive function GeographicMapCellPositionArea_jm_getNextSurroundingGeo_dce41d6c(this) result(jresult)
    class(GeographicMapCellPositionArea), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPosition => GeographicMapCellPosition_jcast(this%f_surroundingGeographicMapCellPositionList%jm_get_1(this%f_surroundingCircularIndexUtil%jm_getIndex_0()))
        jdiscardInt = this%f_surroundingCircularIndexUtil%jm_next_0()
        jresult => j_geographicMapCellPosition
        return
  end function
end module GeographicMapCellPositionArea_m

