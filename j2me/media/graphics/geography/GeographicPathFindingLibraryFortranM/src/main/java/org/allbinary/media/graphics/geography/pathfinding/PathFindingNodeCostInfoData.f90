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
module PathFindingNodeCostInfoData_m
  use JR_m
  use Integer_m
  implicit none

  type, extends(JObject) :: PathFindingNodeCostInfoData
    integer(4) :: f_MAX_TOTAL_COST = 0
    integer(4) :: f_MAX_NODE_COST = 0
  end type

  class(PathFindingNodeCostInfoData), pointer, save :: PathFindingNodeCostInfoData_jcell_instance => null()
  logical, save :: PathFindingNodeCostInfoData_jset_instance = .false.

contains

  function PathFindingNodeCostInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCostInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCostInfoData)
      jresult => object
    end select
  end function

  function PathFindingNodeCostInfoData_jstatic_instance() result(jresult)
    class(PathFindingNodeCostInfoData), pointer :: jresult
    if (.not. PathFindingNodeCostInfoData_jset_instance) then
      PathFindingNodeCostInfoData_jset_instance = .true.
      PathFindingNodeCostInfoData_jcell_instance => PathFindingNodeCostInfoData_jnew_0()
    end if
    jresult => PathFindingNodeCostInfoData_jcell_instance
  end function

  subroutine PathFindingNodeCostInfoData_jsetstatic_instance(jvalue)
    class(PathFindingNodeCostInfoData), target, optional :: jvalue
    PathFindingNodeCostInfoData_jset_instance = .true.
    if (present(jvalue)) then
      PathFindingNodeCostInfoData_jcell_instance => jvalue
    else
      PathFindingNodeCostInfoData_jcell_instance => null()
    end if
  end subroutine

  recursive function PathFindingNodeCostInfoData_jnew_0() result(this)
    class(PathFindingNodeCostInfoData), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCostInfoData'
    this%f_MAX_TOTAL_COST = Integer_jstatic_MAX_VALUE()
    this%f_MAX_NODE_COST = (Integer_jstatic_MAX_VALUE() / 10000)
        continue
  end function

  recursive function PathFindingNodeCostInfoData_jm_getInstance_0() result(jresult)
    class(PathFindingNodeCostInfoData), pointer :: jresult
        jresult => PathFindingNodeCostInfoData_jstatic_instance()
        return
  end function
end module PathFindingNodeCostInfoData_m

