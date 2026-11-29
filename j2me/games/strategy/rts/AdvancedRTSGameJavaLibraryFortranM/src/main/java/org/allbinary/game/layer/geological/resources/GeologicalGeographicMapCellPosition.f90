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
! package org.allbinary.game.layer.geological.resources
module GeologicalGeographicMapCellPosition_m
  use JR_m
  use GeographicMapCellPosition_m
  use GeologicalResource_m
  implicit none

  type, extends(GeographicMapCellPosition) :: GeologicalGeographicMapCellPosition
    class(GeologicalResource), pointer :: f_geologicalResource => null()
  contains
    procedure :: jm_getGeologicalResource_0 => GeologicalGeographicMapCellPosition_jm_getGeologicalResource_0
  end type


contains

  function GeologicalGeographicMapCellPosition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalGeographicMapCellPosition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalGeographicMapCellPosition)
      jresult => object
    end select
  end function

  recursive function GeologicalGeographicMapCellPosition_jnew_7(j_column, j_row, j_columns, j_rows, j_width, j_height, j_geologicalResource) result(this)
    integer(4), value :: j_column
    integer(4), value :: j_row
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeologicalResource), target, optional :: j_geologicalResource
    class(GeologicalGeographicMapCellPosition), pointer :: this
    allocate(this)
    this%jclass = 'GeologicalGeographicMapCellPosition'
    
        continue ! super()
        this%f_geologicalResource => j_geologicalResource
  end function

  recursive function GeologicalGeographicMapCellPosition_jm_getGeologicalResource_0(this) result(jresult)
    class(GeologicalGeographicMapCellPosition), target :: this
    class(GeologicalResource), pointer :: jresult
        jresult => this%f_geologicalResource
        return
  end function
end module GeologicalGeographicMapCellPosition_m

