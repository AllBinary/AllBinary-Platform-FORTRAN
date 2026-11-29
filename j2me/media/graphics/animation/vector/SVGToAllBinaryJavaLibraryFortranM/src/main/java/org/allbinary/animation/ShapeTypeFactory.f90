! 
! AllBinary Open License Version 1 
! Copyright (c) 2026 AllBinary 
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
! package org.allbinary.animation
module ShapeTypeFactory_m
  use JR_m
  use ShapeType_m
  implicit none

  type, extends(JObject) :: ShapeTypeFactory
    character(len=:), allocatable :: f_KEY_LINE
    character(len=:), allocatable :: f_KEY_CIRCLE
    character(len=:), allocatable :: f_KEY_RECTANGLE
    character(len=:), allocatable :: f_KEY_RECT
    class(ShapeType), pointer :: f_LINE => null()
    class(ShapeType), pointer :: f_CIRCLE => null()
    class(ShapeType), pointer :: f_RECTANGLE => null()
  end type

  class(ShapeTypeFactory), pointer, save :: ShapeTypeFactory_jcell_instance => null()
  logical, save :: ShapeTypeFactory_jset_instance = .false.

contains

  function ShapeTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShapeTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShapeTypeFactory)
      jresult => object
    end select
  end function

  function ShapeTypeFactory_jstatic_instance() result(jresult)
    class(ShapeTypeFactory), pointer :: jresult
    if (.not. ShapeTypeFactory_jset_instance) then
      ShapeTypeFactory_jset_instance = .true.
      ShapeTypeFactory_jcell_instance => ShapeTypeFactory_jnew_0()
    end if
    jresult => ShapeTypeFactory_jcell_instance
  end function

  subroutine ShapeTypeFactory_jsetstatic_instance(jvalue)
    class(ShapeTypeFactory), target, optional :: jvalue
    ShapeTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      ShapeTypeFactory_jcell_instance => jvalue
    else
      ShapeTypeFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function ShapeTypeFactory_jnew_0() result(this)
    class(ShapeTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'ShapeTypeFactory'
    this%f_KEY_LINE = ''
    this%f_KEY_CIRCLE = ''
    this%f_KEY_RECTANGLE = ''
    this%f_KEY_RECT = ''
    this%f_KEY_LINE = 'line'
    this%f_KEY_CIRCLE = 'circle'
    this%f_KEY_RECTANGLE = 'rectangle'
    this%f_KEY_RECT = 'rect'
    
    
    
        this%f_LINE => ShapeType_jnew_1(this%f_KEY_LINE)
        this%f_CIRCLE => ShapeType_jnew_1(this%f_KEY_CIRCLE)
        this%f_RECTANGLE => ShapeType_jnew_1(this%f_KEY_RECTANGLE)
  end function

  recursive function ShapeTypeFactory_jm_getInstance_0() result(jresult)
    class(ShapeTypeFactory), pointer :: jresult
        jresult => ShapeTypeFactory_jstatic_instance()
        return
  end function
end module ShapeTypeFactory_m

