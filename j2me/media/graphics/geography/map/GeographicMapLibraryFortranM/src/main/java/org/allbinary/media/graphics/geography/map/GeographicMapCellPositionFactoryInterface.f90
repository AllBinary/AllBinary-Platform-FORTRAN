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
module GeographicMapCellPositionFactoryInterface_m
  use JR_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  implicit none

  type, extends(JObject) :: GeographicMapCellPositionFactoryInterface
  contains
    procedure :: jm_getInstance_7 => GeographicMapCellPositionFactoryInterface_jm_getInstance_7
  end type


contains

  function GeographicMapCellPositionFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionFactoryInterface)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionFactoryInterface_jnew_0() result(this)
    class(GeographicMapCellPositionFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionFactoryInterface'
  end function

  recursive function GeographicMapCellPositionFactoryInterface_jm_getInstance_7(this, j_geographicMapInterface, j_i_column, j_i_row, j_columns, j_rows, j_width, j_height) result(jresult)
    class(GeographicMapCellPositionFactoryInterface), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapCellPositionFactoryInterface.getInstance'
  end function
end module GeographicMapCellPositionFactoryInterface_m

