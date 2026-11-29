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
! package org.allbinary.collision
module RectangleCollisionUtil_m
  use JR_m
  use GPoint_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: RectangleCollisionUtil
  end type


contains

  function RectangleCollisionUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RectangleCollisionUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RectangleCollisionUtil)
      jresult => object
    end select
  end function

  recursive function RectangleCollisionUtil_jnew_0() result(this)
    class(RectangleCollisionUtil), pointer :: this
    allocate(this)
    this%jclass = 'RectangleCollisionUtil'
        continue
  end function

  recursive function RectangleCollisionUtil_jm_isCollision_2(j_rectangle, j_point) result(jresult)
    class(Rectangle), target, optional :: j_rectangle
    class(GPoint), target, optional :: j_point
    logical :: jresult
    logical :: jsc_N66355
    logical :: jsc_N66359
    logical :: jsc_N66363
        jsc_N66363 = (j_point%jm_getX_0() > ((j_rectangle%f_x + j_rectangle%jm_getWidth_0())))
        if (.not. jsc_N66363) then
            jsc_N66363 = (j_point%jm_getY_0() > ((j_rectangle%f_y + j_rectangle%jm_getHeight_0())))
        end if
        jsc_N66359 = jsc_N66363
        if (.not. jsc_N66359) then
            jsc_N66359 = (j_point%jm_getX_0() < j_rectangle%f_x)
        end if
        jsc_N66355 = jsc_N66359
        if (.not. jsc_N66355) then
            jsc_N66355 = (j_point%jm_getY_0() < j_rectangle%f_y)
        end if
        if (jsc_N66355) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function

  recursive function RectangleCollisionUtil_jm_isCollision_2b(j_rectangle1, j_rectangle2) result(jresult)
    class(Rectangle), target, optional :: j_rectangle1
    class(Rectangle), target, optional :: j_rectangle2
    logical :: jresult
        jresult = RectangleCollisionUtil_jm_isCollision_8(j_rectangle1%f_x, j_rectangle1%f_y, (j_rectangle1%f_x + j_rectangle1%f_width), (j_rectangle1%f_y + j_rectangle1%f_height), j_rectangle2%f_x, j_rectangle2%f_y, (j_rectangle2%f_x + j_rectangle2%f_width), (j_rectangle2%f_y + j_rectangle2%f_height))
        return
  end function

  recursive function RectangleCollisionUtil_jm_isCollision_8(j_rectX1, j_rectY1, j_rectX2, j_rectY2, j_rect2X1, j_rect2Y1, j_rect2X2, j_rect2Y2) result(jresult)
    integer(4), value :: j_rectX1
    integer(4), value :: j_rectY1
    integer(4), value :: j_rectX2
    integer(4), value :: j_rectY2
    integer(4), value :: j_rect2X1
    integer(4), value :: j_rect2Y1
    integer(4), value :: j_rect2X2
    integer(4), value :: j_rect2Y2
    logical :: jresult
        if (((((j_rect2X1 >= j_rectX2) .or. (j_rect2Y1 >= j_rectY2)) .or. (j_rect2X2 <= j_rectX1)) .or. (j_rect2Y2 <= j_rectY1))) then
            jresult = .false.
            return
        else
            jresult = .true.
            return
        end if
  end function
end module RectangleCollisionUtil_m

