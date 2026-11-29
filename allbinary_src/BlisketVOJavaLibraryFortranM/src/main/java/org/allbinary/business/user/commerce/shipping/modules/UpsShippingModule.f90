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
module UpsShippingModule_m
  use JR_m
  use OrderInterface_m
  use Money_m
  use ShippingInterface_m
  implicit none

  type, extends(ShippingInterface) :: UpsShippingModule
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_description
  contains
    procedure :: jm_getCost_1 => UpsShippingModule_jm_getCost_1
    procedure :: jm_getDescription_0 => UpsShippingModule_jm_getDescription_0
    procedure :: jm_getName_0 => UpsShippingModule_jm_getName_0
  end type


contains

  function UpsShippingModule_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpsShippingModule), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpsShippingModule)
      jresult => object
    end select
  end function

  recursive function UpsShippingModule_jnew_0() result(this)
    class(UpsShippingModule), pointer :: this
    allocate(this)
    this%jclass = 'UpsShippingModule'
    this%f_name = ''
    this%f_description = ''
    this%f_name = 'UPS'
    this%f_description = 'Brown Mail'
        continue
  end function

  recursive function UpsShippingModule_jm_getCost_1(this, j_order) result(jresult)
    class(UpsShippingModule), target :: this
    class(OrderInterface), target, optional :: j_order
    class(Money), pointer :: jresult
        jresult => Money_jnew_0()
        return
  end function

  recursive function UpsShippingModule_jm_getDescription_0(this) result(jresult)
    class(UpsShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function UpsShippingModule_jm_getName_0(this) result(jresult)
    class(UpsShippingModule), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module UpsShippingModule_m

