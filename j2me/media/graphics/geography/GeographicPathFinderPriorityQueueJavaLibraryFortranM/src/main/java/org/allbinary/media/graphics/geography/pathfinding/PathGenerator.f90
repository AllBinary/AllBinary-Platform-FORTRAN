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
module PathGenerator_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellHistory_m
  use BasicArrayList_m
  use PathGeneratorInterface_m
  use PathFindingInfo_m
  use GeographicPathFinderBase_m
  use MultipassState_m
  implicit none

  type, extends(PathGeneratorInterface) :: PathGenerator
  contains
    procedure :: jm_init_2 => PathGenerator_jm_init_2
    procedure :: jm_getInstanceNoCache_3 => PathGenerator_jm_getInstanceNoCache_3
    procedure :: jm_createList_4 => PathGenerator_jm_createList_4
    procedure :: jm_create_3 => PathGenerator_jm_create_3
    procedure :: jm_createN_4 => PathGenerator_jm_createN_4
    procedure :: jm_isValid_2 => PathGenerator_jm_isValid_2
  end type

  class(PathGenerator), pointer, save :: PathGenerator_jcell_SINGLETON => null()
  logical, save :: PathGenerator_jset_SINGLETON = .false.

contains

  function PathGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathGenerator)
      jresult => object
    end select
  end function

  function PathGenerator_jstatic_SINGLETON() result(jresult)
    class(PathGenerator), pointer :: jresult
    if (.not. PathGenerator_jset_SINGLETON) then
      PathGenerator_jset_SINGLETON = .true.
      PathGenerator_jcell_SINGLETON => PathGenerator_jnew_0()
    end if
    jresult => PathGenerator_jcell_SINGLETON
  end function

  subroutine PathGenerator_jsetstatic_SINGLETON(jvalue)
    class(PathGenerator), target, optional :: jvalue
    PathGenerator_jset_SINGLETON = .true.
    if (present(jvalue)) then
      PathGenerator_jcell_SINGLETON => jvalue
    else
      PathGenerator_jcell_SINGLETON => null()
    end if
  end subroutine

  recursive function PathGenerator_jnew_0() result(this)
    class(PathGenerator), pointer :: this
    allocate(this)
    this%jclass = 'PathGenerator'
        continue
  end function

  recursive function PathGenerator_jm_getInstance_0() result(jresult)
    class(PathGenerator), pointer :: jresult
        jresult => PathGenerator_jstatic_SINGLETON()
        return
  end function

  recursive subroutine PathGenerator_jm_init_2(this, j_geographicMapInterface, j_totalPaths)
    class(PathGenerator), target :: this
    class(JObject), target, optional :: j_geographicMapInterface
    integer(4), value :: j_totalPaths
    continue
  end subroutine

  recursive function PathGenerator_jm_getInstanceNoCache_3(this, j_geographicMapInterface, j_pathFindingInfo, j_totalPaths) result(jresult)
    class(PathGenerator), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_geographicMapCellPositionBasicArrayList
        j_geographicMapCellPositionBasicArrayList => this%jm_create_3(j_geographicMapInterface, j_pathFindingInfo, j_totalPaths)
        jresult => j_geographicMapCellPositionBasicArrayList
        return
  end function

  recursive function PathGenerator_jm_createList_4(this, j_geographicMapInterface, j_geographicMapCellHistory, j_pathFindingInfo, j_totalPaths) result(jresult)
    class(PathGenerator), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function PathGenerator_jm_create_3(this, j_geographicMapInterface, j_pathFindingInfo, j_totalPaths) result(jresult)
    class(PathGenerator), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_startPathFindingNodeList
    class(BasicArrayList), pointer :: j_endPathFindingNodeList
    class(GeographicPathFinderBase), pointer :: j_geographicPathFinderInterface
    class(BasicArrayList), pointer :: j_geographicMapCellPositionBasicArrayList
        j_startPathFindingNodeList => j_pathFindingInfo%jm_getStartPathFindingNodeList_0()
        j_endPathFindingNodeList => j_pathFindingInfo%jm_getEndPathFindingNodeList_0()
        j_geographicPathFinderInterface => j_pathFindingInfo%jm_getPathFinder_0()
        j_geographicMapCellPositionBasicArrayList => j_geographicPathFinderInterface%jm_searchTotalPath_3(j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths)
        jresult => j_geographicMapCellPositionBasicArrayList
        return
  end function

  recursive function PathGenerator_jm_createN_4(this, j_geographicMapInterface, j_pathFindingInfo, j_totalPaths, j_multipassState) result(jresult)
    class(PathGenerator), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_startPathFindingNodeList
    class(BasicArrayList), pointer :: j_endPathFindingNodeList
    class(GeographicPathFinderBase), pointer :: j_geographicPathFinderInterface
    class(BasicArrayList), pointer :: j_geographicMapCellPositionBasicArrayList
        j_startPathFindingNodeList => j_pathFindingInfo%jm_getStartPathFindingNodeList_0()
        j_endPathFindingNodeList => j_pathFindingInfo%jm_getEndPathFindingNodeList_0()
        j_geographicPathFinderInterface => j_pathFindingInfo%jm_getPathFinder_0()
        j_geographicMapCellPositionBasicArrayList => j_geographicPathFinderInterface%jm_searchTotalPathN_4(j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths, j_multipassState)
        jresult => j_geographicMapCellPositionBasicArrayList
        return
  end function

  recursive function PathGenerator_jm_isValid_2(this, j_pathList, j_geographicMapCellHistory) result(jresult)
    class(PathGenerator), target :: this
    class(BasicArrayList), target, optional :: j_pathList
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module PathGenerator_m

