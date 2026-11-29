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
module ShippingMethodsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: ShippingMethodsData
  end type

  character(len=:), allocatable, save :: ShippingMethodsData_jcell_SHIPPINGMETHODSORDERSUMMARIES
  logical, save :: ShippingMethodsData_jset_SHIPPINGMETHODSORDERSUMMARIES = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_SHIPPINGMETHODORDERSUMMARY
  logical, save :: ShippingMethodsData_jset_SHIPPINGMETHODORDERSUMMARY = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_SHIPPINGMETHODS
  logical, save :: ShippingMethodsData_jset_SHIPPINGMETHODS = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_NAME
  logical, save :: ShippingMethodsData_jset_NAME = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_SHIPPINGCOST
  logical, save :: ShippingMethodsData_jset_SHIPPINGCOST = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_TAXRATE
  logical, save :: ShippingMethodsData_jset_TAXRATE = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_SUBTOTAL
  logical, save :: ShippingMethodsData_jset_SUBTOTAL = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_TAX
  logical, save :: ShippingMethodsData_jset_TAX = .false.
  character(len=:), allocatable, save :: ShippingMethodsData_jcell_TOTAL
  logical, save :: ShippingMethodsData_jset_TOTAL = .false.

contains

  function ShippingMethodsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethodsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethodsData)
      jresult => object
    end select
  end function

  function ShippingMethodsData_jstatic_SHIPPINGMETHODSORDERSUMMARIES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_SHIPPINGMETHODSORDERSUMMARIES) then
      ShippingMethodsData_jset_SHIPPINGMETHODSORDERSUMMARIES = .true.
      ShippingMethodsData_jcell_SHIPPINGMETHODSORDERSUMMARIES = 'SHIPPINGMETHODS_ORDERSUMMARIES'
    end if
    jresult = ShippingMethodsData_jcell_SHIPPINGMETHODSORDERSUMMARIES
  end function

  subroutine ShippingMethodsData_jsetstatic_SHIPPINGMETHODSORDERSUMMARIES(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_SHIPPINGMETHODSORDERSUMMARIES = .true.
    ShippingMethodsData_jcell_SHIPPINGMETHODSORDERSUMMARIES = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_SHIPPINGMETHODORDERSUMMARY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_SHIPPINGMETHODORDERSUMMARY) then
      ShippingMethodsData_jset_SHIPPINGMETHODORDERSUMMARY = .true.
      ShippingMethodsData_jcell_SHIPPINGMETHODORDERSUMMARY = 'SHIPPINGMETHOD_ORDERSUMMARY'
    end if
    jresult = ShippingMethodsData_jcell_SHIPPINGMETHODORDERSUMMARY
  end function

  subroutine ShippingMethodsData_jsetstatic_SHIPPINGMETHODORDERSUMMARY(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_SHIPPINGMETHODORDERSUMMARY = .true.
    ShippingMethodsData_jcell_SHIPPINGMETHODORDERSUMMARY = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_SHIPPINGMETHODS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_SHIPPINGMETHODS) then
      ShippingMethodsData_jset_SHIPPINGMETHODS = .true.
      ShippingMethodsData_jcell_SHIPPINGMETHODS = 'SHIPPINGMETHODS'
    end if
    jresult = ShippingMethodsData_jcell_SHIPPINGMETHODS
  end function

  subroutine ShippingMethodsData_jsetstatic_SHIPPINGMETHODS(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_SHIPPINGMETHODS = .true.
    ShippingMethodsData_jcell_SHIPPINGMETHODS = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_NAME) then
      ShippingMethodsData_jset_NAME = .true.
      ShippingMethodsData_jcell_NAME = 'SHIPPINGMETHODS_NAME'
    end if
    jresult = ShippingMethodsData_jcell_NAME
  end function

  subroutine ShippingMethodsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_NAME = .true.
    ShippingMethodsData_jcell_NAME = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_SHIPPINGCOST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_SHIPPINGCOST) then
      ShippingMethodsData_jset_SHIPPINGCOST = .true.
      ShippingMethodsData_jcell_SHIPPINGCOST = 'SHIPPINGMETHOD_SHIPPINGCOST'
    end if
    jresult = ShippingMethodsData_jcell_SHIPPINGCOST
  end function

  subroutine ShippingMethodsData_jsetstatic_SHIPPINGCOST(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_SHIPPINGCOST = .true.
    ShippingMethodsData_jcell_SHIPPINGCOST = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_TAXRATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_TAXRATE) then
      ShippingMethodsData_jset_TAXRATE = .true.
      ShippingMethodsData_jcell_TAXRATE = 'SHIPPINGMETHOD_TAXRATE'
    end if
    jresult = ShippingMethodsData_jcell_TAXRATE
  end function

  subroutine ShippingMethodsData_jsetstatic_TAXRATE(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_TAXRATE = .true.
    ShippingMethodsData_jcell_TAXRATE = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_SUBTOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_SUBTOTAL) then
      ShippingMethodsData_jset_SUBTOTAL = .true.
      ShippingMethodsData_jcell_SUBTOTAL = 'SHIPPINGMETHOD_SUBTOTAL'
    end if
    jresult = ShippingMethodsData_jcell_SUBTOTAL
  end function

  subroutine ShippingMethodsData_jsetstatic_SUBTOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_SUBTOTAL = .true.
    ShippingMethodsData_jcell_SUBTOTAL = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_TAX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_TAX) then
      ShippingMethodsData_jset_TAX = .true.
      ShippingMethodsData_jcell_TAX = 'SHIPPINGMETHOD_TAX'
    end if
    jresult = ShippingMethodsData_jcell_TAX
  end function

  subroutine ShippingMethodsData_jsetstatic_TAX(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_TAX = .true.
    ShippingMethodsData_jcell_TAX = jvalue
  end subroutine

  function ShippingMethodsData_jstatic_TOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsData_jset_TOTAL) then
      ShippingMethodsData_jset_TOTAL = .true.
      ShippingMethodsData_jcell_TOTAL = 'SHIPPINGMETHOD_TOTAL'
    end if
    jresult = ShippingMethodsData_jcell_TOTAL
  end function

  subroutine ShippingMethodsData_jsetstatic_TOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsData_jset_TOTAL = .true.
    ShippingMethodsData_jcell_TOTAL = jvalue
  end subroutine

  function ShippingMethodsData_jnew_0() result(this)
    class(ShippingMethodsData), pointer :: this
    allocate(this)
    this%jclass = 'ShippingMethodsData'
  end function
end module ShippingMethodsData_m

