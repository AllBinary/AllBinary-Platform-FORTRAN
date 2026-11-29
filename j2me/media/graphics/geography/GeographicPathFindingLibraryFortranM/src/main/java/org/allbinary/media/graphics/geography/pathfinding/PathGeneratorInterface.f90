! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module PathGeneratorInterface_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellHistory_m
  use BasicArrayList_m
  use PathFindingInfo_m
  implicit none

  type, extends(JObject) :: PathGeneratorInterface
  contains
    procedure :: jm_createList_4 => PathGeneratorInterface_jm_createList_4
  end type


contains

  function PathGeneratorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathGeneratorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathGeneratorInterface)
      jresult => object
    end select
  end function

  function PathGeneratorInterface_jnew_0() result(this)
    class(PathGeneratorInterface), pointer :: this
    allocate(this)
    this%jclass = 'PathGeneratorInterface'
  end function

  recursive function PathGeneratorInterface_jm_createList_4(this, j_geographicMapInterface, j_geographicMapCellHistory, j_pathFindingInfo, j_totalPaths) result(jresult)
    class(PathGeneratorInterface), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: PathGeneratorInterface.createList'
  end function
end module PathGeneratorInterface_m

