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
module PathFindingInfoInterface_m
  use JR_m
  use BasicArrayList_m
  use GeographicPathFinderBase_m
  implicit none

  type, extends(JObject) :: PathFindingInfoInterface
  contains
    procedure :: jm_getStartPathFindingNodeList_0 => PathFindingInfoInterface_jm_getStartPathFindingNodeList_0
    procedure :: jm_getEndPathFindingNodeList_0 => PathFindingInfoInterface_jm_getEndPathFindingNodeList_0
    procedure :: jm_getPathFinder_0 => PathFindingInfoInterface_jm_getPathFinder_0
  end type


contains

  function PathFindingInfoInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFindingInfoInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFindingInfoInterface)
      jresult => object
    end select
  end function

  function PathFindingInfoInterface_jnew_0() result(this)
    class(PathFindingInfoInterface), pointer :: this
    allocate(this)
    this%jclass = 'PathFindingInfoInterface'
  end function

  recursive function PathFindingInfoInterface_jm_getStartPathFindingNodeList_0(this) result(jresult)
    class(PathFindingInfoInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingInfoInterface.getStartPathFindingNodeList'
  end function

  recursive function PathFindingInfoInterface_jm_getEndPathFindingNodeList_0(this) result(jresult)
    class(PathFindingInfoInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingInfoInterface.getEndPathFindingNodeList'
  end function

  recursive function PathFindingInfoInterface_jm_getPathFinder_0(this) result(jresult)
    class(PathFindingInfoInterface), target :: this
    class(GeographicPathFinderBase), pointer :: jresult
    error stop 'AbstractMethodError: PathFindingInfoInterface.getPathFinder'
  end function
end module PathFindingInfoInterface_m

