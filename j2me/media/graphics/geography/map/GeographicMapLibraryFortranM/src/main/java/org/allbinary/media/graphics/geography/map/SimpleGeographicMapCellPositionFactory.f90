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
module SimpleGeographicMapCellPositionFactory_m
  use JR_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  implicit none

  type, extends(GeographicMapCellPositionFactoryInterface) :: SimpleGeographicMapCellPositionFactory
  contains
    procedure :: jm_getInstance_7 => SimpleGeographicMapCellPositionFactory_jm_getInstance_7
  end type

  class(GeographicMapCellPosition), pointer, save :: SimpleGeographicMapCellPositionFactory_jcell_NULL_GEOG_f121d9cd => null()
  logical, save :: SimpleGeographicMapCellPositionFactory_jset_NULL_GEOGR_16c69e3f = .false.

contains

  function SimpleGeographicMapCellPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimpleGeographicMapCellPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimpleGeographicMapCellPositionFactory)
      jresult => object
    end select
  end function

  function SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219() result(jresult)
    class(GeographicMapCellPosition), pointer :: jresult
    if (.not. SimpleGeographicMapCellPositionFactory_jset_NULL_GEOGR_16c69e3f) then
      SimpleGeographicMapCellPositionFactory_jset_NULL_GEOGR_16c69e3f = .true.
      SimpleGeographicMapCellPositionFactory_jcell_NULL_GEOG_f121d9cd => GeographicMapCellPosition_jnew_6((-1), (-1), (-1), (-1), (-1), (-1))
    end if
    jresult => SimpleGeographicMapCellPositionFactory_jcell_NULL_GEOG_f121d9cd
  end function

  subroutine SimpleGeographicMapCellPositionFactory_jsetstatic_NULL_6dd284ed(jvalue)
    class(GeographicMapCellPosition), target, optional :: jvalue
    SimpleGeographicMapCellPositionFactory_jset_NULL_GEOGR_16c69e3f = .true.
    if (present(jvalue)) then
      SimpleGeographicMapCellPositionFactory_jcell_NULL_GEOG_f121d9cd => jvalue
    else
      SimpleGeographicMapCellPositionFactory_jcell_NULL_GEOG_f121d9cd => null()
    end if
  end subroutine

  function SimpleGeographicMapCellPositionFactory_jnew_0() result(this)
    class(SimpleGeographicMapCellPositionFactory), pointer :: this
    allocate(this)
    this%jclass = 'SimpleGeographicMapCellPositionFactory'
  end function

  recursive function SimpleGeographicMapCellPositionFactory_jm_getInstance_7(this, j_geographicMapInterface, j_i_column, j_i_row, j_columns, j_rows, j_width, j_height) result(jresult)
    class(SimpleGeographicMapCellPositionFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => GeographicMapCellPosition_jnew_6(j_i_column, j_i_row, j_columns, j_rows, j_width, j_height)
        return
  end function
end module SimpleGeographicMapCellPositionFactory_m

