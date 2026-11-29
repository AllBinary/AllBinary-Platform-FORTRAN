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
! package org.allbinary.logic.visual.transform.info
module BasicViewData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicViewData
    character(len=:), allocatable :: f_GENERICDIR
    character(len=:), allocatable :: f_USERDIR
    character(len=:), allocatable :: f_ADDRESSDIR
    character(len=:), allocatable :: f_BILLINGADDRESSDIR
    character(len=:), allocatable :: f_SHIPPINGADDRESSDIR
    character(len=:), allocatable :: f_COMMERCEDIR
    character(len=:), allocatable :: f_INVENTORYDIR
    character(len=:), allocatable :: f_BASKETDIR
    character(len=:), allocatable :: f_ITEMDIR
    character(len=:), allocatable :: f_MONEYDIR
    character(len=:), allocatable :: f_SHIPPINGDIR
    character(len=:), allocatable :: f_ORDERDIR
    character(len=:), allocatable :: f_ORDEREMAILDIR
    character(len=:), allocatable :: f_ORDERHISTORYDIR
    character(len=:), allocatable :: f_ORDERREVIEWDIR
    character(len=:), allocatable :: f_PAYMENTDIR
    character(len=:), allocatable :: f_GENERATIONDIR
    character(len=:), allocatable :: f_PRODUCTSDIR
    character(len=:), allocatable :: f_IGNOREXMLXSL
    character(len=:), allocatable :: f_REVIEWORDERVIEWXSL
    character(len=:), allocatable :: f_ORDERVIEWXSL
    character(len=:), allocatable :: f_INVENTORYXSL
    character(len=:), allocatable :: f_BASKETXSL
    character(len=:), allocatable :: f_CHECKOUTBASKETXSL
    character(len=:), allocatable :: f_MINIBASKETXSL
    character(len=:), allocatable :: f_BILLINGADDRESSCHANGEFORMXSL
    character(len=:), allocatable :: f_BILLINGADDRESSINPUTFORMXSL
    character(len=:), allocatable :: f_BILLINGADDRESSVIEWXSL
    character(len=:), allocatable :: f_SHIPPINGADDRESSCHANGEFORMXSL
    character(len=:), allocatable :: f_SHIPPINGADDRESSINPUTFORMXSL
    character(len=:), allocatable :: f_SHIPPINGADDRESSVIEWXSL
    character(len=:), allocatable :: f_NEWTAXADDRESSXSL
    character(len=:), allocatable :: f_EDITTAXADDRESSXSL
    character(len=:), allocatable :: f_SHIPPINGMETHODSXSL
    character(len=:), allocatable :: f_ORDERCUSTOMEREMAILVIEWXSL
    character(len=:), allocatable :: f_ORDERMANAGEREMAILVIEWXSL
    character(len=:), allocatable :: f_EDITCUSTOMERXSL
    character(len=:), allocatable :: f_ORDERHISTORYXSL
    character(len=:), allocatable :: f_PAYMENTVIEWXSL
    character(len=:), allocatable :: f_SUMMARYXSL
    character(len=:), allocatable :: f_PAYMENTGATEWAYOPTIONSXSL
    character(len=:), allocatable :: f_MAKEPAYMENTVIEWXSL
  end type

  class(BasicViewData), pointer, save :: BasicViewData_jcell_instance => null()
  logical, save :: BasicViewData_jset_instance = .false.

contains

  function BasicViewData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicViewData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicViewData)
      jresult => object
    end select
  end function

  function BasicViewData_jstatic_instance() result(jresult)
    class(BasicViewData), pointer :: jresult
    if (.not. BasicViewData_jset_instance) then
      BasicViewData_jset_instance = .true.
      BasicViewData_jcell_instance => BasicViewData_jnew_0()
    end if
    jresult => BasicViewData_jcell_instance
  end function

  subroutine BasicViewData_jsetstatic_instance(jvalue)
    class(BasicViewData), target, optional :: jvalue
    BasicViewData_jset_instance = .true.
    if (present(jvalue)) then
      BasicViewData_jcell_instance => jvalue
    else
      BasicViewData_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicViewData_jnew_0() result(this)
    class(BasicViewData), pointer :: this
    allocate(this)
    this%jclass = 'BasicViewData'
    this%f_GENERICDIR = ''
    this%f_USERDIR = ''
    this%f_ADDRESSDIR = ''
    this%f_BILLINGADDRESSDIR = ''
    this%f_SHIPPINGADDRESSDIR = ''
    this%f_COMMERCEDIR = ''
    this%f_INVENTORYDIR = ''
    this%f_BASKETDIR = ''
    this%f_ITEMDIR = ''
    this%f_MONEYDIR = ''
    this%f_SHIPPINGDIR = ''
    this%f_ORDERDIR = ''
    this%f_ORDEREMAILDIR = ''
    this%f_ORDERHISTORYDIR = ''
    this%f_ORDERREVIEWDIR = ''
    this%f_PAYMENTDIR = ''
    this%f_GENERATIONDIR = ''
    this%f_PRODUCTSDIR = ''
    this%f_IGNOREXMLXSL = ''
    this%f_REVIEWORDERVIEWXSL = ''
    this%f_ORDERVIEWXSL = ''
    this%f_INVENTORYXSL = ''
    this%f_BASKETXSL = ''
    this%f_CHECKOUTBASKETXSL = ''
    this%f_MINIBASKETXSL = ''
    this%f_BILLINGADDRESSCHANGEFORMXSL = ''
    this%f_BILLINGADDRESSINPUTFORMXSL = ''
    this%f_BILLINGADDRESSVIEWXSL = ''
    this%f_SHIPPINGADDRESSCHANGEFORMXSL = ''
    this%f_SHIPPINGADDRESSINPUTFORMXSL = ''
    this%f_SHIPPINGADDRESSVIEWXSL = ''
    this%f_NEWTAXADDRESSXSL = ''
    this%f_EDITTAXADDRESSXSL = ''
    this%f_SHIPPINGMETHODSXSL = ''
    this%f_ORDERCUSTOMEREMAILVIEWXSL = ''
    this%f_ORDERMANAGEREMAILVIEWXSL = ''
    this%f_EDITCUSTOMERXSL = ''
    this%f_ORDERHISTORYXSL = ''
    this%f_PAYMENTVIEWXSL = ''
    this%f_SUMMARYXSL = ''
    this%f_PAYMENTGATEWAYOPTIONSXSL = ''
    this%f_MAKEPAYMENTVIEWXSL = ''
    this%f_GENERICDIR = 'generic/'
    this%f_USERDIR = (this%f_GENERICDIR // 'user/')
    this%f_ADDRESSDIR = (this%f_USERDIR // 'address/')
    this%f_BILLINGADDRESSDIR = (this%f_ADDRESSDIR // 'billing/')
    this%f_SHIPPINGADDRESSDIR = (this%f_ADDRESSDIR // 'shipping/')
    this%f_COMMERCEDIR = (this%f_USERDIR // 'commerce/')
    this%f_INVENTORYDIR = (this%f_COMMERCEDIR // 'inventory/')
    this%f_BASKETDIR = (this%f_INVENTORYDIR // 'basket/')
    this%f_ITEMDIR = (this%f_INVENTORYDIR // 'item/')
    this%f_MONEYDIR = (this%f_COMMERCEDIR // 'money/')
    this%f_SHIPPINGDIR = (this%f_COMMERCEDIR // 'shipping/')
    this%f_ORDERDIR = (this%f_INVENTORYDIR // 'order/')
    this%f_ORDEREMAILDIR = (this%f_ORDERDIR // 'email/')
    this%f_ORDERHISTORYDIR = (this%f_ORDERDIR // 'history/')
    this%f_ORDERREVIEWDIR = (this%f_ORDERDIR // 'review/')
    this%f_PAYMENTDIR = (this%f_MONEYDIR // 'payment/')
    this%f_GENERATIONDIR = (this%f_GENERICDIR // 'generation/')
    this%f_PRODUCTSDIR = (this%f_GENERICDIR // 'products/')
    this%f_IGNOREXMLXSL = (this%f_GENERICDIR // 'ignoreXmlView.xsl')
    this%f_REVIEWORDERVIEWXSL = (this%f_ORDERREVIEWDIR // 'reviewOrderView.xsl')
    this%f_ORDERVIEWXSL = this%f_REVIEWORDERVIEWXSL
    this%f_INVENTORYXSL = (this%f_INVENTORYDIR // 'inventory.xsl')
    this%f_BASKETXSL = (this%f_BASKETDIR // 'basket.xsl')
    this%f_CHECKOUTBASKETXSL = (this%f_BASKETDIR // 'staticBasket.xsl')
    this%f_MINIBASKETXSL = (this%f_BASKETDIR // 'miniBasket.xsl')
    this%f_BILLINGADDRESSCHANGEFORMXSL = (this%f_BILLINGADDRESSDIR // 'billingAddressChangeForm.xsl')
    this%f_BILLINGADDRESSINPUTFORMXSL = (this%f_BILLINGADDRESSDIR // 'billingAddressInputForm.xsl')
    this%f_BILLINGADDRESSVIEWXSL = (this%f_BILLINGADDRESSDIR // 'billingAddressView.xsl')
    this%f_SHIPPINGADDRESSCHANGEFORMXSL = (this%f_SHIPPINGADDRESSDIR // 'shippingAddressChangeForm.xsl')
    this%f_SHIPPINGADDRESSINPUTFORMXSL = (this%f_SHIPPINGADDRESSDIR // 'shippingAddressInputForm.xsl')
    this%f_SHIPPINGADDRESSVIEWXSL = (this%f_SHIPPINGADDRESSDIR // 'shippingAddressView.xsl')
    this%f_NEWTAXADDRESSXSL = (this%f_SHIPPINGADDRESSDIR // 'newTaxAddressView.xsl')
    this%f_EDITTAXADDRESSXSL = (this%f_SHIPPINGADDRESSDIR // 'editTaxAddressView.xsl')
    this%f_SHIPPINGMETHODSXSL = (this%f_SHIPPINGDIR // 'shippingMethods.xsl')
    this%f_ORDERCUSTOMEREMAILVIEWXSL = (this%f_ORDEREMAILDIR // 'orderCustomerEmailView.xsl')
    this%f_ORDERMANAGEREMAILVIEWXSL = (this%f_ORDEREMAILDIR // 'orderManagerEmailView.xsl')
    this%f_EDITCUSTOMERXSL = (this%f_USERDIR // 'editCustomerInputForm.xsl')
    this%f_ORDERHISTORYXSL = (this%f_ORDERHISTORYDIR // 'orderHistory.xsl')
    this%f_PAYMENTVIEWXSL = (this%f_PAYMENTDIR // 'paymentView.xsl')
    this%f_SUMMARYXSL = (this%f_ITEMDIR // 'summary/summary.xsl')
    this%f_PAYMENTGATEWAYOPTIONSXSL = (this%f_PAYMENTDIR // 'paymentGatewayOptions.xsl')
    this%f_MAKEPAYMENTVIEWXSL = ((this%f_PAYMENTDIR // 'invoice/') // 'makePayment.xsl')
        continue
  end function

  recursive function BasicViewData_jm_getInstance_0() result(jresult)
    class(BasicViewData), pointer :: jresult
        jresult => BasicViewData_jstatic_instance()
        return
  end function
end module BasicViewData_m

