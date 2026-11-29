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
module BillingAddressData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BillingAddressData
  end type

  integer(4), save :: BillingAddressData_jcell_MAX
  logical, save :: BillingAddressData_jset_MAX = .false.
  integer(4), save :: BillingAddressData_jcell_MIN
  logical, save :: BillingAddressData_jset_MIN = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_MULTIPLE
  logical, save :: BillingAddressData_jset_MULTIPLE = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_STATES
  logical, save :: BillingAddressData_jset_STATES = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_SETTOSHIPPINGADDRESS
  logical, save :: BillingAddressData_jset_SETTOSHIPPINGADDRESS = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_SELECT
  logical, save :: BillingAddressData_jset_SELECT = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_SETTOSHIPPINGADDRESSNAME
  logical, save :: BillingAddressData_jset_SETTOSHIPPINGADDRESSNAME = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_BILLINGADDRESSES
  logical, save :: BillingAddressData_jset_BILLINGADDRESSES = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_BILLINGADDRESS
  logical, save :: BillingAddressData_jset_BILLINGADDRESS = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_ID
  logical, save :: BillingAddressData_jset_ID = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_ADDRESS
  logical, save :: BillingAddressData_jset_ADDRESS = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_NAME
  logical, save :: BillingAddressData_jset_NAME = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_STREET
  logical, save :: BillingAddressData_jset_STREET = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_CITY
  logical, save :: BillingAddressData_jset_CITY = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_STATE
  logical, save :: BillingAddressData_jset_STATE = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_CODE
  logical, save :: BillingAddressData_jset_CODE = .false.
  character(len=:), allocatable, save :: BillingAddressData_jcell_COUNTRY
  logical, save :: BillingAddressData_jset_COUNTRY = .false.

contains

  function BillingAddressData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BillingAddressData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BillingAddressData)
      jresult => object
    end select
  end function

  function BillingAddressData_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. BillingAddressData_jset_MAX) then
      BillingAddressData_jset_MAX = .true.
      BillingAddressData_jcell_MAX = 255
    end if
    jresult = BillingAddressData_jcell_MAX
  end function

  subroutine BillingAddressData_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    BillingAddressData_jset_MAX = .true.
    BillingAddressData_jcell_MAX = jvalue
  end subroutine

  function BillingAddressData_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. BillingAddressData_jset_MIN) then
      BillingAddressData_jset_MIN = .true.
      BillingAddressData_jcell_MIN = 0
    end if
    jresult = BillingAddressData_jcell_MIN
  end function

  subroutine BillingAddressData_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    BillingAddressData_jset_MIN = .true.
    BillingAddressData_jcell_MIN = jvalue
  end subroutine

  function BillingAddressData_jstatic_MULTIPLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_MULTIPLE) then
      BillingAddressData_jset_MULTIPLE = .true.
      BillingAddressData_jcell_MULTIPLE = 'BILLINGADDRESSES'
    end if
    jresult = BillingAddressData_jcell_MULTIPLE
  end function

  subroutine BillingAddressData_jsetstatic_MULTIPLE(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_MULTIPLE = .true.
    BillingAddressData_jcell_MULTIPLE = jvalue
  end subroutine

  function BillingAddressData_jstatic_STATES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_STATES) then
      BillingAddressData_jset_STATES = .true.
      BillingAddressData_jcell_STATES = 'BILLINGADDRESS_STATES'
    end if
    jresult = BillingAddressData_jcell_STATES
  end function

  subroutine BillingAddressData_jsetstatic_STATES(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_STATES = .true.
    BillingAddressData_jcell_STATES = jvalue
  end subroutine

  function BillingAddressData_jstatic_SETTOSHIPPINGADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_SETTOSHIPPINGADDRESS) then
      BillingAddressData_jset_SETTOSHIPPINGADDRESS = .true.
      BillingAddressData_jcell_SETTOSHIPPINGADDRESS = 'Set To Shipping Address'
    end if
    jresult = BillingAddressData_jcell_SETTOSHIPPINGADDRESS
  end function

  subroutine BillingAddressData_jsetstatic_SETTOSHIPPINGADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_SETTOSHIPPINGADDRESS = .true.
    BillingAddressData_jcell_SETTOSHIPPINGADDRESS = jvalue
  end subroutine

  function BillingAddressData_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_SELECT) then
      BillingAddressData_jset_SELECT = .true.
      BillingAddressData_jcell_SELECT = 'Select Billing Address'
    end if
    jresult = BillingAddressData_jcell_SELECT
  end function

  subroutine BillingAddressData_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_SELECT = .true.
    BillingAddressData_jcell_SELECT = jvalue
  end subroutine

  function BillingAddressData_jstatic_SETTOSHIPPINGADDRESSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_SETTOSHIPPINGADDRESSNAME) then
      BillingAddressData_jset_SETTOSHIPPINGADDRESSNAME = .true.
      BillingAddressData_jcell_SETTOSHIPPINGADDRESSNAME = 'SETTOSHIPPINGADDRESS'
    end if
    jresult = BillingAddressData_jcell_SETTOSHIPPINGADDRESSNAME
  end function

  subroutine BillingAddressData_jsetstatic_SETTOSHIPPINGADDRESSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_SETTOSHIPPINGADDRESSNAME = .true.
    BillingAddressData_jcell_SETTOSHIPPINGADDRESSNAME = jvalue
  end subroutine

  function BillingAddressData_jstatic_BILLINGADDRESSES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_BILLINGADDRESSES) then
      BillingAddressData_jset_BILLINGADDRESSES = .true.
      BillingAddressData_jcell_BILLINGADDRESSES = 'BILLINGADDRESSES'
    end if
    jresult = BillingAddressData_jcell_BILLINGADDRESSES
  end function

  subroutine BillingAddressData_jsetstatic_BILLINGADDRESSES(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_BILLINGADDRESSES = .true.
    BillingAddressData_jcell_BILLINGADDRESSES = jvalue
  end subroutine

  function BillingAddressData_jstatic_BILLINGADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_BILLINGADDRESS) then
      BillingAddressData_jset_BILLINGADDRESS = .true.
      BillingAddressData_jcell_BILLINGADDRESS = 'BILLINGADDRESS'
    end if
    jresult = BillingAddressData_jcell_BILLINGADDRESS
  end function

  subroutine BillingAddressData_jsetstatic_BILLINGADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_BILLINGADDRESS = .true.
    BillingAddressData_jcell_BILLINGADDRESS = jvalue
  end subroutine

  function BillingAddressData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_ID) then
      BillingAddressData_jset_ID = .true.
      BillingAddressData_jcell_ID = 'BILLINGADDRESS_ID'
    end if
    jresult = BillingAddressData_jcell_ID
  end function

  subroutine BillingAddressData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_ID = .true.
    BillingAddressData_jcell_ID = jvalue
  end subroutine

  function BillingAddressData_jstatic_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_ADDRESS) then
      BillingAddressData_jset_ADDRESS = .true.
      BillingAddressData_jcell_ADDRESS = 'BILLINGADDRESS_ADDRESS'
    end if
    jresult = BillingAddressData_jcell_ADDRESS
  end function

  subroutine BillingAddressData_jsetstatic_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_ADDRESS = .true.
    BillingAddressData_jcell_ADDRESS = jvalue
  end subroutine

  function BillingAddressData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_NAME) then
      BillingAddressData_jset_NAME = .true.
      BillingAddressData_jcell_NAME = 'BILLINGADDRESS_NAME'
    end if
    jresult = BillingAddressData_jcell_NAME
  end function

  subroutine BillingAddressData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_NAME = .true.
    BillingAddressData_jcell_NAME = jvalue
  end subroutine

  function BillingAddressData_jstatic_STREET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_STREET) then
      BillingAddressData_jset_STREET = .true.
      BillingAddressData_jcell_STREET = 'BILLINGADDRESS_STREET'
    end if
    jresult = BillingAddressData_jcell_STREET
  end function

  subroutine BillingAddressData_jsetstatic_STREET(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_STREET = .true.
    BillingAddressData_jcell_STREET = jvalue
  end subroutine

  function BillingAddressData_jstatic_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_CITY) then
      BillingAddressData_jset_CITY = .true.
      BillingAddressData_jcell_CITY = 'BILLINGADDRESS_CITY'
    end if
    jresult = BillingAddressData_jcell_CITY
  end function

  subroutine BillingAddressData_jsetstatic_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_CITY = .true.
    BillingAddressData_jcell_CITY = jvalue
  end subroutine

  function BillingAddressData_jstatic_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_STATE) then
      BillingAddressData_jset_STATE = .true.
      BillingAddressData_jcell_STATE = 'BILLINGADDRESS_STATE'
    end if
    jresult = BillingAddressData_jcell_STATE
  end function

  subroutine BillingAddressData_jsetstatic_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_STATE = .true.
    BillingAddressData_jcell_STATE = jvalue
  end subroutine

  function BillingAddressData_jstatic_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_CODE) then
      BillingAddressData_jset_CODE = .true.
      BillingAddressData_jcell_CODE = 'BILLINGADDRESS_CODE'
    end if
    jresult = BillingAddressData_jcell_CODE
  end function

  subroutine BillingAddressData_jsetstatic_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_CODE = .true.
    BillingAddressData_jcell_CODE = jvalue
  end subroutine

  function BillingAddressData_jstatic_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BillingAddressData_jset_COUNTRY) then
      BillingAddressData_jset_COUNTRY = .true.
      BillingAddressData_jcell_COUNTRY = 'BILLINGADDRESS_COUNTRY'
    end if
    jresult = BillingAddressData_jcell_COUNTRY
  end function

  subroutine BillingAddressData_jsetstatic_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    BillingAddressData_jset_COUNTRY = .true.
    BillingAddressData_jcell_COUNTRY = jvalue
  end subroutine

  recursive function BillingAddressData_jnew_0() result(this)
    class(BillingAddressData), pointer :: this
    allocate(this)
    this%jclass = 'BillingAddressData'
        continue
  end function
end module BillingAddressData_m

