! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.input
module LayerPositionFinderInterface_m
  use JR_m
  use AllBinaryLayer_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: LayerPositionFinderInterface
  contains
    procedure :: jm_getLayerInterface_1 => LayerPositionFinderInterface_jm_getLayerInterface_1
  end type


contains

  function LayerPositionFinderInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerPositionFinderInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerPositionFinderInterface)
      jresult => object
    end select
  end function

  function LayerPositionFinderInterface_jnew_0() result(this)
    class(LayerPositionFinderInterface), pointer :: this
    allocate(this)
    this%jclass = 'LayerPositionFinderInterface'
  end function

  recursive function LayerPositionFinderInterface_jm_getLayerInterface_1(this, j_geographicMapCellPosition) result(jresult)
    class(LayerPositionFinderInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(AllBinaryLayer), pointer :: jresult
    error stop 'AbstractMethodError: LayerPositionFinderInterface.getLayerInterface'
  end function
end module LayerPositionFinderInterface_m

