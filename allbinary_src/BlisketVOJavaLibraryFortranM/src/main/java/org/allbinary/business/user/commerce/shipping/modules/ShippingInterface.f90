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
! package org.allbinary.business.user.commerce.shipping.modules
module ShippingInterface_m
  use JR_m
  use OrderInterface_m
  use Money_m
  implicit none

  type, extends(JObject) :: ShippingInterface
  contains
    procedure :: jm_getCost_1 => ShippingInterface_jm_getCost_1
    procedure :: jm_getName_0 => ShippingInterface_jm_getName_0
    procedure :: jm_getDescription_0 => ShippingInterface_jm_getDescription_0
  end type


contains

  function ShippingInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingInterface)
      jresult => object
    end select
  end function

  function ShippingInterface_jnew_0() result(this)
    class(ShippingInterface), pointer :: this
    allocate(this)
    this%jclass = 'ShippingInterface'
  end function

  recursive function ShippingInterface_jm_getCost_1(this, j_order) result(jresult)
    class(ShippingInterface), target :: this
    class(OrderInterface), target, optional :: j_order
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: ShippingInterface.getCost'
  end function

  recursive function ShippingInterface_jm_getName_0(this) result(jresult)
    class(ShippingInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ShippingInterface.getName'
  end function

  recursive function ShippingInterface_jm_getDescription_0(this) result(jresult)
    class(ShippingInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ShippingInterface.getDescription'
  end function
end module ShippingInterface_m

