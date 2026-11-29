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
! package org.allbinary.business.user.address
module ShippingAddressData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ShippingAddressData
  end type

  character(len=:), allocatable, save :: ShippingAddressData_jcell_SETTOBILLINGADDRESS
  logical, save :: ShippingAddressData_jset_SETTOBILLINGADDRESS = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_SELECT
  logical, save :: ShippingAddressData_jset_SELECT = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_SELECTNAME
  logical, save :: ShippingAddressData_jset_SELECTNAME = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_MULTIPLE
  logical, save :: ShippingAddressData_jset_MULTIPLE = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_SHIPPINGADDRESSES
  logical, save :: ShippingAddressData_jset_SHIPPINGADDRESSES = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_SHIPPINGADDRESS
  logical, save :: ShippingAddressData_jset_SHIPPINGADDRESS = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_ID
  logical, save :: ShippingAddressData_jset_ID = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_ADDRESS
  logical, save :: ShippingAddressData_jset_ADDRESS = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_NAME
  logical, save :: ShippingAddressData_jset_NAME = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_STREET
  logical, save :: ShippingAddressData_jset_STREET = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_CITY
  logical, save :: ShippingAddressData_jset_CITY = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_STATE
  logical, save :: ShippingAddressData_jset_STATE = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_CODE
  logical, save :: ShippingAddressData_jset_CODE = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_COUNTRY
  logical, save :: ShippingAddressData_jset_COUNTRY = .false.
  character(len=:), allocatable, save :: ShippingAddressData_jcell_TAX
  logical, save :: ShippingAddressData_jset_TAX = .false.

contains

  function ShippingAddressData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingAddressData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingAddressData)
      jresult => object
    end select
  end function

  function ShippingAddressData_jstatic_SETTOBILLINGADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_SETTOBILLINGADDRESS) then
      ShippingAddressData_jset_SETTOBILLINGADDRESS = .true.
      ShippingAddressData_jcell_SETTOBILLINGADDRESS = 'Set To Billing Address'
    end if
    jresult = ShippingAddressData_jcell_SETTOBILLINGADDRESS
  end function

  subroutine ShippingAddressData_jsetstatic_SETTOBILLINGADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_SETTOBILLINGADDRESS = .true.
    ShippingAddressData_jcell_SETTOBILLINGADDRESS = jvalue
  end subroutine

  function ShippingAddressData_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_SELECT) then
      ShippingAddressData_jset_SELECT = .true.
      ShippingAddressData_jcell_SELECT = 'Select Shipping Address'
    end if
    jresult = ShippingAddressData_jcell_SELECT
  end function

  subroutine ShippingAddressData_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_SELECT = .true.
    ShippingAddressData_jcell_SELECT = jvalue
  end subroutine

  function ShippingAddressData_jstatic_SELECTNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_SELECTNAME) then
      ShippingAddressData_jset_SELECTNAME = .true.
      ShippingAddressData_jcell_SELECTNAME = 'SELECTSHIPPINGADDRESS'
    end if
    jresult = ShippingAddressData_jcell_SELECTNAME
  end function

  subroutine ShippingAddressData_jsetstatic_SELECTNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_SELECTNAME = .true.
    ShippingAddressData_jcell_SELECTNAME = jvalue
  end subroutine

  function ShippingAddressData_jstatic_MULTIPLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_MULTIPLE) then
      ShippingAddressData_jset_MULTIPLE = .true.
      ShippingAddressData_jcell_MULTIPLE = 'SHIPPINGADDRESSES'
    end if
    jresult = ShippingAddressData_jcell_MULTIPLE
  end function

  subroutine ShippingAddressData_jsetstatic_MULTIPLE(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_MULTIPLE = .true.
    ShippingAddressData_jcell_MULTIPLE = jvalue
  end subroutine

  function ShippingAddressData_jstatic_SHIPPINGADDRESSES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_SHIPPINGADDRESSES) then
      ShippingAddressData_jset_SHIPPINGADDRESSES = .true.
      ShippingAddressData_jcell_SHIPPINGADDRESSES = 'SHIPPINGADDRESSES'
    end if
    jresult = ShippingAddressData_jcell_SHIPPINGADDRESSES
  end function

  subroutine ShippingAddressData_jsetstatic_SHIPPINGADDRESSES(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_SHIPPINGADDRESSES = .true.
    ShippingAddressData_jcell_SHIPPINGADDRESSES = jvalue
  end subroutine

  function ShippingAddressData_jstatic_SHIPPINGADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_SHIPPINGADDRESS) then
      ShippingAddressData_jset_SHIPPINGADDRESS = .true.
      ShippingAddressData_jcell_SHIPPINGADDRESS = 'SHIPPINGADDRESS'
    end if
    jresult = ShippingAddressData_jcell_SHIPPINGADDRESS
  end function

  subroutine ShippingAddressData_jsetstatic_SHIPPINGADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_SHIPPINGADDRESS = .true.
    ShippingAddressData_jcell_SHIPPINGADDRESS = jvalue
  end subroutine

  function ShippingAddressData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_ID) then
      ShippingAddressData_jset_ID = .true.
      ShippingAddressData_jcell_ID = 'SHIPPINGADDRESS_ID'
    end if
    jresult = ShippingAddressData_jcell_ID
  end function

  subroutine ShippingAddressData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_ID = .true.
    ShippingAddressData_jcell_ID = jvalue
  end subroutine

  function ShippingAddressData_jstatic_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_ADDRESS) then
      ShippingAddressData_jset_ADDRESS = .true.
      ShippingAddressData_jcell_ADDRESS = 'SHIPPINGADDRESS_ADDRESS'
    end if
    jresult = ShippingAddressData_jcell_ADDRESS
  end function

  subroutine ShippingAddressData_jsetstatic_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_ADDRESS = .true.
    ShippingAddressData_jcell_ADDRESS = jvalue
  end subroutine

  function ShippingAddressData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_NAME) then
      ShippingAddressData_jset_NAME = .true.
      ShippingAddressData_jcell_NAME = 'SHIPPINGADDRESS_NAME'
    end if
    jresult = ShippingAddressData_jcell_NAME
  end function

  subroutine ShippingAddressData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_NAME = .true.
    ShippingAddressData_jcell_NAME = jvalue
  end subroutine

  function ShippingAddressData_jstatic_STREET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_STREET) then
      ShippingAddressData_jset_STREET = .true.
      ShippingAddressData_jcell_STREET = 'SHIPPINGADDRESS_STREET'
    end if
    jresult = ShippingAddressData_jcell_STREET
  end function

  subroutine ShippingAddressData_jsetstatic_STREET(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_STREET = .true.
    ShippingAddressData_jcell_STREET = jvalue
  end subroutine

  function ShippingAddressData_jstatic_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_CITY) then
      ShippingAddressData_jset_CITY = .true.
      ShippingAddressData_jcell_CITY = 'SHIPPINGADDRESS_CITY'
    end if
    jresult = ShippingAddressData_jcell_CITY
  end function

  subroutine ShippingAddressData_jsetstatic_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_CITY = .true.
    ShippingAddressData_jcell_CITY = jvalue
  end subroutine

  function ShippingAddressData_jstatic_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_STATE) then
      ShippingAddressData_jset_STATE = .true.
      ShippingAddressData_jcell_STATE = 'SHIPPINGADDRESS_STATE'
    end if
    jresult = ShippingAddressData_jcell_STATE
  end function

  subroutine ShippingAddressData_jsetstatic_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_STATE = .true.
    ShippingAddressData_jcell_STATE = jvalue
  end subroutine

  function ShippingAddressData_jstatic_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_CODE) then
      ShippingAddressData_jset_CODE = .true.
      ShippingAddressData_jcell_CODE = 'SHIPPINGADDRESS_CODE'
    end if
    jresult = ShippingAddressData_jcell_CODE
  end function

  subroutine ShippingAddressData_jsetstatic_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_CODE = .true.
    ShippingAddressData_jcell_CODE = jvalue
  end subroutine

  function ShippingAddressData_jstatic_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_COUNTRY) then
      ShippingAddressData_jset_COUNTRY = .true.
      ShippingAddressData_jcell_COUNTRY = 'SHIPPINGADDRESS_COUNTRY'
    end if
    jresult = ShippingAddressData_jcell_COUNTRY
  end function

  subroutine ShippingAddressData_jsetstatic_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_COUNTRY = .true.
    ShippingAddressData_jcell_COUNTRY = jvalue
  end subroutine

  function ShippingAddressData_jstatic_TAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingAddressData_jset_TAX) then
      ShippingAddressData_jset_TAX = .true.
      ShippingAddressData_jcell_TAX = 'SHIPPINGADDRESS_TAX'
    end if
    jresult = ShippingAddressData_jcell_TAX
  end function

  subroutine ShippingAddressData_jsetstatic_TAX(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingAddressData_jset_TAX = .true.
    ShippingAddressData_jcell_TAX = jvalue
  end subroutine

  recursive function ShippingAddressData_jnew_0() result(this)
    class(ShippingAddressData), pointer :: this
    allocate(this)
    this%jclass = 'ShippingAddressData'
        continue
  end function
end module ShippingAddressData_m

