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
! package org.allbinary.logic.control.contraints.price
module PriceConstraintInterface_m
  use JR_m
  use MinMaxDoubleConstraintInterface_m
  implicit none

  type, extends(MinMaxDoubleConstraintInterface) :: PriceConstraintInterface
  end type


contains

  function PriceConstraintInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PriceConstraintInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PriceConstraintInterface)
      jresult => object
    end select
  end function

  function PriceConstraintInterface_jnew_0() result(this)
    class(PriceConstraintInterface), pointer :: this
    allocate(this)
    this%jclass = 'PriceConstraintInterface'
  end function
end module PriceConstraintInterface_m

