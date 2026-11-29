! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.media.audio
module NullJ2SEControl_m
  use JR_m
  use Type_m
  implicit none

  type, extends(Control) :: NullJ2SEControl
  end type


contains

  function NullJ2SEControl_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullJ2SEControl), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullJ2SEControl)
      jresult => object
    end select
  end function

  recursive function NullJ2SEControl_jnew_1(j_type) result(this)
    class(Type), target, optional :: j_type
    class(NullJ2SEControl), pointer :: this
    allocate(this)
    this%jclass = 'NullJ2SEControl'
        continue ! super()
  end function
end module NullJ2SEControl_m

