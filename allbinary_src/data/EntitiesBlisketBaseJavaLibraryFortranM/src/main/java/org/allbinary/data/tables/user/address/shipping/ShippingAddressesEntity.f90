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
module ShippingAddressesEntity_m
  use JR_m
  use StreetAddressesEntity_m
  implicit none

  type, extends(StreetAddressesEntity) :: ShippingAddressesEntity
    character(len=:), allocatable :: f_TABLENAME
  end type


contains

  function ShippingAddressesEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressesEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressesEntity)
      jresult => object
    end select
  end function

  recursive function ShippingAddressesEntity_jnew_1(j_userName) result(this)
    character(len=*), intent(in) :: j_userName
    class(ShippingAddressesEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ShippingAddressesEntity'
    this%f_TABLENAME = ''
    this%f_TABLENAME = 'shipping'
        continue ! super()
        call this%jm_setTableName_1(this%f_TABLENAME)
  end function
end module ShippingAddressesEntity_m

function ShippingAddressesEntity_jnew_1_jext(p1) result(this)
  use ShippingAddressesEntity_m, only: JObject, ShippingAddressesEntity_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => ShippingAddressesEntity_jnew_1(p1)
end function

