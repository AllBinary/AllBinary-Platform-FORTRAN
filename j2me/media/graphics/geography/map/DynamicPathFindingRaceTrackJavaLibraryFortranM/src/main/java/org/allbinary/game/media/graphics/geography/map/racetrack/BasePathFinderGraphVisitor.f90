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
module BasePathFinderGraphVisitor_m
  use JR_m
  use GraphPath_m
  use SimpleWeightedGraph_m
  use StringMaker_m
  use BasicGeographicMap_m
  use PathFinderGraphVisitorBase_m
  use PathFindingNode_m
  use BasicArrayList_m
  implicit none

  type, extends(PathFinderGraphVisitorBase) :: BasePathFinderGraphVisitor
    class(BasicGeographicMap), pointer :: f_geographicMapInterface => null()
    integer(4) :: f_edgeMinimum = 0
    integer(4) :: f_minPathWeight = 0
    integer(4) :: f_maxPathWeight = 0
  contains
    procedure :: jm_visit_3 => BasePathFinderGraphVisitor_jm_visit_3
    procedure :: jm_fixPath_3 => BasePathFinderGraphVisitor_jm_fixPath_3
    procedure :: jm_isValid_1 => BasePathFinderGraphVisitor_jm_isValid_1
    procedure :: jm_getInvalidReason_1 => BasePathFinderGraphVisitor_jm_getInvalidReason_1
  end type


contains

  function BasePathFinderGraphVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasePathFinderGraphVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasePathFinderGraphVisitor)
      jresult => object
    end select
  end function

  recursive function BasePathFinderGraphVisitor_jnew_4(j_geographicMapInterface, j_edgeMinimum, j_minPathWeight, j_maxPathWeight) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_edgeMinimum
    integer(4), value :: j_minPathWeight
    integer(4), value :: j_maxPathWeight
    class(BasePathFinderGraphVisitor), pointer :: this
    allocate(this)
    this%jclass = 'BasePathFinderGraphVisitor'
    
    
    
    
        this%f_geographicMapInterface => j_geographicMapInterface
        this%f_edgeMinimum = j_edgeMinimum
        this%f_minPathWeight = j_minPathWeight
        this%f_maxPathWeight = j_maxPathWeight
  end function

  recursive subroutine BasePathFinderGraphVisitor_jm_visit_3(this, j_graph, j_startPathFindingNodeList, j_endPathFindingNodeList)
    class(BasePathFinderGraphVisitor), target :: this
    class(SimpleWeightedGraph), target, optional :: j_graph
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    continue
  end subroutine

  recursive subroutine BasePathFinderGraphVisitor_jm_fixPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_pathList)
    class(BasePathFinderGraphVisitor), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    class(BasicArrayList), target, optional :: j_pathList
    class(PathFindingNode), pointer :: j_startPathFindingNode
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (j_startPathFindingNodeList%jm_size_0() - 1)
        do while ((j_index >= 0))
            j_startPathFindingNode => PathFindingNode_jcast(j_startPathFindingNodeList%jm_get_1(j_index))
            jdiscardBoolean = j_pathList%jm_remove_1(j_startPathFindingNode%f_geographicMapCellPosition)
            call j_pathList%jm_addAt_2(0, j_startPathFindingNode%f_geographicMapCellPosition)
            j_index = j_index - 1
        end do
  end subroutine

  recursive function BasePathFinderGraphVisitor_jm_isValid_1(this, j_graphPath) result(jresult)
    class(BasePathFinderGraphVisitor), target :: this
    class(GraphPath), target, optional :: j_graphPath
    logical :: jresult
    class(BasicArrayList), pointer :: jtemp1
    logical :: jsc_N69451
    logical :: jsc_N69455
        jtemp1 => j_graphPath%jm_getEdgeList_0()
        jsc_N69455 = (jtemp1%jm_size_0() > this%f_edgeMinimum)
        if (jsc_N69455) then
            jsc_N69455 = (j_graphPath%jm_getWeight_0() < int(this%f_maxPathWeight, 8))
        end if
        jsc_N69451 = jsc_N69455
        if (jsc_N69451) then
            jsc_N69451 = (j_graphPath%jm_getWeight_0() > int(this%f_minPathWeight, 8))
        end if
        if (jsc_N69451) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function BasePathFinderGraphVisitor_jm_getInvalidReason_1(this, j_graphPath) result(jresult)
    class(BasePathFinderGraphVisitor), target :: this
    class(GraphPath), target, optional :: j_graphPath
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicArrayList), pointer :: jtemp2
    class(BasicArrayList), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp2 => j_graphPath%jm_getEdgeList_0()
        if ((jtemp2%jm_size_0() < this%f_edgeMinimum)) then
            jtemp3 => j_graphPath%jm_getEdgeList_0()
            jdiscardRef => j_stringBuffer%jm_append_1(('Ignoring Small: ' // JR_intString(jtemp3%jm_size_0())))
        end if
        if ((j_graphPath%jm_getWeight_0() <= int(this%f_minPathWeight, 8))) then
            jdiscardRef => j_stringBuffer%jm_append_1((' Low Weighted Path: ' // JR_longString(j_graphPath%jm_getWeight_0())))
        end if
        if ((j_graphPath%jm_getWeight_0() >= int(this%f_maxPathWeight, 8))) then
            jdiscardRef => j_stringBuffer%jm_append_1((' To High Weighted Path: ' // JR_longString(j_graphPath%jm_getWeight_0())))
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module BasePathFinderGraphVisitor_m

