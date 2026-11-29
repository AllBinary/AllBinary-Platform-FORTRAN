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
module PathFinderGraphVisitorFactoryBase_m
  use JR_m
  use BasicGeographicMap_m
  use PathFinderGraphVisitorBase_m
  implicit none

  type, extends(JObject) :: PathFinderGraphVisitorFactoryBase
  contains
    procedure :: jm_getInstance_1 => PathFinderGraphVisitorFactoryBase_jm_getInstance_1
  end type


contains

  function PathFinderGraphVisitorFactoryBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathFinderGraphVisitorFactoryBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathFinderGraphVisitorFactoryBase)
      jresult => object
    end select
  end function

  function PathFinderGraphVisitorFactoryBase_jnew_0() result(this)
    class(PathFinderGraphVisitorFactoryBase), pointer :: this
    allocate(this)
    this%jclass = 'PathFinderGraphVisitorFactoryBase'
  end function

  recursive function PathFinderGraphVisitorFactoryBase_jm_getInstance_1(this, j_geographicMapInterface) result(jresult)
    class(PathFinderGraphVisitorFactoryBase), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFinderGraphVisitorBase), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module PathFinderGraphVisitorFactoryBase_m

