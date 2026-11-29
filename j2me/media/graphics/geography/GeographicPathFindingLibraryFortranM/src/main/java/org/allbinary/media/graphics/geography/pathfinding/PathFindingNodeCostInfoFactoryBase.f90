! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module PathFindingNodeCostInfoFactoryBase_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use PathFindingNodeCostInfoFactoryBaseInterface_m
  implicit none

  type, extends(PathFindingNodeCostInfoFactoryBaseInterface) :: PathFindingNodeCostInfoFactoryBase
  contains
    procedure :: jm_create_5 => PathFindingNodeCostInfoFactoryBase_jm_create_5
    procedure :: jm_getTotalCost_3 => PathFindingNodeCostInfoFactoryBase_jm_getTotalCost_3
  end type

  class(PathFindingNodeCostInfoFactoryBase), pointer, save :: PathFindingNodeCostInfoFactoryBase_jcell_NULL_PATH_FIN_ff2c5f12 => null()
  logical, save :: PathFindingNodeCostInfoFactoryBase_jset_NULL_PATH_FIND_b0f45068 = .false.

contains

  function PathFindingNodeCostInfoFactoryBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoFactoryBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoFactoryBase)
      jresult => object
    end select
  end function

  function PathFindingNodeCostInfoFactoryBase_jstatic_NULL_PATH_F_d45b21de() result(jresult)
    class(PathFindingNodeCostInfoFactoryBase), pointer :: jresult
    if (.not. PathFindingNodeCostInfoFactoryBase_jset_NULL_PATH_FIND_b0f45068) then
      PathFindingNodeCostInfoFactoryBase_jset_NULL_PATH_FIND_b0f45068 = .true.
      PathFindingNodeCostInfoFactoryBase_jcell_NULL_PATH_FIN_ff2c5f12 => PathFindingNodeCostInfoFactoryBase_jnew_0()
    end if
    jresult => PathFindingNodeCostInfoFactoryBase_jcell_NULL_PATH_FIN_ff2c5f12
  end function

  subroutine PathFindingNodeCostInfoFactoryBase_jsetstatic_NULL_PAT_526a0c96(jvalue)
    class(PathFindingNodeCostInfoFactoryBase), target, optional :: jvalue
    PathFindingNodeCostInfoFactoryBase_jset_NULL_PATH_FIND_b0f45068 = .true.
    if (present(jvalue)) then
      PathFindingNodeCostInfoFactoryBase_jcell_NULL_PATH_FIN_ff2c5f12 => jvalue
    else
      PathFindingNodeCostInfoFactoryBase_jcell_NULL_PATH_FIN_ff2c5f12 => null()
    end if
  end subroutine

  function PathFindingNodeCostInfoFactoryBase_jnew_0() result(this)
    class(PathFindingNodeCostInfoFactoryBase), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoFactoryBase'
  end function

  recursive subroutine PathFindingNodeCostInfoFactoryBase_jm_create_5(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition, j_costFromStart, j_costToEnd)
    class(PathFindingNodeCostInfoFactoryBase), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8), value :: j_costFromStart
    integer(8), value :: j_costToEnd
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function PathFindingNodeCostInfoFactoryBase_jm_getTotalCost_3(this, j_geographicMapInterface, j_comingFromGeographicMapCellPosition, j_geographicMapCellPosition) result(jresult)
    class(PathFindingNodeCostInfoFactoryBase), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellPosition), target, optional :: j_comingFromGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    integer(8) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module PathFindingNodeCostInfoFactoryBase_m

