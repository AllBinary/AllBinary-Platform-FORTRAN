! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.game.layer.geological.resources
module GeologicalGeographicMapCellPositionFactory_m
  use JR_m
  use AllBinaryTiledLayer_m
  use MyRandomFactory_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeologicalGeographicMapCellPosition_m
  use GeologicalResource_m
  implicit none

  type, extends(GeographicMapCellPositionFactoryInterface) :: GeologicalGeographicMapCellPositionFactory
    integer(4), allocatable :: f_resourcePerMapCellType(:)
  contains
    procedure :: jm_getInstance_7 => GeologicalGeographicMapCellPositionFactory_jm_getInstance_7
  end type


contains

  function GeologicalGeographicMapCellPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalGeographicMapCellPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalGeographicMapCellPositionFactory)
      jresult => object
    end select
  end function

  recursive function GeologicalGeographicMapCellPositionFactory_jnew_1(j_resourcePerMapCellType) result(this)
    integer(4) :: j_resourcePerMapCellType(:)
    class(GeologicalGeographicMapCellPositionFactory), pointer :: this
    allocate(this)
    this%jclass = 'GeologicalGeographicMapCellPositionFactory'
    
        this%f_resourcePerMapCellType = j_resourcePerMapCellType
  end function

  recursive function GeologicalGeographicMapCellPositionFactory_jm_getInstance_7(this, j_geographicMapInterface, j_i_column, j_i_row, j_columns, j_rows, j_width, j_height) result(jresult)
    class(GeologicalGeographicMapCellPositionFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_resources
    class(MyRandomFactory), pointer :: jtemp1
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        jtemp1 => MyRandomFactory_jm_getInstance_0()
        j_resources = (this%f_resourcePerMapCellType((j_tiledLayer%jm_getCell_2(j_i_column, j_i_row)) + 1) + jtemp1%jm_getAbsoluteNextInt_1(1000))
        jresult => GeologicalGeographicMapCellPosition_jnew_7(j_i_column, j_i_row, j_columns, j_rows, j_width, j_height, GeologicalResource_jnew_1(j_resources))
        return
  end function
end module GeologicalGeographicMapCellPositionFactory_m

