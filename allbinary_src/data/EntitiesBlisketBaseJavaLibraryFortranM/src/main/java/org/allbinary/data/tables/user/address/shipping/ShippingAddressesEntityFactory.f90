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
! package org.allbinary.data.tables.user.address.shipping
module ShippingAddressesEntityFactory_m
  use JR_m
  use StreetAddressesEntity_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ShippingAddressesEntity_m
  implicit none

  type, extends(JObject) :: ShippingAddressesEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => ShippingAddressesEntityFactory_jm_getInstance_1
  end type

  class(ShippingAddressesEntityFactory), pointer, save :: ShippingAddressesEntityFactory_jcell_instance => null()
  logical, save :: ShippingAddressesEntityFactory_jset_instance = .false.

contains

  function ShippingAddressesEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressesEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressesEntityFactory)
      jresult => object
    end select
  end function

  function ShippingAddressesEntityFactory_jstatic_instance() result(jresult)
    class(ShippingAddressesEntityFactory), pointer :: jresult
    if (.not. ShippingAddressesEntityFactory_jset_instance) then
      ShippingAddressesEntityFactory_jset_instance = .true.
      ShippingAddressesEntityFactory_jcell_instance => ShippingAddressesEntityFactory_jnew_0()
    end if
    jresult => ShippingAddressesEntityFactory_jcell_instance
  end function

  subroutine ShippingAddressesEntityFactory_jsetstatic_instance(jvalue)
    class(ShippingAddressesEntityFactory), target, optional :: jvalue
    ShippingAddressesEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      ShippingAddressesEntityFactory_jcell_instance => jvalue
    else
      ShippingAddressesEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function ShippingAddressesEntityFactory_jnew_0() result(this)
    class(ShippingAddressesEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'ShippingAddressesEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function ShippingAddressesEntityFactory_jm_getInstance_0() result(jresult)
    class(ShippingAddressesEntityFactory), pointer :: jresult
        jresult => ShippingAddressesEntityFactory_jstatic_instance()
        return
  end function

  recursive function ShippingAddressesEntityFactory_jm_getInstance_1(this, j_userName) result(jresult)
    class(ShippingAddressesEntityFactory), target :: this
    character(len=*), intent(in) :: j_userName
    class(StreetAddressesEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => ShippingAddressesEntity_jnew_1(j_userName)
            return
  end function
end module ShippingAddressesEntityFactory_m

