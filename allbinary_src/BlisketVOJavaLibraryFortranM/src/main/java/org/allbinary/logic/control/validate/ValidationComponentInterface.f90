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
! package org.allbinary.logic.control.validate
module ValidationComponentInterface_m
  use JR_m
  use TransformInterface_m
  use ValidationInterface_m
  implicit none

  type, extends(TransformInterface) :: ValidationComponentInterface
  end type


contains

  function ValidationComponentInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ValidationComponentInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ValidationComponentInterface)
      jresult => object
    end select
  end function

  function ValidationComponentInterface_jnew_0() result(this)
    class(ValidationComponentInterface), pointer :: this
    allocate(this)
    this%jclass = 'ValidationComponentInterface'
  end function
end module ValidationComponentInterface_m

