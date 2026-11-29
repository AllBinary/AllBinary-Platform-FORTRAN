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
module GeographicMapCellPositionAreaBase_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use BasicArrayList_m
  use GeographicMapCellPositionAreaInterface_m
  implicit none

  type, extends(GeographicMapCellPositionAreaInterface) :: GeographicMapCellPositionAreaBase
  contains
    procedure :: jm_getNextSurroundingGeographicMapCellPosition_0 => GeographicMapCellPositionAreaBase_jm_getNextSurroundin_8d085d1b
    procedure :: jm_getOccupyingGeographicMapCellPositionList_0 => GeographicMapCellPositionAreaBase_jm_getOccupyingGeogr_6dcd4a97
    procedure :: jm_getSurroundingGeographicMapCellPositionList_0 => GeographicMapCellPositionAreaBase_jm_getSurroundingGeo_ec5d2b86
    procedure :: jm_update_1 => GeographicMapCellPositionAreaBase_jm_update_1
  end type

  class(GeographicMapCellPositionAreaBase), pointer, save :: GeographicMapCellPositionAreaBase_jcell_NULL_GEOGRPAHI_017972a6 => null()
  logical, save :: GeographicMapCellPositionAreaBase_jset_NULL_GEOGRPAHIC_a0dfaa38 = .false.

contains

  function GeographicMapCellPositionAreaBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionAreaBase)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionAreaBase_jstatic_NULL_GEOGRPA_39bce25a() result(jresult)
    class(GeographicMapCellPositionAreaBase), pointer :: jresult
    if (.not. GeographicMapCellPositionAreaBase_jset_NULL_GEOGRPAHIC_a0dfaa38) then
      GeographicMapCellPositionAreaBase_jset_NULL_GEOGRPAHIC_a0dfaa38 = .true.
      GeographicMapCellPositionAreaBase_jcell_NULL_GEOGRPAHI_017972a6 => GeographicMapCellPositionAreaBase_jnew_0()
    end if
    jresult => GeographicMapCellPositionAreaBase_jcell_NULL_GEOGRPAHI_017972a6
  end function

  subroutine GeographicMapCellPositionAreaBase_jsetstatic_NULL_GEOG_a60156ca(jvalue)
    class(GeographicMapCellPositionAreaBase), target, optional :: jvalue
    GeographicMapCellPositionAreaBase_jset_NULL_GEOGRPAHIC_a0dfaa38 = .true.
    if (present(jvalue)) then
      GeographicMapCellPositionAreaBase_jcell_NULL_GEOGRPAHI_017972a6 => jvalue
    else
      GeographicMapCellPositionAreaBase_jcell_NULL_GEOGRPAHI_017972a6 => null()
    end if
  end subroutine

  function GeographicMapCellPositionAreaBase_jnew_0() result(this)
    class(GeographicMapCellPositionAreaBase), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionAreaBase'
  end function

  recursive function GeographicMapCellPositionAreaBase_jm_getNextSurroundin_8d085d1b(this) result(jresult)
    class(GeographicMapCellPositionAreaBase), target :: this
    class(GeographicMapCellPosition), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicMapCellPositionAreaBase_jm_getOccupyingGeogr_6dcd4a97(this) result(jresult)
    class(GeographicMapCellPositionAreaBase), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function GeographicMapCellPositionAreaBase_jm_getSurroundingGeo_ec5d2b86(this) result(jresult)
    class(GeographicMapCellPositionAreaBase), target :: this
    class(BasicArrayList), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine GeographicMapCellPositionAreaBase_jm_update_1(this, j_geographicMapInterface)
    class(GeographicMapCellPositionAreaBase), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine
end module GeographicMapCellPositionAreaBase_m

