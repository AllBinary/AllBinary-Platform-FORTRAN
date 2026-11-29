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
module CanvasTreeLabel_m
  use JR_m
  implicit none

  type, extends(JObject) :: CanvasTreeLabel
    character(len=:), allocatable :: f_label
  contains
    procedure :: jm_toString_0 => CanvasTreeLabel_jm_toString_0
  end type


contains

  function CanvasTreeLabel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CanvasTreeLabel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CanvasTreeLabel)
      jresult => object
    end select
  end function

  recursive function CanvasTreeLabel_jnew_1(j_str) result(this)
    character(len=*), intent(in) :: j_str
    class(CanvasTreeLabel), pointer :: this
    allocate(this)
    this%jclass = 'CanvasTreeLabel'
    this%f_label = ''
    
        this%f_label = j_str
  end function

  recursive function CanvasTreeLabel_jm_toString_0(this) result(jresult)
    class(CanvasTreeLabel), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_label
        return
  end function
end module CanvasTreeLabel_m

