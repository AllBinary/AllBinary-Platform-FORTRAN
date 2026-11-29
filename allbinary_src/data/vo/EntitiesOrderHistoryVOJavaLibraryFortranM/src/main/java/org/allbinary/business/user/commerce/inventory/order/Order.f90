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
! package org.allbinary.business.user.commerce.inventory.order
module Order_m
  use JR_m
  use Serializable_m
  use HashMap_m
  use Set_m
  use StoreFrontData_m
  use StoreFrontInterface_m
  use EntryData_m
  use BasketInterface_m
  use PaymentData_m
  use ShippingMethodData_m
  use ModDomHelper_m
  use StdUtil_m
  use StringUtil_m
  use StringValidationUtil_m
  use Document_m
  use Node_m
  use Boolean_m
  use OrderInterface_m
  use OrderHistoryData_m
  use OrderData_m
  use String_m
  implicit none

  type, extends(OrderInterface) :: Order
    class(BasketInterface), pointer :: f_basket => null()
    character(len=:), allocatable :: f_paymentMethod
    character(len=:), allocatable :: f_shippingType
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_special
    character(len=:), allocatable :: f_id
    character(len=:), allocatable :: f_userComment
    character(len=:), allocatable :: f_userCancelComment
    character(len=:), allocatable :: f_storeComment
    character(len=:), allocatable :: f_storeCancelComment
  contains
    procedure :: jm_isIdValid_0 => Order_jm_isIdValid_0
    procedure :: jm_isValid_0 => Order_jm_isValid_0
    procedure :: jm_getIdValidationInfo_0 => Order_jm_getIdValidationInfo_0
    procedure :: jm_setShippingMethod_1 => Order_jm_setShippingMethod_1
    procedure :: jm_setPaymentMethod_1 => Order_jm_setPaymentMethod_1
    procedure :: jm_setSpecial_1 => Order_jm_setSpecial_1
    procedure :: jm_setId_1 => Order_jm_setId_1
    procedure :: jm_setStoreName_1 => Order_jm_setStoreName_1
    procedure :: jm_setUserComments_1 => Order_jm_setUserComments_1
    procedure :: jm_setUserCancelComments_1 => Order_jm_setUserCancelComments_1
    procedure :: jm_setStoreComments_1 => Order_jm_setStoreComments_1
    procedure :: jm_setStoreCancelComments_1 => Order_jm_setStoreCancelComments_1
    procedure :: jm_getBasket_0 => Order_jm_getBasket_0
    procedure :: jm_getShippingMethod_0 => Order_jm_getShippingMethod_0
    procedure :: jm_getPaymentMethod_0 => Order_jm_getPaymentMethod_0
    procedure :: jm_getSpecial_0 => Order_jm_getSpecial_0
    procedure :: jm_getId_0 => Order_jm_getId_0
    procedure :: jm_getStoreName_0 => Order_jm_getStoreName_0
    procedure :: jm_getUserComments_0 => Order_jm_getUserComments_0
    procedure :: jm_getUserCancelComments_0 => Order_jm_getUserCancelComments_0
    procedure :: jm_getStoreComments_0 => Order_jm_getStoreComments_0
    procedure :: jm_getStoreCancelComments_0 => Order_jm_getStoreCancelComments_0
    procedure :: jm_reviewOrder_1 => Order_jm_reviewOrder_1
    procedure :: jm_viewOrder_1 => Order_jm_viewOrder_1
    procedure :: jm_emailOrder_3 => Order_jm_emailOrder_3
    procedure :: jm_toHashMapOrder_0 => Order_jm_toHashMapOrder_0
    procedure :: jm_toXmlNode_1 => Order_jm_toXmlNode_1
  end type


contains

  function Order_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Order), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Order)
      jresult => object
    end select
  end function

  recursive function Order_jnew_1(j_basket) result(this)
    class(BasketInterface), target, optional :: j_basket
    class(Order), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'Order'
    this%f_paymentMethod = ''
    this%f_shippingType = ''
    this%f_storeName = ''
    this%f_special = ''
    this%f_id = ''
    this%f_userComment = ''
    this%f_userCancelComment = ''
    this%f_storeComment = ''
    this%f_storeCancelComment = ''
    
    
    
    
    
    
    
    
    
    
        this%f_basket => j_basket
        this%f_id = null()
        jtemp1 => StringUtil_jm_getInstance_0()
        this%f_shippingType = jtemp1%f_EMPTY_STRING
  end function

  recursive function Order_jnew_6(j_storeName, j_basket, j_id, j_shippingType, j_special, j_paymentMethod) result(this)
    character(len=*), intent(in) :: j_storeName
    class(BasketInterface), target, optional :: j_basket
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_shippingType
    character(len=*), intent(in) :: j_special
    character(len=*), intent(in) :: j_paymentMethod
    class(Order), pointer :: this
    allocate(this)
    this%jclass = 'Order'
    this%f_paymentMethod = ''
    this%f_shippingType = ''
    this%f_storeName = ''
    this%f_special = ''
    this%f_id = ''
    this%f_userComment = ''
    this%f_userCancelComment = ''
    this%f_storeComment = ''
    this%f_storeCancelComment = ''
    
    
    
    
    
    
    
    
    
    
        this%f_storeName = j_storeName
        this%f_basket => j_basket
        this%f_id = j_id
        this%f_shippingType = j_shippingType
        this%f_special = j_special
        this%f_paymentMethod = j_paymentMethod
  end function

  recursive function Order_jm_isIdValid_0(this) result(jresult)
    class(Order), target :: this
    logical :: jresult
    character(len=:), allocatable :: jtemp2
    class(StringUtil), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(StringValidationUtil), pointer :: jtemp5
    logical :: jsc_N71115
    logical :: jsc_N71119
    logical :: jsc_N71123
        jsc_N71123 = (.not. associated(this%jm_getId_0()))
        if (.not. jsc_N71123) then
            jtemp2 = this%jm_getId_0()
            jtemp3 => StringUtil_jm_getInstance_0()
            jsc_N71123 = (JR_compareTo(jtemp2, jtemp3%f_EMPTY_STRING) == 0)
        end if
        jsc_N71119 = jsc_N71123
        if (.not. jsc_N71119) then
            jtemp4 = this%jm_getId_0()
            jsc_N71119 = (len(jtemp4) > OrderHistoryData_jstatic_MAXIDLEN())
        end if
        jsc_N71115 = jsc_N71119
        if (.not. jsc_N71115) then
            jtemp5 => StringValidationUtil_jm_getInstance_0()
            jsc_N71115 = (.not. jtemp5%jm_isNumber_1(this%jm_getId_0()))
        end if
        if (jsc_N71115) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function Order_jm_isValid_0(this) result(jresult)
    class(Order), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Order_jm_getIdValidationInfo_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_EMPTY_STRING
    class(StringUtil), pointer :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(StringValidationUtil), pointer :: jtemp9
    logical :: jsc_N71480
    logical :: jsc_N71484
    logical :: jsc_N71488
        jtemp6 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp6%f_EMPTY_STRING
        jsc_N71488 = (.not. associated(this%jm_getId_0()))
        if (.not. jsc_N71488) then
            jtemp7 = this%jm_getId_0()
            jsc_N71488 = (JR_compareTo(jtemp7, j_EMPTY_STRING) == 0)
        end if
        jsc_N71484 = jsc_N71488
        if (.not. jsc_N71484) then
            jtemp8 = this%jm_getId_0()
            jsc_N71484 = (len(jtemp8) > OrderHistoryData_jstatic_MAXIDLEN())
        end if
        jsc_N71480 = jsc_N71484
        if (.not. jsc_N71480) then
            jtemp9 => StringValidationUtil_jm_getInstance_0()
            jsc_N71480 = (.not. jtemp9%jm_isNumber_1(this%jm_getId_0()))
        end if
        if (jsc_N71480) then
            jresult = (('Please enter a valid order Id < ' // JR_intString(OrderHistoryData_jstatic_MAXIDLEN())) // ' digits in length.<br>')
            return
        end if
        jresult = j_EMPTY_STRING
        return
  end function

  recursive subroutine Order_jm_setShippingMethod_1(this, j_shippingType)
    class(Order), target :: this
    character(len=*), intent(in) :: j_shippingType
        this%f_shippingType = j_shippingType
  end subroutine

  recursive subroutine Order_jm_setPaymentMethod_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_paymentMethod = j_value
  end subroutine

  recursive subroutine Order_jm_setSpecial_1(this, j_special)
    class(Order), target :: this
    character(len=*), intent(in) :: j_special
        this%f_special = j_special
  end subroutine

  recursive subroutine Order_jm_setId_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_id = j_value
  end subroutine

  recursive subroutine Order_jm_setStoreName_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive subroutine Order_jm_setUserComments_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userComment = j_value
  end subroutine

  recursive subroutine Order_jm_setUserCancelComments_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_userCancelComment = j_value
  end subroutine

  recursive subroutine Order_jm_setStoreComments_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeComment = j_value
  end subroutine

  recursive subroutine Order_jm_setStoreCancelComments_1(this, j_value)
    class(Order), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeCancelComment = j_value
  end subroutine

  recursive function Order_jm_getBasket_0(this) result(jresult)
    class(Order), target :: this
    class(BasketInterface), pointer :: jresult
        jresult => this%f_basket
        return
  end function

  recursive function Order_jm_getShippingMethod_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_shippingType
        return
  end function

  recursive function Order_jm_getPaymentMethod_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_paymentMethod
        return
  end function

  recursive function Order_jm_getSpecial_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_special
        return
  end function

  recursive function Order_jm_getId_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_id
        return
  end function

  recursive function Order_jm_getStoreName_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive function Order_jm_getUserComments_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userComment
        return
  end function

  recursive function Order_jm_getUserCancelComments_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_userCancelComment
        return
  end function

  recursive function Order_jm_getStoreComments_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeComment
        return
  end function

  recursive function Order_jm_getStoreCancelComments_0(this) result(jresult)
    class(Order), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeCancelComment
        return
  end function

  recursive function Order_jm_reviewOrder_1(this, j_paymentMethod) result(jresult)
    class(Order), target :: this
    character(len=*), intent(in) :: j_paymentMethod
    character(len=:), allocatable :: jresult
        jresult = 'Create your own Order.reviewOrder'
        return
  end function

  recursive function Order_jm_viewOrder_1(this, j_paymentMethod) result(jresult)
    class(Order), target :: this
    character(len=*), intent(in) :: j_paymentMethod
    character(len=:), allocatable :: jresult
        jresult = 'Create your own Order.viewOrder'
        return
  end function

  recursive function Order_jm_emailOrder_3(this, j_userName, j_paymentMethod, j_storeFrontInterface) result(jresult)
    class(Order), target :: this
    character(len=*), intent(in) :: j_userName
    character(len=*), intent(in) :: j_paymentMethod
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    character(len=:), allocatable :: jresult
        jresult = 'Create your own Order.emailOrder'
        return
  end function

  recursive function Order_jm_toHashMapOrder_0(this) result(jresult)
    class(Order), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp10
    class(StoreFrontData), pointer :: jtemp11
    class(EntryData), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp10%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(PaymentData_jstatic_METHOD(), this%f_paymentMethod)
        jdiscardRef => j_hashMap%jm_put_2(ShippingMethodData_jstatic_NAME(), this%f_shippingType)
        jtemp11 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp11%f_NAME, this%f_storeName)
        jtemp12 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp12%f_SPECIAL, this%f_special)
        jdiscardRef => j_hashMap%jm_put_2(OrderData_jstatic_ID(), this%f_id)
        jdiscardRef => j_hashMap%jm_put_2(OrderData_jstatic_CUSTOMERCOMMENT(), this%f_userComment)
        jdiscardRef => j_hashMap%jm_put_2(OrderData_jstatic_CUSTOMERCANCELCOMMENT(), this%f_userCancelComment)
        jdiscardRef => j_hashMap%jm_put_2(OrderData_jstatic_STORECOMMENT(), this%f_storeComment)
        jdiscardRef => j_hashMap%jm_put_2(OrderData_jstatic_STORECANCELCOMMENT(), this%f_storeCancelComment)
        jresult => j_hashMap
        return
  end function

  recursive function Order_jm_toXmlNode_1(this, j_document) result(jresult)
    class(Order), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keySet
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(Node), pointer :: j_node
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(StringUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%jm_toHashMapOrder_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_keyArray = j_keySet%jm_toArray_0()
        j_size = size(j_keyArray, 1)
        j_node => j_document%jm_createElement_1(OrderData_jstatic_ORDER())
        j_i = 0
        do while ((j_i < j_size))
            j_name = JR_toString(j_keyArray((j_i) + 1)%v)
            j_value = JR_toString(j_hashMap%jm_get_1(j_name))
            jtemp13 => StringUtil_jm_getInstance_0()
            j_value = jtemp13%jm_getNonNull_1(j_value)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module Order_m

