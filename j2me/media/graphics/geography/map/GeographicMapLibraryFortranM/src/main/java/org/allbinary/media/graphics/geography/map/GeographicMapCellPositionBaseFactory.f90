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
! package org.allbinary.media.graphics.geography.map
module GeographicMapCellPositionBaseFactory_m
  use JR_m
  use BasicGeographicMapCellPositionFactory_m
  use BasicGeographicMap_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionBaseFactory
  contains
    procedure :: jm_getInstance_1 => GeographicMapCellPositionBaseFactory_jm_getInstance_1
  end type


contains

  function GeographicMapCellPositionBaseFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionBaseFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionBaseFactory)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionBaseFactory_jnew_0() result(this)
    class(GeographicMapCellPositionBaseFactory), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionBaseFactory'
  end function

  recursive function GeographicMapCellPositionBaseFactory_jm_getInstance_1(this, j_geographicMapInterface) result(jresult)
    class(GeographicMapCellPositionBaseFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
        jresult => BasicGeographicMapCellPositionFactory_jnew_1(j_geographicMapInterface)
        return
  end function
end module GeographicMapCellPositionBaseFactory_m

