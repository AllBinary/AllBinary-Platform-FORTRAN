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
module PathFindingNodeCostInfoFactoryInterface_m
  use JR_m
  use GeographicMapCellPosition_m
  use PathFindingNodeCostInfoFactoryBaseInterface_m
  use PathFindingNodeCostInfo_m
  implicit none

  type, extends(PathFindingNodeCostInfoFactoryBaseInterface) :: PathFindingNodeCostInfoFactoryInterface
  contains
    procedure :: jm_getInstance_4 => PathFindingNodeCostInfoFactoryInterface_jm_getInstance_4
    procedure :: jm_getInstance_2 => PathFindingNodeCostInfoFactoryInterface_jm_getInstance_2
    procedure :: jm_getTotalCost_2 => PathFindingNodeCostInfoFactoryInterface_jm_getTotalCost_2
  end type


contains

  function PathFindingNodeCostInfoFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoFactoryInterface)
      jresult => object
    end select
  end function

  function PathFindingNodeCostInfoFactoryInterface_jnew_0() result(this)
    class(PathFindingNodeCostInfoFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoFactoryInterface'
  end function

  recursive function PathFindingNodeCostInfoFactoryInterface_jm_getInstance_4(this, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd) result(jresult)
    class(PathFindingNodeCostInfoFactoryInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
    class(PathFindingNodeCostInfo), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingNodeCostInfoFactoryInterface.getInstance'
  end function

  recursive function PathFindingNodeCostInfoFactoryInterface_jm_getInstance_2(this, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactoryInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingNodeCostInfo), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingNodeCostInfoFactoryInterface.getInstance'
  end function

  recursive function PathFindingNodeCostInfoFactoryInterface_jm_getTotalCost_2(this, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactoryInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8) :: jresult
    error stop 'AbstractMethodError: PathFindingNodeCostInfoFactoryInterface.getTotalCost'
  end function
end module PathFindingNodeCostInfoFactoryInterface_m

