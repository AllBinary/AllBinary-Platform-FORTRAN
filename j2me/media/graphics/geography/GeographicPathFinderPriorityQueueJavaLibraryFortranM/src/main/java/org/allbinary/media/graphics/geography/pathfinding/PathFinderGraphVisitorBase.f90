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
module PathFinderGraphVisitorBase_m
  use JR_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: PathFinderGraphVisitorBase
  contains
    procedure :: jm_visit_3 => PathFinderGraphVisitorBase_jm_visit_3
    procedure :: jm_fixPath_3 => PathFinderGraphVisitorBase_jm_fixPath_3
    procedure :: jm_isValid_1 => PathFinderGraphVisitorBase_jm_isValid_1
    procedure :: jm_getInvalidReason_1 => PathFinderGraphVisitorBase_jm_getInvalidReason_1
  end type


contains

  function PathFinderGraphVisitorBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFinderGraphVisitorBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFinderGraphVisitorBase)
      jresult => object
    end select
  end function

  function PathFinderGraphVisitorBase_jnew_0() result(this)
    class(PathFinderGraphVisitorBase), pointer :: this
    allocate(this)
    this%jclass = 'PathFinderGraphVisitorBase'
  end function

  recursive subroutine PathFinderGraphVisitorBase_jm_visit_3(this, j_graph, j_startPathFindingNodeList, j_endPathFindingNodeList)
    class(PathFinderGraphVisitorBase), target :: this
    class(JObject), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine PathFinderGraphVisitorBase_jm_fixPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_pathList)
    class(PathFinderGraphVisitorBase), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(BasicArrayList), target, optional :: j_pathList
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function PathFinderGraphVisitorBase_jm_isValid_1(this, j_graphPath) result(jresult)
    class(PathFinderGraphVisitorBase), target :: this
    class(JObject), target, optional :: j_graphPath
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function PathFinderGraphVisitorBase_jm_getInvalidReason_1(this, j_graphPath) result(jresult)
    class(PathFinderGraphVisitorBase), target :: this
    class(JObject), target, optional :: j_graphPath
    character(len=:), allocatable :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module PathFinderGraphVisitorBase_m

