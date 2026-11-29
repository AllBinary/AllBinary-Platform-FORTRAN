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
module FedExShippingModule_m
  use JR_m
  use OrderInterface_m
  use Money_m
  use ShippingInterface_m
  implicit none

  type, extends(ShippingInterface) :: FedExShippingModule
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_description
  contains
    procedure :: jm_getCost_1 => FedExShippingModule_jm_getCost_1
    procedure :: jm_getDescription_0 => FedExShippingModule_jm_getDescription_0
    procedure :: jm_getName_0 => FedExShippingModule_jm_getName_0
  end type


contains

  function FedExShippingModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FedExShippingModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FedExShippingModule)
      jresult => object
    end select
  end function

  recursive function FedExShippingModule_jnew_0() result(this)
    class(FedExShippingModule), pointer :: this
    allocate(this)
    this%jclass = 'FedExShippingModule'
    this%f_name = ''
    this%f_description = ''
    this%f_name = 'FedEx'
    this%f_description = 'Fast Mail'
        continue
  end function

  recursive function FedExShippingModule_jm_getCost_1(this, j_order) result(jresult)
    class(FedExShippingModule), target :: this
    class(OrderInterface), target, optional :: j_order
    class(Money), pointer :: jresult
        jresult => Money_jnew_0()
        return
  end function

  recursive function FedExShippingModule_jm_getDescription_0(this) result(jresult)
    class(FedExShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function FedExShippingModule_jm_getName_0(this) result(jresult)
    class(FedExShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module FedExShippingModule_m

