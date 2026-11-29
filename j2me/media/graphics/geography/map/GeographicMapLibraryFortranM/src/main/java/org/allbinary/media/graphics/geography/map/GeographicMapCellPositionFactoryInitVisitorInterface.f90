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
module GeographicMapCellPositionFactoryInitVisitorInterface_m
  use JR_m
  use AllBinaryTiledLayer_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionFactoryInitVisitorInterface
  contains
    procedure :: jm_visit_2 => GeographicMapCellPositionFactoryInitVisitorInterface_jm_visit_2
  end type


contains

  function GeographicMapCellPositionFactoryInitVisitorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionFactoryInitVisitorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionFactoryInitVisitorInterface)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionFactoryInitVisitorInterface_jnew_0() result(this)
    class(GeographicMapCellPositionFactoryInitVisitorInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionFactoryInitVisitorInterface'
  end function

  recursive subroutine GeographicMapCellPositionFactoryInitVisitorInterface_jm_visit_2(this, j_tiledLayer, j_cellPosition)
    class(GeographicMapCellPositionFactoryInitVisitorInterface), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    error stop 'AbstractMethodError: GeographicMapCellPositionFactoryInitVisitorInterface.visit'
  end subroutine
end module GeographicMapCellPositionFactoryInitVisitorInterface_m

