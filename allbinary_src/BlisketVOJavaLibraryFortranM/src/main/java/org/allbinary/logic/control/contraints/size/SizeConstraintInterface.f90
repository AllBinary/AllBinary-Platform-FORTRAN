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
! package org.allbinary.logic.control.contraints.size
module SizeConstraintInterface_m
  use JR_m
  use MinMaxIntConstraintInterface_m
  implicit none

  type, extends(MinMaxIntConstraintInterface) :: SizeConstraintInterface
  end type


contains

  function SizeConstraintInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SizeConstraintInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SizeConstraintInterface)
      jresult => object
    end select
  end function

  function SizeConstraintInterface_jnew_0() result(this)
    class(SizeConstraintInterface), pointer :: this
    allocate(this)
    this%jclass = 'SizeConstraintInterface'
  end function
end module SizeConstraintInterface_m

