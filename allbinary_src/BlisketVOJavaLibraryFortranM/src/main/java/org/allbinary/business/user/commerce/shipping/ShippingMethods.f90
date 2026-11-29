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
module ShippingMethods_m
  use JR_m
  use BasicArrayList_m
  use StoreFrontInterface_m
  use ShippingInterface_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ShippingMethodsInterface_m
  use ShippingMethodsFactory_m
  implicit none

  type, extends(ShippingMethodsInterface) :: ShippingMethods
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicArrayList), pointer :: f_shippingVector => null()
    class(ShippingInterface), pointer :: f_defaultShippingMethodInterface => null()
  contains
    procedure :: jm_get_0 => ShippingMethods_jm_get_0
    procedure :: jm_getShippingInterface_1 => ShippingMethods_jm_getShippingInterface_1
    procedure :: jm_getDefault_0 => ShippingMethods_jm_getDefault_0
  end type


contains

  function ShippingMethods_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethods), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethods)
      jresult => object
    end select
  end function

  recursive function ShippingMethods_jnew_2(j_abeClientInformation, j_storeFrontInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(ShippingMethods), pointer :: this
    class(ShippingMethodsFactory), pointer :: jtemp1
    class(ShippingMethodsFactory), pointer :: jtemp2
    allocate(this)
    this%jclass = 'ShippingMethods'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        jtemp1 => ShippingMethodsFactory_jnew_2(j_abeClientInformation, j_storeFrontInterface)
        this%f_defaultShippingMethodInterface => jtemp1%jm_getDefaultInstance_0()
        jtemp2 => ShippingMethodsFactory_jnew_2(j_abeClientInformation, j_storeFrontInterface)
        this%f_shippingVector => jtemp2%jm_getInstance_0()
  end function

  recursive function ShippingMethods_jm_get_0(this) result(jresult)
    class(ShippingMethods), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_shippingVector
        return
  end function

  recursive function ShippingMethods_jm_getShippingInterface_1(this, j_name) result(jresult)
    class(ShippingMethods), target :: this
    character(len=*), intent(in) :: j_name
    class(ShippingInterface), pointer :: jresult
    class(ShippingInterface), pointer :: j_shipping
    integer(4) :: j_size
    integer(4) :: j_index
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        j_size = this%f_shippingVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_shipping => ShippingInterface_jcast(this%f_shippingVector%jm_get_1(j_index))
            if ((JR_compareTo(j_name, j_shipping%jm_getName_0()) == 0)) then
                jresult => j_shipping
            return
            end if
            j_index = j_index + 1
        end do
        j_error = ('Error Finding Shipping: ' // j_name)
        associate (jstatic_N70652 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70652%jm_contains_1(jtemp3%f_SHIPPINGERROR)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_EXCEPTION, this, 'getShippingInterface(String name)')
        end if
        end associate
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function ShippingMethods_jm_getDefault_0(this) result(jresult)
    class(ShippingMethods), target :: this
    class(ShippingInterface), pointer :: jresult
        jresult => this%f_defaultShippingMethodInterface
        return
  end function
end module ShippingMethods_m

