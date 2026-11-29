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
! package org.allbinary.business.user.commerce.inventory.basket
module BasketInterface_m
  use JR_m
  use HashMap_m
  use Set_m
  use Money_m
  use MoneyException_m
  use Integer_m
  implicit none

  type, extends(JObject) :: BasketInterface
  contains
    procedure :: jm_addItem_2 => BasketInterface_jm_addItem_2
    procedure :: jm_removeItem_1 => BasketInterface_jm_removeItem_1
    procedure :: jm_adjustItem_2 => BasketInterface_jm_adjustItem_2
    procedure :: jm_getTotalWeight_0 => BasketInterface_jm_getTotalWeight_0
    procedure :: jm_getNumberOfItems_0 => BasketInterface_jm_getNumberOfItems_0
    procedure :: jm_getIds_0 => BasketInterface_jm_getIds_0
    procedure :: jm_getItems_0 => BasketInterface_jm_getItems_0
    procedure :: jm_getNumberOf_1 => BasketInterface_jm_getNumberOf_1
    procedure :: jm_getSubTotal_0 => BasketInterface_jm_getSubTotal_0
  end type


contains

  function BasketInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketInterface)
      jresult => object
    end select
  end function

  function BasketInterface_jnew_0() result(this)
    class(BasketInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasketInterface'
  end function

  recursive subroutine BasketInterface_jm_addItem_2(this, j_id, j_num)
    class(BasketInterface), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_num
    error stop 'AbstractMethodError: BasketInterface.addItem'
  end subroutine

  recursive subroutine BasketInterface_jm_removeItem_1(this, j_id)
    class(BasketInterface), target :: this
    character(len=*), intent(in) :: j_id
    error stop 'AbstractMethodError: BasketInterface.removeItem'
  end subroutine

  recursive subroutine BasketInterface_jm_adjustItem_2(this, j_id, j_num)
    class(BasketInterface), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_num
    error stop 'AbstractMethodError: BasketInterface.adjustItem'
  end subroutine

  recursive function BasketInterface_jm_getTotalWeight_0(this) result(jresult)
    class(BasketInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasketInterface.getTotalWeight'
  end function

  recursive function BasketInterface_jm_getNumberOfItems_0(this) result(jresult)
    class(BasketInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: BasketInterface.getNumberOfItems'
  end function

  recursive function BasketInterface_jm_getIds_0(this) result(jresult)
    class(BasketInterface), target :: this
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: BasketInterface.getIds'
  end function

  recursive function BasketInterface_jm_getItems_0(this) result(jresult)
    class(BasketInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: BasketInterface.getItems'
  end function

  recursive function BasketInterface_jm_getNumberOf_1(this, j_product) result(jresult)
    class(BasketInterface), target :: this
    character(len=*), intent(in) :: j_product
    integer(4) :: jresult
    error stop 'AbstractMethodError: BasketInterface.getNumberOf'
  end function

  recursive function BasketInterface_jm_getSubTotal_0(this) result(jresult)
    class(BasketInterface), target :: this
    class(Money), pointer :: jresult
    error stop 'AbstractMethodError: BasketInterface.getSubTotal'
  end function
end module BasketInterface_m

