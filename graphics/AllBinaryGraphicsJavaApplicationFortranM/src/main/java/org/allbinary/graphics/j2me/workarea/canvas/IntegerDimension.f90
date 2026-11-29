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
! package org.allbinary.graphics.j2me.workarea.canvas
module IntegerDimension_m
  use JR_m
  implicit none

  type, extends(JObject) :: IntegerDimension
    integer(4) :: f_width = 0
    integer(4) :: f_height = 0
  contains
    procedure :: jm_getWidth_0 => IntegerDimension_jm_getWidth_0
    procedure :: jm_setWidth_1 => IntegerDimension_jm_setWidth_1
    procedure :: jm_getHeight_0 => IntegerDimension_jm_getHeight_0
    procedure :: jm_setHeight_1 => IntegerDimension_jm_setHeight_1
  end type


contains

  function IntegerDimension_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IntegerDimension), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IntegerDimension)
      jresult => object
    end select
  end function

  recursive function IntegerDimension_jnew_2(j_width, j_height) result(this)
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(IntegerDimension), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'IntegerDimension'
    
    
        call this%jm_setWidth_1(j_width)
        call this%jm_setHeight_1(j_height)
  end function

  recursive function IntegerDimension_jm_getWidth_0(this) result(jresult)
    class(IntegerDimension), target :: this
    integer(4) :: jresult
        jresult = this%f_width
        return
  end function

  recursive subroutine IntegerDimension_jm_setWidth_1(this, j_width)
    class(IntegerDimension), target :: this
    integer(4), value :: j_width
        this%f_width = j_width
  end subroutine

  recursive function IntegerDimension_jm_getHeight_0(this) result(jresult)
    class(IntegerDimension), target :: this
    integer(4) :: jresult
        jresult = this%f_height
        return
  end function

  recursive subroutine IntegerDimension_jm_setHeight_1(this, j_height)
    class(IntegerDimension), target :: this
    integer(4), value :: j_height
        this%f_height = j_height
  end subroutine
end module IntegerDimension_m

