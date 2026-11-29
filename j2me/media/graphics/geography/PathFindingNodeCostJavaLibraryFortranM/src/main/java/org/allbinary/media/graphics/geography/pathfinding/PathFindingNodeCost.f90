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
module PathFindingNodeCost_m
  use JR_m
  use StringMaker_m
  use CommonSeps_m
  use GeographicMapCellPosition_m
  use CommonLabels_m
  use PathFindingNode_m
  use PathFindingNodeCostInfo_m
  implicit none

  type, extends(PathFindingNode) :: PathFindingNodeCost
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(PathFindingNodeCostInfo), pointer :: f_pathFindingNodeCostInfoP => null()
  contains
    procedure :: jm_getPathFindingNodeCostInfo_0 => PathFindingNodeCost_jm_getPathFindingNodeCostInfo_0
    procedure :: jm_setPathFindingNodeCostInfo_1 => PathFindingNodeCost_jm_setPathFindingNodeCostInfo_1
    procedure :: jm_compareTo_1 => PathFindingNodeCost_jm_compareTo_1
    procedure :: jm_toString_0 => PathFindingNodeCost_jm_toString_0
    procedure :: jr_compareTo => PathFindingNodeCost_jr_compareTo
  end type

  type(JRef), allocatable, save :: PathFindingNodeCost_jcell_NULL_PATH_FINDING_NODE_COST__3a848f87(:,:)
  logical, save :: PathFindingNodeCost_jset_NULL_PATH_FINDING_NODE_COST_A_65fc2d4b = .false.

contains

  function PathFindingNodeCost_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingNodeCost), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingNodeCost)
      jresult => object
    end select
  end function

  function PathFindingNodeCost_jr_compareTo(this, other) result(jresult)
    class(PathFindingNodeCost), target :: this
    class(JObject), pointer, intent(in) :: other
    integer(4) :: jresult
    jresult = this%jm_compareTo_1(PathFindingNodeCost_jcast(other))
  end function

  function PathFindingNodeCost_jstatic_NULL_PATH_FINDING_NODE_COS_71ff2113() result(jresult)
    type(JRef), allocatable :: jresult(:,:)
    if (.not. PathFindingNodeCost_jset_NULL_PATH_FINDING_NODE_COST_A_65fc2d4b) then
      PathFindingNodeCost_jset_NULL_PATH_FINDING_NODE_COST_A_65fc2d4b = .true.
      PathFindingNodeCost_jcell_NULL_PATH_FINDING_NODE_COST__3a848f87 = JR_newRefArray2(0, 0)
    end if
    jresult = PathFindingNodeCost_jcell_NULL_PATH_FINDING_NODE_COST__3a848f87
  end function

  subroutine PathFindingNodeCost_jsetstatic_NULL_PATH_FINDING_NODE__6077fab9(jvalue)
    type(JRef) :: jvalue(:,:)
    PathFindingNodeCost_jset_NULL_PATH_FINDING_NODE_COST_A_65fc2d4b = .true.
    PathFindingNodeCost_jcell_NULL_PATH_FINDING_NODE_COST__3a848f87 = jvalue
  end subroutine

  recursive function PathFindingNodeCost_jnew_3(j_parent, j_geographicMapCellPosition, j_pathFindingNodeCostInfo) result(this)
    class(JObject), target, optional :: j_parent
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(PathFindingNodeCostInfo), target, optional :: j_pathFindingNodeCostInfo
    class(PathFindingNodeCost), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingNodeCost'
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    
        continue ! super()
        this%f_pathFindingNodeCostInfoP => j_pathFindingNodeCostInfo
        if ((.not. associated(this%f_geographicMapCellPosition))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        if ((.not. associated(this%jm_getPathFindingNodeCostInfo_0()))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function PathFindingNodeCost_jm_getPathFindingNodeCostInfo_0(this) result(jresult)
    class(PathFindingNodeCost), target :: this
    class(PathFindingNodeCostInfo), pointer :: jresult
        jresult => this%f_pathFindingNodeCostInfoP
        return
  end function

  recursive subroutine PathFindingNodeCost_jm_setPathFindingNodeCostInfo_1(this, j_pathFindingNodeCostInfo)
    class(PathFindingNodeCost), target :: this
    class(PathFindingNodeCostInfo), target, optional :: j_pathFindingNodeCostInfo
        this%f_pathFindingNodeCostInfoP => j_pathFindingNodeCostInfo
  end subroutine

  recursive function PathFindingNodeCost_jm_compareTo_1(this, j_pathFindingNodeCost) result(jresult)
    class(PathFindingNodeCost), target :: this
    class(PathFindingNodeCost), target, optional :: j_pathFindingNodeCost
    integer(4) :: jresult
        jresult = this%f_pathFindingNodeCostInfoP%jm_compareTo_1(j_pathFindingNodeCost%f_pathFindingNodeCostInfoP)
        return
  end function

  recursive function PathFindingNodeCost_jm_toString_0(this) result(jresult)
    class(PathFindingNodeCost), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingNode), pointer :: j_pathFindingNode
    character(len=:), allocatable :: jtemp1
    class(CommonLabels), pointer :: jtemp2
    class(PathFindingNodeCostInfo), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp1 = JR_className(this)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
        jtemp2 => CommonLabels_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp2%f_COLON_SEP)
        jtemp3 => this%jm_getPathFindingNodeCostInfo_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%jm_toString_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Path: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_geographicMapCellPosition%jm_toString_0())
        j_pathFindingNode => PathFindingNode_jcast(this%f_parent)
        do while (associated(j_pathFindingNode))
            jdiscardRef => j_stringBuffer%jm_append_1(JR_toString(j_pathFindingNode%f_geographicMapCellPosition))
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_commonSeps%f_SPACE)
            j_pathFindingNode => PathFindingNode_jcast(j_pathFindingNode%f_parent)
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PathFindingNodeCost_m

