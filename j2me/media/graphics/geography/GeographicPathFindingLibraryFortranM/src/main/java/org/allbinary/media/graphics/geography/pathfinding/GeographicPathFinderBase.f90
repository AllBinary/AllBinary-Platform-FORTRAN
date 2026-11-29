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
module GeographicPathFinderBase_m
  use JR_m
  use CommonStrings_m
  use BasicArrayList_m
  use MultipassState_m
  implicit none

  type, extends(JObject) :: GeographicPathFinderBase
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_searchTotalPath_3 => GeographicPathFinderBase_jm_searchTotalPath_3
    procedure :: jm_searchTotalPathN_4 => GeographicPathFinderBase_jm_searchTotalPathN_4
  end type

  class(GeographicPathFinderBase), pointer, save :: GeographicPathFinderBase_jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE => null()
  logical, save :: GeographicPathFinderBase_jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE = .false.

contains

  function GeographicPathFinderBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicPathFinderBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicPathFinderBase)
      jresult => object
    end select
  end function

  function GeographicPathFinderBase_jstatic_NULL_GEOGRAPHIC_PATH__618fd273() result(jresult)
    class(GeographicPathFinderBase), pointer :: jresult
    if (.not. GeographicPathFinderBase_jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE) then
      GeographicPathFinderBase_jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE = .true.
      GeographicPathFinderBase_jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE => GeographicPathFinderBase_jnew_0()
    end if
    jresult => GeographicPathFinderBase_jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE
  end function

  subroutine GeographicPathFinderBase_jsetstatic_NULL_GEOGRAPHIC_PA_6b8fdf8d(jvalue)
    class(GeographicPathFinderBase), target, optional :: jvalue
    GeographicPathFinderBase_jset_NULL_GEOGRAPHIC_PATH_FINDER_BASE = .true.
    if (present(jvalue)) then
      GeographicPathFinderBase_jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE => jvalue
    else
      GeographicPathFinderBase_jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE => null()
    end if
  end subroutine

  function GeographicPathFinderBase_jnew_0() result(this)
    class(GeographicPathFinderBase), pointer :: this
    allocate(this)
    this%jclass = 'GeographicPathFinderBase'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive function GeographicPathFinderBase_jm_searchTotalPath_3(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths) result(jresult)
    class(GeographicPathFinderBase), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicPathFinderBase_jm_searchTotalPathN_4(this, j_startPathFindingNodeList, j_endPathFindingNodeList, j_totalPaths, j_multipassState) result(jresult)
    class(GeographicPathFinderBase), target :: this
    class(BasicArrayList), target, optional :: j_startPathFindingNodeList
    class(BasicArrayList), target, optional :: j_endPathFindingNodeList
    integer(4), value :: j_totalPaths
    class(MultipassState), target, optional :: j_multipassState
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module GeographicPathFinderBase_m

