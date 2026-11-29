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
module PathFindingInfo_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListUtil_m
  use PathFindingInfoInterface_m
  use PathFindingNodeCostInfoFactoryBase_m
  use GeographicPathFinderBase_m
  use PathFindingNode_m
  implicit none

  type, extends(PathFindingInfoInterface) :: PathFindingInfo
    class(GeographicPathFinderBase), pointer :: f_pathFinder => null()
    class(BasicArrayList), pointer :: f_startPathFindingNodeList => null()
    class(BasicArrayList), pointer :: f_endPathFindingNodeList => null()
    class(PathFindingNodeCostInfoFactoryBase), pointer :: f_pathFindingNodeCostInfoFactoryInterface => null()
  contains
    procedure :: jm_getStartPathFindingNodeList_0 => PathFindingInfo_jm_getStartPathFindingNodeList_0
    procedure :: jm_getEndPathFindingNodeList_0 => PathFindingInfo_jm_getEndPathFindingNodeList_0
    procedure :: jm_getPathFinder_0 => PathFindingInfo_jm_getPathFinder_0
    procedure :: jm_addStartPathFindingNode_1 => PathFindingInfo_jm_addStartPathFindingNode_1
    procedure :: jm_addEndPathFindingNode_1 => PathFindingInfo_jm_addEndPathFindingNode_1
    procedure :: jm_setPathFinder_1 => PathFindingInfo_jm_setPathFinder_1
    procedure :: jm_getPathFindingNodeCostInfoFactoryInterface_0 => PathFindingInfo_jm_getPathFindingNodeCostInfoFactoryInterface_0
  end type

  class(PathFindingInfo), pointer, save :: PathFindingInfo_jcell_NULL_PATH_FINDING_INFO => null()
  logical, save :: PathFindingInfo_jset_NULL_PATH_FINDING_INFO = .false.

contains

  function PathFindingInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingInfo)
      jresult => object
    end select
  end function

  function PathFindingInfo_jstatic_NULL_PATH_FINDING_INFO() result(jresult)
    class(PathFindingInfo), pointer :: jresult
    class(BasicArrayListUtil), pointer :: jtemp1
    class(BasicArrayListUtil), pointer :: jtemp2
    if (.not. PathFindingInfo_jset_NULL_PATH_FINDING_INFO) then
      PathFindingInfo_jset_NULL_PATH_FINDING_INFO = .true.
      jtemp1 => BasicArrayListUtil_jm_getInstance_0()
    jtemp2 => BasicArrayListUtil_jm_getInstance_0()
    PathFindingInfo_jcell_NULL_PATH_FINDING_INFO => PathFindingInfo_jnew_3(PathFindingNodeCostInfoFactoryBase_jstatic_NULL_PATH_F_d45b21de(), jtemp1%jm_getImmutableInstance_0(), jtemp2%jm_getImmutableInstance_0())
    end if
    jresult => PathFindingInfo_jcell_NULL_PATH_FINDING_INFO
  end function

  subroutine PathFindingInfo_jsetstatic_NULL_PATH_FINDING_INFO(jvalue)
    class(PathFindingInfo), target, optional :: jvalue
    PathFindingInfo_jset_NULL_PATH_FINDING_INFO = .true.
    if (present(jvalue)) then
      PathFindingInfo_jcell_NULL_PATH_FINDING_INFO => jvalue
    else
      PathFindingInfo_jcell_NULL_PATH_FINDING_INFO => null()
    end if
  end subroutine

  recursive function PathFindingInfo_jnew_3(j_pathFindingNodeCostInfoFactoryInterface, j_startPathFindingNodeList, j_endPathFindingNodeList) result(this)
    class(PathFindingNodeCostInfoFactoryBase), target, optional :: j_pathFindingNodeCostInfoFactoryInterface
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(PathFindingInfo), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingInfo'
    this%f_pathFinder => GeographicPathFinderBase_jstatic_NULL_GEOGRAPHIC_PATH__618fd273()
    
    
    
        this%f_pathFindingNodeCostInfoFactoryInterface => j_pathFindingNodeCostInfoFactoryInterface
        this%f_startPathFindingNodeList => j_startPathFindingNodeList
        this%f_endPathFindingNodeList => j_endPathFindingNodeList
  end function

  recursive function PathFindingInfo_jm_getStartPathFindingNodeList_0(this) result(jresult)
    class(PathFindingInfo), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_startPathFindingNodeList
        return
  end function

  recursive function PathFindingInfo_jm_getEndPathFindingNodeList_0(this) result(jresult)
    class(PathFindingInfo), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_endPathFindingNodeList
        return
  end function

  recursive function PathFindingInfo_jm_getPathFinder_0(this) result(jresult)
    class(PathFindingInfo), target :: this
    class(GeographicPathFinderBase), pointer :: jresult
        jresult => this%f_pathFinder
        return
  end function

  recursive subroutine PathFindingInfo_jm_addStartPathFindingNode_1(this, j_startPathFindingNode)
    class(PathFindingInfo), target :: this
    class(PathFindingNode), target, optional :: j_startPathFindingNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_startPathFindingNodeList%jm_add_1(j_startPathFindingNode)
  end subroutine

  recursive subroutine PathFindingInfo_jm_addEndPathFindingNode_1(this, j_endPathFindingNode)
    class(PathFindingInfo), target :: this
    class(PathFindingNode), target, optional :: j_endPathFindingNode
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_endPathFindingNodeList%jm_add_1(j_endPathFindingNode)
  end subroutine

  recursive subroutine PathFindingInfo_jm_setPathFinder_1(this, j_pathFinder)
    class(PathFindingInfo), target :: this
    class(GeographicPathFinderBase), target, optional :: j_pathFinder
        this%f_pathFinder => j_pathFinder
  end subroutine

  recursive function PathFindingInfo_jm_getPathFindingNodeCostInfoFactoryInterface_0(this) result(jresult)
    class(PathFindingInfo), target :: this
    class(PathFindingNodeCostInfoFactoryBase), pointer :: jresult
        jresult => this%f_pathFindingNodeCostInfoFactoryInterface
        return
  end function
end module PathFindingInfo_m

