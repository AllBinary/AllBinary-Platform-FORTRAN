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
module RTSGameLayerPositionFinder_m
  use JR_m
  use AllBinaryLayer_m
  use GeographicMapCellPosition_m
  use DropCellPositionHistory_m
  use LayerPositionFinderInterface_m
  implicit none

  type, extends(LayerPositionFinderInterface) :: RTSGameLayerPositionFinder
  contains
    procedure :: jm_getLayerInterface_1 => RTSGameLayerPositionFinder_jm_getLayerInterface_1
  end type

  class(RTSGameLayerPositionFinder), pointer, save :: RTSGameLayerPositionFinder_jcell_instance => null()
  logical, save :: RTSGameLayerPositionFinder_jset_instance = .false.

contains

  function RTSGameLayerPositionFinder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSGameLayerPositionFinder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSGameLayerPositionFinder)
      jresult => object
    end select
  end function

  function RTSGameLayerPositionFinder_jstatic_instance() result(jresult)
    class(RTSGameLayerPositionFinder), pointer :: jresult
    if (.not. RTSGameLayerPositionFinder_jset_instance) then
      RTSGameLayerPositionFinder_jset_instance = .true.
      RTSGameLayerPositionFinder_jcell_instance => RTSGameLayerPositionFinder_jnew_0()
    end if
    jresult => RTSGameLayerPositionFinder_jcell_instance
  end function

  subroutine RTSGameLayerPositionFinder_jsetstatic_instance(jvalue)
    class(RTSGameLayerPositionFinder), target, optional :: jvalue
    RTSGameLayerPositionFinder_jset_instance = .true.
    if (present(jvalue)) then
      RTSGameLayerPositionFinder_jcell_instance => jvalue
    else
      RTSGameLayerPositionFinder_jcell_instance => null()
    end if
  end subroutine

  recursive function RTSGameLayerPositionFinder_jnew_0() result(this)
    class(RTSGameLayerPositionFinder), pointer :: this
    allocate(this)
    this%jclass = 'RTSGameLayerPositionFinder'
        continue
  end function

  recursive function RTSGameLayerPositionFinder_jm_getInstance_0() result(jresult)
    class(RTSGameLayerPositionFinder), pointer :: jresult
        jresult => RTSGameLayerPositionFinder_jstatic_instance()
        return
  end function

  recursive function RTSGameLayerPositionFinder_jm_getLayerInterface_1(this, j_geographicMapCellPosition) result(jresult)
    class(RTSGameLayerPositionFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(AllBinaryLayer), pointer :: jresult
    class(DropCellPositionHistory), pointer :: jtemp1
        jtemp1 => DropCellPositionHistory_jm_getInstance_0()
        jresult => jtemp1%jm_getLayerInterface_1(j_geographicMapCellPosition)
        return
  end function
end module RTSGameLayerPositionFinder_m

