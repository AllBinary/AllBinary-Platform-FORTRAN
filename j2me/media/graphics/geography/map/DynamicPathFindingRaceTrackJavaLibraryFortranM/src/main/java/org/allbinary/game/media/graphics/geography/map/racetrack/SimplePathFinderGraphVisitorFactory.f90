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
module SimplePathFinderGraphVisitorFactory_m
  use JR_m
  use BasicGeographicMap_m
  use PathFinderGraphVisitorFactoryBase_m
  use PathFinderGraphVisitorBase_m
  use BasePathFinderGraphVisitor_m
  implicit none

  type, extends(PathFinderGraphVisitorFactoryBase) :: SimplePathFinderGraphVisitorFactory
    integer(4) :: f_edgeMinimum = 0
    integer(4) :: f_minPathWeight = 0
    integer(4) :: f_maxPathWeight = 0
  contains
    procedure :: jm_getInstance_1 => SimplePathFinderGraphVisitorFactory_jm_getInstance_1
  end type


contains

  function SimplePathFinderGraphVisitorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimplePathFinderGraphVisitorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimplePathFinderGraphVisitorFactory)
      jresult => object
    end select
  end function

  recursive function SimplePathFinderGraphVisitorFactory_jnew_3(j_edgeMinimum, j_minPathWeight, j_maxPathWeight) result(this)
    integer(4), value :: j_edgeMinimum
    integer(4), value :: j_minPathWeight
    integer(4), value :: j_maxPathWeight
    class(SimplePathFinderGraphVisitorFactory), pointer :: this
    allocate(this)
    this%jclass = 'SimplePathFinderGraphVisitorFactory'
    
    
    
        this%f_edgeMinimum = j_edgeMinimum
        this%f_minPathWeight = j_minPathWeight
        this%f_maxPathWeight = j_maxPathWeight
  end function

  recursive function SimplePathFinderGraphVisitorFactory_jm_getInstance_1(this, j_geographicMapInterface) result(jresult)
    class(SimplePathFinderGraphVisitorFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFinderGraphVisitorBase), pointer :: jresult
        jresult => BasePathFinderGraphVisitor_jnew_4(j_geographicMapInterface, this%f_edgeMinimum, this%f_minPathWeight, this%f_maxPathWeight)
        return
  end function
end module SimplePathFinderGraphVisitorFactory_m

function SimplePathFinderGraphVisitorFactory_jnew_3_jext(p1, p2, p3) result(this)
  use SimplePathFinderGraphVisitorFactory_m, only: JObject, SimplePathFinderGraphVisitorFactory_jnew_3
  implicit none
      integer(4), value :: p1
      integer(4), value :: p2
      integer(4), value :: p3
  class(JObject), pointer :: this
  this => SimplePathFinderGraphVisitorFactory_jnew_3(p1, p2, p3)
end function

