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
! package org.allbinary.data.tables.user.address.billing
module BillingAddressesEntity_m
  use JR_m
  use StreetAddressesEntity_m
  implicit none

  type, extends(StreetAddressesEntity) :: BillingAddressesEntity
    character(len=:), allocatable :: f_TABLENAME
  end type


contains

  function BillingAddressesEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressesEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressesEntity)
      jresult => object
    end select
  end function

  recursive function BillingAddressesEntity_jnew_1(j_userName) result(this)
    character(len=*), intent(in) :: j_userName
    class(BillingAddressesEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BillingAddressesEntity'
    this%f_TABLENAME = ''
    this%f_TABLENAME = 'billing'
        continue ! super()
        call this%jm_setTableName_1(this%f_TABLENAME)
  end function
end module BillingAddressesEntity_m

function BillingAddressesEntity_jnew_1_jext(p1) result(this)
  use BillingAddressesEntity_m, only: JObject, BillingAddressesEntity_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => BillingAddressesEntity_jnew_1(p1)
end function

