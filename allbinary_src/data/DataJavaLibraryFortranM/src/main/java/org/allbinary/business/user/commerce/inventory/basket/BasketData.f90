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
! package org.allbinary.business.user.commerce.inventory.basket
module BasketData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasketData
  end type

  character(len=:), allocatable, save :: BasketData_jcell_BASKET
  logical, save :: BasketData_jset_BASKET = .false.
  character(len=:), allocatable, save :: BasketData_jcell_NAME
  logical, save :: BasketData_jset_NAME = .false.
  character(len=:), allocatable, save :: BasketData_jcell_BASKETREVIEW
  logical, save :: BasketData_jset_BASKETREVIEW = .false.
  character(len=:), allocatable, save :: BasketData_jcell_TOTALWEIGHT
  logical, save :: BasketData_jset_TOTALWEIGHT = .false.
  character(len=:), allocatable, save :: BasketData_jcell_ITEMTOTAL
  logical, save :: BasketData_jset_ITEMTOTAL = .false.
  character(len=:), allocatable, save :: BasketData_jcell_ITEMTOTALINBASKET
  logical, save :: BasketData_jset_ITEMTOTALINBASKET = .false.
  character(len=:), allocatable, save :: BasketData_jcell_SUBTOTAL
  logical, save :: BasketData_jset_SUBTOTAL = .false.
  character(len=:), allocatable, save :: BasketData_jcell_ISEMPTY
  logical, save :: BasketData_jset_ISEMPTY = .false.
  character(len=:), allocatable, save :: BasketData_jcell_INSERT
  logical, save :: BasketData_jset_INSERT = .false.
  character(len=:), allocatable, save :: BasketData_jcell_DELETE
  logical, save :: BasketData_jset_DELETE = .false.
  character(len=:), allocatable, save :: BasketData_jcell_ADJUST
  logical, save :: BasketData_jset_ADJUST = .false.

contains

  function BasketData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketData)
      jresult => object
    end select
  end function

  function BasketData_jstatic_BASKET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_BASKET) then
      BasketData_jset_BASKET = .true.
      BasketData_jcell_BASKET = 'BASKET'
    end if
    jresult = BasketData_jcell_BASKET
  end function

  subroutine BasketData_jsetstatic_BASKET(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_BASKET = .true.
    BasketData_jcell_BASKET = jvalue
  end subroutine

  function BasketData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_NAME) then
      BasketData_jset_NAME = .true.
      BasketData_jcell_NAME = 'NAME'
    end if
    jresult = BasketData_jcell_NAME
  end function

  subroutine BasketData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_NAME = .true.
    BasketData_jcell_NAME = jvalue
  end subroutine

  function BasketData_jstatic_BASKETREVIEW() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_BASKETREVIEW) then
      BasketData_jset_BASKETREVIEW = .true.
      BasketData_jcell_BASKETREVIEW = 'BASKET_REVIEW'
    end if
    jresult = BasketData_jcell_BASKETREVIEW
  end function

  subroutine BasketData_jsetstatic_BASKETREVIEW(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_BASKETREVIEW = .true.
    BasketData_jcell_BASKETREVIEW = jvalue
  end subroutine

  function BasketData_jstatic_TOTALWEIGHT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_TOTALWEIGHT) then
      BasketData_jset_TOTALWEIGHT = .true.
      BasketData_jcell_TOTALWEIGHT = 'BASKET_TOTALWEIGTH'
    end if
    jresult = BasketData_jcell_TOTALWEIGHT
  end function

  subroutine BasketData_jsetstatic_TOTALWEIGHT(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_TOTALWEIGHT = .true.
    BasketData_jcell_TOTALWEIGHT = jvalue
  end subroutine

  function BasketData_jstatic_ITEMTOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_ITEMTOTAL) then
      BasketData_jset_ITEMTOTAL = .true.
      BasketData_jcell_ITEMTOTAL = 'BASKET_ITEMTOTAL'
    end if
    jresult = BasketData_jcell_ITEMTOTAL
  end function

  subroutine BasketData_jsetstatic_ITEMTOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_ITEMTOTAL = .true.
    BasketData_jcell_ITEMTOTAL = jvalue
  end subroutine

  function BasketData_jstatic_ITEMTOTALINBASKET() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_ITEMTOTALINBASKET) then
      BasketData_jset_ITEMTOTALINBASKET = .true.
      BasketData_jcell_ITEMTOTALINBASKET = 'BASKET_ITEMTOTALINBASKET'
    end if
    jresult = BasketData_jcell_ITEMTOTALINBASKET
  end function

  subroutine BasketData_jsetstatic_ITEMTOTALINBASKET(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_ITEMTOTALINBASKET = .true.
    BasketData_jcell_ITEMTOTALINBASKET = jvalue
  end subroutine

  function BasketData_jstatic_SUBTOTAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_SUBTOTAL) then
      BasketData_jset_SUBTOTAL = .true.
      BasketData_jcell_SUBTOTAL = 'BASKET_SUBTOTAL'
    end if
    jresult = BasketData_jcell_SUBTOTAL
  end function

  subroutine BasketData_jsetstatic_SUBTOTAL(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_SUBTOTAL = .true.
    BasketData_jcell_SUBTOTAL = jvalue
  end subroutine

  function BasketData_jstatic_ISEMPTY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_ISEMPTY) then
      BasketData_jset_ISEMPTY = .true.
      BasketData_jcell_ISEMPTY = 'BASKET_ISEMPTY'
    end if
    jresult = BasketData_jcell_ISEMPTY
  end function

  subroutine BasketData_jsetstatic_ISEMPTY(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_ISEMPTY = .true.
    BasketData_jcell_ISEMPTY = jvalue
  end subroutine

  function BasketData_jstatic_INSERT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_INSERT) then
      BasketData_jset_INSERT = .true.
      BasketData_jcell_INSERT = 'BASKET_INSERT'
    end if
    jresult = BasketData_jcell_INSERT
  end function

  subroutine BasketData_jsetstatic_INSERT(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_INSERT = .true.
    BasketData_jcell_INSERT = jvalue
  end subroutine

  function BasketData_jstatic_DELETE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_DELETE) then
      BasketData_jset_DELETE = .true.
      BasketData_jcell_DELETE = 'BASKET_DELETE'
    end if
    jresult = BasketData_jcell_DELETE
  end function

  subroutine BasketData_jsetstatic_DELETE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_DELETE = .true.
    BasketData_jcell_DELETE = jvalue
  end subroutine

  function BasketData_jstatic_ADJUST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasketData_jset_ADJUST) then
      BasketData_jset_ADJUST = .true.
      BasketData_jcell_ADJUST = 'BASKET_ADJUST'
    end if
    jresult = BasketData_jcell_ADJUST
  end function

  subroutine BasketData_jsetstatic_ADJUST(jvalue)
    character(len=*), intent(in) :: jvalue
    BasketData_jset_ADJUST = .true.
    BasketData_jcell_ADJUST = jvalue
  end subroutine

  recursive function BasketData_jnew_0() result(this)
    class(BasketData), pointer :: this
    allocate(this)
    this%jclass = 'BasketData'
        continue
  end function
end module BasketData_m

