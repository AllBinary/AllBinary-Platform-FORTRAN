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
! package org.allbinary.game.layer
module GeographicMapCellPositionAreaInterface_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionAreaInterface
  contains
    procedure :: jm_getNextSurroundingGeographicMapCellPosition_0 => GeographicMapCellPositionAreaInterface_jm_getNextSurro_3988680d
    procedure :: jm_getOccupyingGeographicMapCellPositionList_0 => GeographicMapCellPositionAreaInterface_jm_getOccupying_94576a09
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => GeographicMapCellPositionAreaInterface_jm_getSurroundi_98dd3678
    procedure :: jm_update_1 => GeographicMapCellPositionAreaInterface_jm_update_1
  end type


contains

  function GeographicMapCellPositionAreaInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionAreaInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionAreaInterface)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionAreaInterface_jnew_0() result(this)
    class(GeographicMapCellPositionAreaInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionAreaInterface'
  end function

  recursive function GeographicMapCellPositionAreaInterface_jm_getNextSurro_3988680d(this) result(jresult)
    class(GeographicMapCellPositionAreaInterface), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapCellPositionAreaInterface.getNextSurroundingGeographicMapCellPosition'
  end function

  recursive function GeographicMapCellPositionAreaInterface_jm_getOccupying_94576a09(this) result(jresult)
    class(GeographicMapCellPositionAreaInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapCellPositionAreaInterface.getOccupyingGeographicMapCellPositionList'
  end function

  recursive function GeographicMapCellPositionAreaInterface_jm_getSurroundi_98dd3678(this) result(jresult)
    class(GeographicMapCellPositionAreaInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapCellPositionAreaInterface.getSurroundingGeographicMapCellPositionList'
  end function

  recursive subroutine GeographicMapCellPositionAreaInterface_jm_update_1(this, j_geographicMapInterface)
    class(GeographicMapCellPositionAreaInterface), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    error stop 'AbstractMethodError: GeographicMapCellPositionAreaInterface.update'
  end subroutine
end module GeographicMapCellPositionAreaInterface_m

