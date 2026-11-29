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
! package org.allbinary.game.media.graphics.geography.map.racetrack
module PathFinderGraphHackVisitor_m
  use JR_m
  use BasicArrayList_m
  use BasicGeographicMap_m
  use BasePathFinderGraphVisitor_m
  implicit none

  type, extends(BasePathFinderGraphVisitor) :: PathFinderGraphHackVisitor
  contains
    procedure :: jm_visit_3 => PathFinderGraphHackVisitor_jm_visit_3
    procedure :: jm_fixStart_2 => PathFinderGraphHackVisitor_jm_fixStart_2
    procedure :: jm_fixEnd_2 => PathFinderGraphHackVisitor_jm_fixEnd_2
    procedure :: jm_fixOverPassEdges_1 => PathFinderGraphHackVisitor_jm_fixOverPassEdges_1
    procedure :: jm_fixPath_3 => PathFinderGraphHackVisitor_jm_fixPath_3
    procedure :: jm_removeOverPassEdges_1 => PathFinderGraphHackVisitor_jm_removeOverPassEdges_1
    procedure :: jm_isValid_1 => PathFinderGraphHackVisitor_jm_isValid_1
  end type


contains

  function PathFinderGraphHackVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFinderGraphHackVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFinderGraphHackVisitor)
      jresult => object
    end select
  end function

  recursive function PathFinderGraphHackVisitor_jnew_4(j_geographicMapInterface, j_edgeMinimum, j_minPathWeight, j_maxPathWeight) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_edgeMinimum
    integer(4), value :: j_minPathWeight
    integer(4), value :: j_maxPathWeight
    class(PathFinderGraphHackVisitor), pointer :: this
    allocate(this)
    this%jclass = 'PathFinderGraphHackVisitor'
        continue ! super()
  end function

  recursive subroutine PathFinderGraphHackVisitor_jm_visit_3(this, j_graph, j_startPathFindingNodeList, j_endPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(JObject), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_fixStart_2(j_graph, j_startPathFindingNodeList)
        call this%jm_fixEnd_2(j_graph, j_endPathFindingNodeList)
        call this%jm_fixOverPassEdges_1(j_graph)
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixStart_2(this, j_graph, j_startPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(JObject), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    continue
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixEnd_2(this, j_graph, j_endPathFindingNodeList)
    class(PathFinderGraphHackVisitor), target :: this
    class(JObject), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    continue
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixOverPassEdges_1(this, j_graph)
    class(PathFinderGraphHackVisitor), target :: this
    class(JObject), target, optional :: j_graph
    continue
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_fixPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_pathList)
    class(PathFinderGraphHackVisitor), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(BasicArrayList), target, optional :: j_pathList
    continue
  end subroutine

  recursive subroutine PathFinderGraphHackVisitor_jm_removeOverPassEdges_1(this, j_pathList)
    class(PathFinderGraphHackVisitor), target :: this
    class(BasicArrayList), target, optional :: j_pathList
    continue
  end subroutine

  recursive function PathFinderGraphHackVisitor_jm_isValid_1(this, j_graphPath) result(jresult)
    class(PathFinderGraphHackVisitor), target :: this
    class(JObject), target, optional :: j_graphPath
    logical :: jresult
        jresult = .false.
        return
  end function
end module PathFinderGraphHackVisitor_m

