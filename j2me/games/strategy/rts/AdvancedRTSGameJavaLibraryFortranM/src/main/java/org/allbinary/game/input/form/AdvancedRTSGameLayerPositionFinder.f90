! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
module AdvancedRTSGameLayerPositionFinder_m
  use JR_m
  use LayerPositionFinderInterface_m
  use WaypointCellPositionHistory_m
  use AllBinaryLayer_m
  use GeographicMapCellPosition_m
  use DropCellPositionHistory_m
  implicit none

  type, extends(LayerPositionFinderInterface) :: AdvancedRTSGameLayerPositionFinder
  contains
    procedure :: jm_getLayerInterface_1 => AdvancedRTSGameLayerPositionFinder_jm_getLayerInterface_1
  end type

  class(AdvancedRTSGameLayerPositionFinder), pointer, save :: AdvancedRTSGameLayerPositionFinder_jcell_instance => null()
  logical, save :: AdvancedRTSGameLayerPositionFinder_jset_instance = .false.

contains

  function AdvancedRTSGameLayerPositionFinder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSGameLayerPositionFinder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSGameLayerPositionFinder)
      jresult => object
    end select
  end function

  function AdvancedRTSGameLayerPositionFinder_jstatic_instance() result(jresult)
    class(AdvancedRTSGameLayerPositionFinder), pointer :: jresult
    if (.not. AdvancedRTSGameLayerPositionFinder_jset_instance) then
      AdvancedRTSGameLayerPositionFinder_jset_instance = .true.
      AdvancedRTSGameLayerPositionFinder_jcell_instance => AdvancedRTSGameLayerPositionFinder_jnew_0()
    end if
    jresult => AdvancedRTSGameLayerPositionFinder_jcell_instance
  end function

  subroutine AdvancedRTSGameLayerPositionFinder_jsetstatic_instance(jvalue)
    class(AdvancedRTSGameLayerPositionFinder), target, optional :: jvalue
    AdvancedRTSGameLayerPositionFinder_jset_instance = .true.
    if (present(jvalue)) then
      AdvancedRTSGameLayerPositionFinder_jcell_instance => jvalue
    else
      AdvancedRTSGameLayerPositionFinder_jcell_instance => null()
    end if
  end subroutine

  recursive function AdvancedRTSGameLayerPositionFinder_jnew_0() result(this)
    class(AdvancedRTSGameLayerPositionFinder), pointer :: this
    allocate(this)
    this%jclass = 'AdvancedRTSGameLayerPositionFinder'
        continue
  end function

  recursive function AdvancedRTSGameLayerPositionFinder_jm_getInstance_0() result(jresult)
    class(AdvancedRTSGameLayerPositionFinder), pointer :: jresult
        jresult => AdvancedRTSGameLayerPositionFinder_jstatic_instance()
        return
  end function

  recursive function AdvancedRTSGameLayerPositionFinder_jm_getLayerInterface_1(this, j_geographicMapCellPosition) result(jresult)
    class(AdvancedRTSGameLayerPositionFinder), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(AllBinaryLayer), pointer :: jresult
    class(AllBinaryLayer), pointer :: j_layerInterface
    class(DropCellPositionHistory), pointer :: jtemp1
    class(WaypointCellPositionHistory), pointer :: jtemp2
        jtemp1 => DropCellPositionHistory_jm_getInstance_0()
        j_layerInterface => jtemp1%jm_getLayerInterface_1(j_geographicMapCellPosition)
        if (JR_same(j_layerInterface, AllBinaryLayer_jstatic_NULL_ALLBINARY_LAYER())) then
            jtemp2 => WaypointCellPositionHistory_jm_getInstance_0()
            j_layerInterface => jtemp2%jm_getLayerInterface_1(j_geographicMapCellPosition)
        end if
        jresult => j_layerInterface
        return
  end function
end module AdvancedRTSGameLayerPositionFinder_m

