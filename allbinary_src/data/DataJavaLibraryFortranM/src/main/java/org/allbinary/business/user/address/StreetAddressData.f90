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
module StreetAddressData_m
  use JR_m
  implicit none

  type, extends(JObject) :: StreetAddressData
  end type

  integer(4), save :: StreetAddressData_jcell_MAX
  logical, save :: StreetAddressData_jset_MAX = .false.
  integer(4), save :: StreetAddressData_jcell_MIN
  logical, save :: StreetAddressData_jset_MIN = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_FORM
  logical, save :: StreetAddressData_jset_FORM = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_STATES
  logical, save :: StreetAddressData_jset_STATES = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_NUMBEROFADDRESSES
  logical, save :: StreetAddressData_jset_NUMBEROFADDRESSES = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_ID
  logical, save :: StreetAddressData_jset_ID = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_DEFAULT
  logical, save :: StreetAddressData_jset_DEFAULT = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_ADDRESS
  logical, save :: StreetAddressData_jset_ADDRESS = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_NAME
  logical, save :: StreetAddressData_jset_NAME = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_STREET
  logical, save :: StreetAddressData_jset_STREET = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_CITY
  logical, save :: StreetAddressData_jset_CITY = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_STATE
  logical, save :: StreetAddressData_jset_STATE = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_CODE
  logical, save :: StreetAddressData_jset_CODE = .false.
  character(len=:), allocatable, save :: StreetAddressData_jcell_COUNTRY
  logical, save :: StreetAddressData_jset_COUNTRY = .false.

contains

  function StreetAddressData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StreetAddressData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StreetAddressData)
      jresult => object
    end select
  end function

  function StreetAddressData_jstatic_MAX() result(jresult)
    integer(4) :: jresult
    if (.not. StreetAddressData_jset_MAX) then
      StreetAddressData_jset_MAX = .true.
      StreetAddressData_jcell_MAX = 255
    end if
    jresult = StreetAddressData_jcell_MAX
  end function

  subroutine StreetAddressData_jsetstatic_MAX(jvalue)
    integer(4), value :: jvalue
    StreetAddressData_jset_MAX = .true.
    StreetAddressData_jcell_MAX = jvalue
  end subroutine

  function StreetAddressData_jstatic_MIN() result(jresult)
    integer(4) :: jresult
    if (.not. StreetAddressData_jset_MIN) then
      StreetAddressData_jset_MIN = .true.
      StreetAddressData_jcell_MIN = 0
    end if
    jresult = StreetAddressData_jcell_MIN
  end function

  subroutine StreetAddressData_jsetstatic_MIN(jvalue)
    integer(4), value :: jvalue
    StreetAddressData_jset_MIN = .true.
    StreetAddressData_jcell_MIN = jvalue
  end subroutine

  function StreetAddressData_jstatic_FORM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_FORM) then
      StreetAddressData_jset_FORM = .true.
      StreetAddressData_jcell_FORM = 'FORM'
    end if
    jresult = StreetAddressData_jcell_FORM
  end function

  subroutine StreetAddressData_jsetstatic_FORM(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_FORM = .true.
    StreetAddressData_jcell_FORM = jvalue
  end subroutine

  function StreetAddressData_jstatic_STATES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_STATES) then
      StreetAddressData_jset_STATES = .true.
      StreetAddressData_jcell_STATES = 'STATES'
    end if
    jresult = StreetAddressData_jcell_STATES
  end function

  subroutine StreetAddressData_jsetstatic_STATES(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_STATES = .true.
    StreetAddressData_jcell_STATES = jvalue
  end subroutine

  function StreetAddressData_jstatic_NUMBEROFADDRESSES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_NUMBEROFADDRESSES) then
      StreetAddressData_jset_NUMBEROFADDRESSES = .true.
      StreetAddressData_jcell_NUMBEROFADDRESSES = 'STREETADDRESS_NUMBEROFADDRESSES'
    end if
    jresult = StreetAddressData_jcell_NUMBEROFADDRESSES
  end function

  subroutine StreetAddressData_jsetstatic_NUMBEROFADDRESSES(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_NUMBEROFADDRESSES = .true.
    StreetAddressData_jcell_NUMBEROFADDRESSES = jvalue
  end subroutine

  function StreetAddressData_jstatic_ID() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_ID) then
      StreetAddressData_jset_ID = .true.
      StreetAddressData_jcell_ID = 'STREETADDRESS_ID'
    end if
    jresult = StreetAddressData_jcell_ID
  end function

  subroutine StreetAddressData_jsetstatic_ID(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_ID = .true.
    StreetAddressData_jcell_ID = jvalue
  end subroutine

  function StreetAddressData_jstatic_DEFAULT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_DEFAULT) then
      StreetAddressData_jset_DEFAULT = .true.
      StreetAddressData_jcell_DEFAULT = 'STREETADDRESS_DEFAULT_ADDRESS'
    end if
    jresult = StreetAddressData_jcell_DEFAULT
  end function

  subroutine StreetAddressData_jsetstatic_DEFAULT(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_DEFAULT = .true.
    StreetAddressData_jcell_DEFAULT = jvalue
  end subroutine

  function StreetAddressData_jstatic_ADDRESS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_ADDRESS) then
      StreetAddressData_jset_ADDRESS = .true.
      StreetAddressData_jcell_ADDRESS = 'STREETADDRESS_ADDRESS'
    end if
    jresult = StreetAddressData_jcell_ADDRESS
  end function

  subroutine StreetAddressData_jsetstatic_ADDRESS(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_ADDRESS = .true.
    StreetAddressData_jcell_ADDRESS = jvalue
  end subroutine

  function StreetAddressData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_NAME) then
      StreetAddressData_jset_NAME = .true.
      StreetAddressData_jcell_NAME = 'STREETADDRESS_NAME'
    end if
    jresult = StreetAddressData_jcell_NAME
  end function

  subroutine StreetAddressData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_NAME = .true.
    StreetAddressData_jcell_NAME = jvalue
  end subroutine

  function StreetAddressData_jstatic_STREET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_STREET) then
      StreetAddressData_jset_STREET = .true.
      StreetAddressData_jcell_STREET = 'STREETADDRESS_STREET'
    end if
    jresult = StreetAddressData_jcell_STREET
  end function

  subroutine StreetAddressData_jsetstatic_STREET(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_STREET = .true.
    StreetAddressData_jcell_STREET = jvalue
  end subroutine

  function StreetAddressData_jstatic_CITY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_CITY) then
      StreetAddressData_jset_CITY = .true.
      StreetAddressData_jcell_CITY = 'STREETADDRESS_CITY'
    end if
    jresult = StreetAddressData_jcell_CITY
  end function

  subroutine StreetAddressData_jsetstatic_CITY(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_CITY = .true.
    StreetAddressData_jcell_CITY = jvalue
  end subroutine

  function StreetAddressData_jstatic_STATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_STATE) then
      StreetAddressData_jset_STATE = .true.
      StreetAddressData_jcell_STATE = 'STREETADDRESS_STATE'
    end if
    jresult = StreetAddressData_jcell_STATE
  end function

  subroutine StreetAddressData_jsetstatic_STATE(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_STATE = .true.
    StreetAddressData_jcell_STATE = jvalue
  end subroutine

  function StreetAddressData_jstatic_CODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_CODE) then
      StreetAddressData_jset_CODE = .true.
      StreetAddressData_jcell_CODE = 'STREETADDRESS_CODE'
    end if
    jresult = StreetAddressData_jcell_CODE
  end function

  subroutine StreetAddressData_jsetstatic_CODE(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_CODE = .true.
    StreetAddressData_jcell_CODE = jvalue
  end subroutine

  function StreetAddressData_jstatic_COUNTRY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StreetAddressData_jset_COUNTRY) then
      StreetAddressData_jset_COUNTRY = .true.
      StreetAddressData_jcell_COUNTRY = 'STREETADDRESS_COUNTRY'
    end if
    jresult = StreetAddressData_jcell_COUNTRY
  end function

  subroutine StreetAddressData_jsetstatic_COUNTRY(jvalue)
    character(len=*), intent(in) :: jvalue
    StreetAddressData_jset_COUNTRY = .true.
    StreetAddressData_jcell_COUNTRY = jvalue
  end subroutine

  recursive function StreetAddressData_jnew_0() result(this)
    class(StreetAddressData), pointer :: this
    allocate(this)
    this%jclass = 'StreetAddressData'
        continue
  end function
end module StreetAddressData_m

