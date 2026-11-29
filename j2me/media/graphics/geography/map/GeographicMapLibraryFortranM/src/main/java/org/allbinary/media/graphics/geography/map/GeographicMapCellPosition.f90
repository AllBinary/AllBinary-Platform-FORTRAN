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
module GeographicMapCellPosition_m
  use JR_m
  use CellPosition_m
  use GPoint_m
  use PointFactory_m
  implicit none

  type, extends(CellPosition) :: GeographicMapCellPosition
    class(GPoint), pointer :: f_point => null()
    class(GPoint), pointer :: f_midPoint => null()
  contains
    procedure :: jm_getPoint_0 => GeographicMapCellPosition_jm_getPoint_0
    procedure :: jm_getMidPoint_0 => GeographicMapCellPosition_jm_getMidPoint_0
    procedure :: jm_setMidPoint_1 => GeographicMapCellPosition_jm_setMidPoint_1
  end type


contains

  function GeographicMapCellPosition_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPosition), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPosition)
      jresult => object
    end select
  end function

  recursive function GeographicMapCellPosition_jnew_6(j_column, j_row, j_columns, j_rows, j_width, j_height) result(this)
    integer(4), value :: j_column
    integer(4), value :: j_row
    integer(4), value :: j_columns
    integer(4), value :: j_rows
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: this
    integer(4) :: j_x
    integer(4) :: j_y
    class(PointFactory), pointer :: j_pointFactory
    allocate(this)
    this%jclass = 'GeographicMapCellPosition'
    
    
        continue ! super()
        j_x = (this%jm_getColumn_0() * j_width)
        j_y = (this%jm_getRow_0() * j_height)
        j_pointFactory => PointFactory_jm_getInstance_0()
        this%f_point => j_pointFactory%jm_createXY_2(j_x, j_y)
        this%f_midPoint => j_pointFactory%jm_createXY_2((j_x + (shifta(j_width, iand(1, 31)))), (j_y + (shifta(j_height, iand(1, 31)))))
  end function

  recursive function GeographicMapCellPosition_jm_getPoint_0(this) result(jresult)
    class(GeographicMapCellPosition), target :: this
    class(GPoint), pointer :: jresult
        jresult => this%f_point
        return
  end function

  recursive function GeographicMapCellPosition_jm_getMidPoint_0(this) result(jresult)
    class(GeographicMapCellPosition), target :: this
    class(GPoint), pointer :: jresult
        jresult => this%f_midPoint
        return
  end function

  recursive subroutine GeographicMapCellPosition_jm_setMidPoint_1(this, j_midPoint)
    class(GeographicMapCellPosition), target :: this
    class(GPoint), target, optional :: j_midPoint
        this%f_midPoint => j_midPoint
  end subroutine
end module GeographicMapCellPosition_m

function GeographicMapCellPosition_jnew_6_jext(p1, p2, p3, p4, p5, p6) result(this)
  use GeographicMapCellPosition_m, only: JObject, GeographicMapCellPosition_jnew_6
  implicit none
      integer(4), value :: p1
      integer(4), value :: p2
      integer(4), value :: p3
      integer(4), value :: p4
      integer(4), value :: p5
      integer(4), value :: p6
  class(JObject), pointer :: this
  this => GeographicMapCellPosition_jnew_6(p1, p2, p3, p4, p5, p6)
end function

