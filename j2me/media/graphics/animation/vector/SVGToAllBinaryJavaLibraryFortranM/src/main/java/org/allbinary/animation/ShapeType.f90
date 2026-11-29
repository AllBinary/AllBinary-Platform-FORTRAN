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
module ShapeType_m
  use JR_m
  implicit none

  type, extends(JObject) :: ShapeType
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_getName_0 => ShapeType_jm_getName_0
  end type


contains

  function ShapeType_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShapeType), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShapeType)
      jresult => object
    end select
  end function

  recursive function ShapeType_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(ShapeType), pointer :: this
    allocate(this)
    this%jclass = 'ShapeType'
    this%f_name = ''
    
        this%f_name = j_name
  end function

  recursive function ShapeType_jm_getName_0(this) result(jresult)
    class(ShapeType), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module ShapeType_m

