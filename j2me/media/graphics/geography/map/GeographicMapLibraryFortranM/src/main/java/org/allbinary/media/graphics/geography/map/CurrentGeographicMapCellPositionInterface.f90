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
! package org.allbinary.media.graphics.geography.map
module CurrentGeographicMapCellPositionInterface_m
  use JR_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: CurrentGeographicMapCellPositionInterface
  contains
    procedure :: jm_getCurrentGeographicMapCellPosition_0 => CurrentGeographicMapCellPositionInterface_jm_getCurren_0b30951f
  end type


contains

  function CurrentGeographicMapCellPositionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CurrentGeographicMapCellPositionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CurrentGeographicMapCellPositionInterface)
      jresult => object
    end select
  end function

  function CurrentGeographicMapCellPositionInterface_jnew_0() result(this)
    class(CurrentGeographicMapCellPositionInterface), pointer :: this
    allocate(this)
    this%jclass = 'CurrentGeographicMapCellPositionInterface'
  end function

  recursive function CurrentGeographicMapCellPositionInterface_jm_getCurren_0b30951f(this) result(jresult)
    class(CurrentGeographicMapCellPositionInterface), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: CurrentGeographicMapCellPositionInterface.getCurrentGeographicMapCellPosition'
  end function
end module CurrentGeographicMapCellPositionInterface_m

