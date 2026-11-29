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
! package org.allbinary.media.graphics.geography.pathfinding
module PathFindingNodeCostInfoFactoryBaseInterface_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: PathFindingNodeCostInfoFactoryBaseInterface
  contains
    procedure :: jm_create_5 => PathFindingNodeCostInfoFactoryBaseInterface_jm_create_5
    procedure :: jm_getTotalCost_3 => PathFindingNodeCostInfoFactoryBaseInterface_jm_getTotalCost_3
  end type


contains

  function PathFindingNodeCostInfoFactoryBaseInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoFactoryBaseInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoFactoryBaseInterface)
      jresult => object
    end select
  end function

  function PathFindingNodeCostInfoFactoryBaseInterface_jnew_0() result(this)
    class(PathFindingNodeCostInfoFactoryBaseInterface), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoFactoryBaseInterface'
  end function

  recursive subroutine PathFindingNodeCostInfoFactoryBaseInterface_jm_create_5(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd)
    class(PathFindingNodeCostInfoFactoryBaseInterface), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
    error stop 'AbstractMethodError: PathFindingNodeCostInfoFactoryBaseInterface.create'
  end subroutine

  recursive function PathFindingNodeCostInfoFactoryBaseInterface_jm_getTotalCost_3(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactoryBaseInterface), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8) :: jresult
    error stop 'AbstractMethodError: PathFindingNodeCostInfoFactoryBaseInterface.getTotalCost'
  end function
end module PathFindingNodeCostInfoFactoryBaseInterface_m

