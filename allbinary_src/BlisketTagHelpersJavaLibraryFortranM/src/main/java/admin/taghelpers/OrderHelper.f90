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
! package admin.taghelpers
module OrderHelper_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use StoreFrontData_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use Order_m
  use OrderInterface_m
  use OrderProcessorUtil_m
  use PaymentGatewayData_m
  use PaymentGatewayInterface_m
  use BasicPaymentType_m
  use PaymentGatewayEntity_m
  use PaymentGatewayEntityFactory_m
  use WeblisketSession_m
  use LogUtil_m
  use StringMaker_m
  use StringValidationUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use TagHelper_m
  implicit none

  type, extends(TagHelper) :: OrderHelper
    class(LogUtil), pointer :: f_logUtil => null()
    class(WeblisketSession), pointer :: f_weblisketSession => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
    class(HttpServletRequest), pointer :: f_request => null()
  contains
    procedure :: jm_setPaymentGateway_0 => OrderHelper_jm_setPaymentGateway_0
    procedure :: jm_process_0 => OrderHelper_jm_process_0
  end type


contains

  function OrderHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OrderHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OrderHelper)
      jresult => object
    end select
  end function

  recursive function OrderHelper_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(OrderHelper), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(StoreFrontData), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'OrderHelper'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
        this%f_propertiesHashMap => j_propertiesHashMap
        this%f_pageContext => j_pageContext
        this%f_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        jtemp1 => StoreFrontData_jm_getInstance_0()
        j_storeName = JR_toString(j_propertiesHashMap%jm_get_1(jtemp1%f_NAME))
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp2%jm_isEmpty_1(j_storeName))) then
            this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
        end if
        this%f_weblisketSession => WeblisketSession_jnew_2(this%f_propertiesHashMap, this%f_pageContext)
  end function

  recursive function OrderHelper_jm_setPaymentGateway_0(this) result(jresult)
    class(OrderHelper), target :: this
    logical :: jresult
    logical :: j_paymentGatewayBoolean
    class(OrderInterface), pointer :: j_orderInterface
    character(len=:), allocatable :: j_requestPaymentGateway
    class(PaymentGatewayEntity), pointer :: j_paymentGatewayEntityInterface
    class(BasicArrayList), pointer :: j_paymentTypeVector
    class(BasicPaymentType), pointer :: j_paymentType
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    character(len=:), allocatable :: j_paymentGateway
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_paymentGatewayBoolean = .false.
            j_orderInterface => this%f_weblisketSession%jm_getOrder_0()
            associate (jstatic_N76068 => PaymentGatewayData_jstatic_NAME())
            j_requestPaymentGateway = JR_toString(this%f_request%jm_getParameter_1(JR_toString(jstatic_N76068)))
            end associate
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp3%jm_isEmpty_1(j_requestPaymentGateway))) then
                call this%f_weblisketSession%jm_setPaymentMethod_1(j_requestPaymentGateway)
                call j_orderInterface%jm_setPaymentMethod_1(j_requestPaymentGateway)
                j_paymentGatewayBoolean = .true.
            end if
            j_paymentGatewayEntityInterface => PaymentGatewayEntity_jcast(PaymentGatewayEntityFactory_jm_getInstance_0())
            j_paymentTypeVector => j_paymentGatewayEntityInterface%jm_findPaymentTypeVectorByStore_1(this%f_weblisketSession%jm_getStoreName_0())
            if ((j_paymentTypeVector%jm_size_0() == 1)) then
                j_paymentType => BasicPaymentType_jcast(j_paymentTypeVector%jm_get_1(0))
                j_paymentGatewayInterface => PaymentGatewayInterface_jcast(j_paymentGatewayEntityInterface%jm_getPaymentGatewayInterface_2(this%f_weblisketSession%jm_getStoreName_0(), j_paymentType))
                j_paymentGateway = j_paymentGatewayInterface%jm_getName_0()
                call this%f_weblisketSession%jm_setPaymentMethod_1(j_paymentGateway)
                call j_orderInterface%jm_setPaymentMethod_1(j_paymentGateway)
                j_paymentGatewayBoolean = .true.
            end if
            associate (jstatic_N76723 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76723%jm_contains_1(jtemp4%f_SQLTAGS)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Successfully set PaymentGateway Order: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_orderInterface%jm_getId_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' to: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_orderInterface%jm_getPaymentMethod_0())
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'setPaymentGateway()')
            end if
            end associate
            jresult = j_paymentGatewayBoolean
            return
  end function

  recursive function OrderHelper_jm_process_0(this) result(jresult)
    class(OrderHelper), target :: this
    character(len=:), allocatable :: jresult
    class(OrderInterface), pointer :: j_order
    character(len=:), allocatable :: j_result
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
    class(OrderProcessorUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(OrderInterface), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_order => this%f_weblisketSession%jm_getOrder_0()
            call j_order%jm_setStoreName_1(this%f_storeFrontInterface%jm_getName_0())
            jtemp6 => OrderProcessorUtil_jm_getInstance_0()
            j_result = jtemp6%jm_process_2(this%f_weblisketSession%jm_getUserName_0(), Order_jcast(j_order))
            associate (jstatic_N77722 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77722%jm_contains_1(jtemp7%f_SQLTAGS)) then
                call this%f_logUtil%jm_putF_3(('Successfully Processed Order: ' // j_result), this, 'processOrder()')
            end if
            end associate
            jresult = j_result
            return
  end function
end module OrderHelper_m

