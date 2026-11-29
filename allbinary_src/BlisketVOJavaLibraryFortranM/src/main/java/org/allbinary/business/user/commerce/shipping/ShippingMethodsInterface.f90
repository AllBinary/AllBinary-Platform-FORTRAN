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
! package org.allbinary.business.user.commerce.shipping
module ShippingMethodsInterface_m
  use JR_m
  use BasicArrayList_m
  use ShippingInterface_m
  implicit none

  type, extends(JObject) :: ShippingMethodsInterface
  contains
    procedure :: jm_get_0 => ShippingMethodsInterface_jm_get_0
    procedure :: jm_getShippingInterface_1 => ShippingMethodsInterface_jm_getShippingInterface_1
    procedure :: jm_getDefault_0 => ShippingMethodsInterface_jm_getDefault_0
  end type


contains

  function ShippingMethodsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethodsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethodsInterface)
      jresult => object
    end select
  end function

  function ShippingMethodsInterface_jnew_0() result(this)
    class(ShippingMethodsInterface), pointer :: this
    allocate(this)
    this%jclass = 'ShippingMethodsInterface'
  end function

  recursive function ShippingMethodsInterface_jm_get_0(this) result(jresult)
    class(ShippingMethodsInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: ShippingMethodsInterface.get'
  end function

  recursive function ShippingMethodsInterface_jm_getShippingInterface_1(this, j_name) result(jresult)
    class(ShippingMethodsInterface), target :: this
    character(len=*), intent(in) :: j_name
    class(ShippingInterface), pointer :: jresult
    error stop 'AbstractMethodError: ShippingMethodsInterface.getShippingInterface'
  end function

  recursive function ShippingMethodsInterface_jm_getDefault_0(this) result(jresult)
    class(ShippingMethodsInterface), target :: this
    class(ShippingInterface), pointer :: jresult
    error stop 'AbstractMethodError: ShippingMethodsInterface.getDefault'
  end function
end module ShippingMethodsInterface_m

