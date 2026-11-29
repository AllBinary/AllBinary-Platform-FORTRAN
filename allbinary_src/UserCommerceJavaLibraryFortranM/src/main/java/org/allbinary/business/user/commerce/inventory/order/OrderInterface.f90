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
! package org.allbinary.business.user.commerce.inventory.order
module OrderInterface_m
  use JR_m
  use BasketInterface_m
  implicit none

  type, extends(JObject) :: OrderInterface
  contains
    procedure :: jm_setShippingMethod_1 => OrderInterface_jm_setShippingMethod_1
    procedure :: jm_setPaymentMethod_1 => OrderInterface_jm_setPaymentMethod_1
    procedure :: jm_setSpecial_1 => OrderInterface_jm_setSpecial_1
    procedure :: jm_setStoreName_1 => OrderInterface_jm_setStoreName_1
    procedure :: jm_setUserComments_1 => OrderInterface_jm_setUserComments_1
    procedure :: jm_setUserCancelComments_1 => OrderInterface_jm_setUserCancelComments_1
    procedure :: jm_setStoreComments_1 => OrderInterface_jm_setStoreComments_1
    procedure :: jm_setStoreCancelComments_1 => OrderInterface_jm_setStoreCancelComments_1
    procedure :: jm_getBasket_0 => OrderInterface_jm_getBasket_0
    procedure :: jm_getShippingMethod_0 => OrderInterface_jm_getShippingMethod_0
    procedure :: jm_getPaymentMethod_0 => OrderInterface_jm_getPaymentMethod_0
    procedure :: jm_getSpecial_0 => OrderInterface_jm_getSpecial_0
    procedure :: jm_getId_0 => OrderInterface_jm_getId_0
    procedure :: jm_getStoreName_0 => OrderInterface_jm_getStoreName_0
    procedure :: jm_getUserComments_0 => OrderInterface_jm_getUserComments_0
    procedure :: jm_getUserCancelComments_0 => OrderInterface_jm_getUserCancelComments_0
    procedure :: jm_getStoreComments_0 => OrderInterface_jm_getStoreComments_0
    procedure :: jm_getStoreCancelComments_0 => OrderInterface_jm_getStoreCancelComments_0
  end type


contains

  function OrderInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderInterface)
      jresult => object
    end select
  end function

  function OrderInterface_jnew_0() result(this)
    class(OrderInterface), pointer :: this
    allocate(this)
    this%jclass = 'OrderInterface'
  end function

  recursive subroutine OrderInterface_jm_setShippingMethod_1(this, j_shippingType)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_shippingType
    error stop 'AbstractMethodError: OrderInterface.setShippingMethod'
  end subroutine

  recursive subroutine OrderInterface_jm_setPaymentMethod_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setPaymentMethod'
  end subroutine

  recursive subroutine OrderInterface_jm_setSpecial_1(this, j_special)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_special
    error stop 'AbstractMethodError: OrderInterface.setSpecial'
  end subroutine

  recursive subroutine OrderInterface_jm_setStoreName_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setStoreName'
  end subroutine

  recursive subroutine OrderInterface_jm_setUserComments_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setUserComments'
  end subroutine

  recursive subroutine OrderInterface_jm_setUserCancelComments_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setUserCancelComments'
  end subroutine

  recursive subroutine OrderInterface_jm_setStoreComments_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setStoreComments'
  end subroutine

  recursive subroutine OrderInterface_jm_setStoreCancelComments_1(this, j_value)
    class(OrderInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: OrderInterface.setStoreCancelComments'
  end subroutine

  recursive function OrderInterface_jm_getBasket_0(this) result(jresult)
    class(OrderInterface), target :: this
    class(BasketInterface), pointer :: jresult
    error stop 'AbstractMethodError: OrderInterface.getBasket'
  end function

  recursive function OrderInterface_jm_getShippingMethod_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getShippingMethod'
  end function

  recursive function OrderInterface_jm_getPaymentMethod_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getPaymentMethod'
  end function

  recursive function OrderInterface_jm_getSpecial_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getSpecial'
  end function

  recursive function OrderInterface_jm_getId_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getId'
  end function

  recursive function OrderInterface_jm_getStoreName_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getStoreName'
  end function

  recursive function OrderInterface_jm_getUserComments_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getUserComments'
  end function

  recursive function OrderInterface_jm_getUserCancelComments_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getUserCancelComments'
  end function

  recursive function OrderInterface_jm_getStoreComments_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getStoreComments'
  end function

  recursive function OrderInterface_jm_getStoreCancelComments_0(this) result(jresult)
    class(OrderInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: OrderInterface.getStoreCancelComments'
  end function
end module OrderInterface_m

