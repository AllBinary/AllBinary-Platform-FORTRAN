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
! package org.allbinary.game.input.form
module NullRTSGameLayerPositionFinder_m
  use JR_m
  use LayerPositionFinderInterface_m
  use AllBinaryLayer_m
  use GeographicMapCellPosition_m
  use DropCellPositionHistory_m
  implicit none

  type, extends(LayerPositionFinderInterface) :: NullRTSGameLayerPositionFinder
  contains
    procedure :: jm_getLayerInterface_1 => NullRTSGameLayerPositionFinder_jm_getLayerInterface_1
  end type

  class(NullRTSGameLayerPositionFinder), pointer, save :: NullRTSGameLayerPositionFinder_jcell_instance => null()
  logical, save :: NullRTSGameLayerPositionFinder_jset_instance = .false.

contains

  function NullRTSGameLayerPositionFinder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullRTSGameLayerPositionFinder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullRTSGameLayerPositionFinder)
      jresult => object
    end select
  end function

  function NullRTSGameLayerPositionFinder_jstatic_instance() result(jresult)
    class(NullRTSGameLayerPositionFinder), pointer :: jresult
    if (.not. NullRTSGameLayerPositionFinder_jset_instance) then
      NullRTSGameLayerPositionFinder_jset_instance = .true.
      NullRTSGameLayerPositionFinder_jcell_instance => NullRTSGameLayerPositionFinder_jnew_0()
    end if
    jresult => NullRTSGameLayerPositionFinder_jcell_instance
  end function

  subroutine NullRTSGameLayerPositionFinder_jsetstatic_instance(jvalue)
    class(NullRTSGameLayerPositionFinder), target, optional :: jvalue
    NullRTSGameLayerPositionFinder_jset_instance = .true.
    if (present(jvalue)) then
      NullRTSGameLayerPositionFinder_jcell_instance => jvalue
    else
      NullRTSGameLayerPositionFinder_jcell_instance => null()
    end if
  end subroutine

  recursive function NullRTSGameLayerPositionFinder_jnew_0() result(this)
    class(NullRTSGameLayerPositionFinder), pointer :: this
    allocate(this)
    this%jclass = 'NullRTSGameLayerPositionFinder'
        continue
  end function

  recursive function NullRTSGameLayerPositionFinder_jm_getInstance_0() result(jresult)
    class(NullRTSGameLayerPositionFinder), pointer :: jresult
        jresult => NullRTSGameLayerPositionFinder_jstatic_instance()
        return
  end function

  recursive function NullRTSGameLayerPositionFinder_jm_getLayerInterface_1(this, j_geographicMapCellPosition) result(jresult)
    class(NullRTSGameLayerPositionFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(AllBinaryLayer), pointer :: jresult
    class(AllBinaryLayer), pointer :: j_layerInterface
    class(DropCellPositionHistory), pointer :: jtemp1
        jtemp1 => DropCellPositionHistory_jm_getInstance_0()
        j_layerInterface => jtemp1%jm_getLayerInterface_1(j_geographicMapCellPosition)
        jresult => j_layerInterface
        return
  end function
end module NullRTSGameLayerPositionFinder_m

