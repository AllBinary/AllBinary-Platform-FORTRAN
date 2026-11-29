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
! package org.allbinary.media.graphics.geography.pathfinding
module PathFindingNodeCostInfoFactory_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use PathFindingNodeCostInfoFactoryBase_m
  use PathFindingNodeCostInfo_m
  implicit none

  type, extends(PathFindingNodeCostInfoFactoryBase) :: PathFindingNodeCostInfoFactory
    type(JRef), allocatable :: f_pathFindingNodeCostInfoAdjacencyList(:,:)
  contains
    procedure :: jm_create_5 => PathFindingNodeCostInfoFactory_jm_create_5
    procedure :: jm_getInstance_4 => PathFindingNodeCostInfoFactory_jm_getInstance_4
    procedure :: jm_getInstance_2 => PathFindingNodeCostInfoFactory_jm_getInstance_2
    procedure :: jm_getTotalCost_3 => PathFindingNodeCostInfoFactory_jm_getTotalCost_3
  end type


contains

  function PathFindingNodeCostInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoFactory)
      jresult => object
    end select
  end function

  recursive function PathFindingNodeCostInfoFactory_jnew_1(j_max) result(this)
    integer(4), value :: j_max
    class(PathFindingNodeCostInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoFactory'
    
        this%f_pathFindingNodeCostInfoAdjacencyList = JR_newRefArray2(j_max, j_max)
  end function

  recursive subroutine PathFindingNodeCostInfoFactory_jm_create_5(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%jm_getInstance_4(j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd)
  end subroutine

  recursive function PathFindingNodeCostInfoFactory_jm_getInstance_4(this, j_goingToGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd) result(jresult)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_goingToGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
    class(PathFindingNodeCostInfo), pointer :: jresult
    class(PathFindingNodeCostInfo), pointer :: j_pathFindingNodeCostInfo
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_pathFindingNodeCostInfo => this%jm_getInstance_2(j_goingToGeographicMapCellPosition, j_geographicMapCellPosition)
        if ((.not. associated(j_pathFindingNodeCostInfo))) then
            j_pathFindingNodeCostInfo => PathFindingNodeCostInfo_jnew_2(j_costFromStart, j_costToEnd)
            call j_pathFindingNodeCostInfo%jm_setCalculatedTotalCost_0()
            this%f_pathFindingNodeCostInfoAdjacencyList((j_geographicMapCellPosition%jm_getId_0()) + 1, (j_goingToGeographicMapCellPosition%jm_getId_0()) + 1)%v => j_pathFindingNodeCostInfo
        else
            call j_pathFindingNodeCostInfo%jm_setCostFromStart_1(j_costFromStart)
            call j_pathFindingNodeCostInfo%jm_setCostToEnd_1(j_costToEnd)
            call j_pathFindingNodeCostInfo%jm_setCalculatedTotalCost_0()
        end if
        jresult => j_pathFindingNodeCostInfo
        return
  end function

  recursive function PathFindingNodeCostInfoFactory_jm_getInstance_2(this, j_goingToFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_goingToFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingNodeCostInfo), pointer :: jresult
        jresult => PathFindingNodeCostInfo_jcast(this%f_pathFindingNodeCostInfoAdjacencyList((j_geographicMapCellPosition%jm_getId_0()) + 1, (j_goingToFromGeographicMapCellPosition%jm_getId_0()) + 1)%v)
        return
  end function

  recursive function PathFindingNodeCostInfoFactory_jm_getTotalCost_3(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8) :: jresult
    class(PathFindingNodeCostInfo), pointer :: jtemp1
        jtemp1 => this%jm_getInstance_2(j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition)
        jresult = jtemp1%f_totalCostP
        return
  end function
end module PathFindingNodeCostInfoFactory_m

function PathFindingNodeCostInfoFactory_jnew_1_jext(p1) result(this)
  use PathFindingNodeCostInfoFactory_m, only: JObject, PathFindingNodeCostInfoFactory_jnew_1
  implicit none
      integer(4), value :: p1
  class(JObject), pointer :: this
  this => PathFindingNodeCostInfoFactory_jnew_1(p1)
end function

