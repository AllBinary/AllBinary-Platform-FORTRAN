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
module BasicWeightShippingModule_m
  use JR_m
  use BasketInterface_m
  use OrderInterface_m
  use Money_m
  use CommonStrings_m
  use ShippingInterface_m
  implicit none

  type, extends(ShippingInterface) :: BasicWeightShippingModule
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_description
  contains
    procedure :: jm_getCost_1 => BasicWeightShippingModule_jm_getCost_1
    procedure :: jm_getDescription_0 => BasicWeightShippingModule_jm_getDescription_0
    procedure :: jm_getName_0 => BasicWeightShippingModule_jm_getName_0
  end type


contains

  function BasicWeightShippingModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicWeightShippingModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicWeightShippingModule)
      jresult => object
    end select
  end function

  recursive function BasicWeightShippingModule_jnew_0() result(this)
    class(BasicWeightShippingModule), pointer :: this
    allocate(this)
    this%jclass = 'BasicWeightShippingModule'
    this%f_name = ''
    this%f_description = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_name = 'Basic Shipping (5 to 7 working days)'
    this%f_description = 'We will soon provide a variety of shipping methods.'
        continue
  end function

  recursive function BasicWeightShippingModule_jm_getCost_1(this, j_order) result(jresult)
    class(BasicWeightShippingModule), target :: this
    class(OrderInterface), target, optional :: j_order
    class(Money), pointer :: jresult
    class(BasketInterface), pointer :: j_basket
    class(Money), pointer :: j_money
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_basket => j_order%jm_getBasket_0()
        j_money => Money_jnew_0()
        call j_money%jm_add_1(j_basket%jm_getTotalWeight_0())
        call j_money%jm_multiply_1(1)
        call j_money%jm_add_1('3.50')
        jresult => j_money
        return
  end function

  recursive function BasicWeightShippingModule_jm_getDescription_0(this) result(jresult)
    class(BasicWeightShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function BasicWeightShippingModule_jm_getName_0(this) result(jresult)
    class(BasicWeightShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module BasicWeightShippingModule_m

