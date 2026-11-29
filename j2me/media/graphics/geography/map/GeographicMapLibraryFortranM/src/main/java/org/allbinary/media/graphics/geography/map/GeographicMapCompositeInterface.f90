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
module GeographicMapCompositeInterface_m
  use JR_m
  use GeographicMapCellType_m
  use BasicGeographicMap_m
  implicit none

  type, extends(JObject) :: GeographicMapCompositeInterface
  contains
    procedure :: jm_geographicMapCellTypeArray_0 => GeographicMapCompositeInterface_jm_geographicMapCellTypeArray_0
    procedure :: jm_getGeographicMapInterface_0 => GeographicMapCompositeInterface_jm_getGeographicMapInterface_0
    procedure :: jm_setGeographicMapInterface_1 => GeographicMapCompositeInterface_jm_setGeographicMapInterface_1
  end type


contains

  function GeographicMapCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCompositeInterface)
      jresult => object
    end select
  end function

  function GeographicMapCompositeInterface_jnew_0() result(this)
    class(GeographicMapCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCompositeInterface'
  end function

  recursive function GeographicMapCompositeInterface_jm_geographicMapCellTypeArray_0(this) result(jresult)
    class(GeographicMapCompositeInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: GeographicMapCompositeInterface.geographicMapCellTypeArray'
  end function

  recursive function GeographicMapCompositeInterface_jm_getGeographicMapInterface_0(this) result(jresult)
    class(GeographicMapCompositeInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    error stop 'AbstractMethodError: GeographicMapCompositeInterface.getGeographicMapInterface'
  end function

  recursive subroutine GeographicMapCompositeInterface_jm_setGeographicMapInterface_1(this, j_geographicMapInterface)
    class(GeographicMapCompositeInterface), target :: this
    type(JRef) :: j_geographicMapInterface(:)
    error stop 'AbstractMethodError: GeographicMapCompositeInterface.setGeographicMapInterface'
  end subroutine
end module GeographicMapCompositeInterface_m

