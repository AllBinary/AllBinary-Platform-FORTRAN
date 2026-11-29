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
module PickUpShippingModule_m
  use JR_m
  use OrderInterface_m
  use Money_m
  use CommonStrings_m
  use ShippingInterface_m
  implicit none

  type, extends(ShippingInterface) :: PickUpShippingModule
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_description
  contains
    procedure :: jm_getCost_1 => PickUpShippingModule_jm_getCost_1
    procedure :: jm_getDescription_0 => PickUpShippingModule_jm_getDescription_0
    procedure :: jm_getName_0 => PickUpShippingModule_jm_getName_0
  end type


contains

  function PickUpShippingModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PickUpShippingModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PickUpShippingModule)
      jresult => object
    end select
  end function

  recursive function PickUpShippingModule_jnew_0() result(this)
    class(PickUpShippingModule), pointer :: this
    allocate(this)
    this%jclass = 'PickUpShippingModule'
    this%f_name = ''
    this%f_description = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_name = 'No Shipping (For Pickup Orders Only)'
    this%f_description = 'This shipping method is for pickup orders only.'
        continue
  end function

  recursive function PickUpShippingModule_jm_getCost_1(this, j_order) result(jresult)
    class(PickUpShippingModule), target :: this
    class(OrderInterface), target, optional :: j_order
    class(Money), pointer :: jresult
        jresult => Money_jnew_0()
        return
  end function

  recursive function PickUpShippingModule_jm_getDescription_0(this) result(jresult)
    class(PickUpShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function PickUpShippingModule_jm_getName_0(this) result(jresult)
    class(PickUpShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module PickUpShippingModule_m

