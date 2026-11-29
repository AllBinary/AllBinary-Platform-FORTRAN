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
! package org.allbinary.business.user.commerce.money.payment.gateway
module PaymentGatewayView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentGatewayInterface_m
  use PaymentGatewayMapping_m
  use PaymentGatewayData_m
  implicit none

  type, extends(DomNodeInterface) :: PaymentGatewayView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(PaymentGatewayInterface), pointer :: f_paymentGatewayInterface => null()
  contains
    procedure :: jm_getPaymentGatewayInterface_0 => PaymentGatewayView_jm_getPaymentGatewayInterface_0
    procedure :: jm_toHashMap_0 => PaymentGatewayView_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => PaymentGatewayView_jm_toXmlNode_1
  end type


contains

  function PaymentGatewayView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayView)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayView_jnew_1(j_paymentGatewayInterface) result(this)
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(PaymentGatewayView), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_paymentGatewayInterface => j_paymentGatewayInterface
  end function

  recursive function PaymentGatewayView_jm_getPaymentGatewayInterface_0(this) result(jresult)
    class(PaymentGatewayView), target :: this
    class(PaymentGatewayInterface), pointer :: jresult
        jresult => this%f_paymentGatewayInterface
        return
  end function

  recursive function PaymentGatewayView_jm_toHashMap_0(this) result(jresult)
    class(PaymentGatewayView), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jresult => j_hashMap
        return
  end function

  recursive function PaymentGatewayView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PaymentGatewayView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_paymentGatewayNode
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(PaymentGatewayMapping), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70903 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70903%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toXmlNode')
            end if
            end associate
            jtemp3 => PaymentGatewayMapping_jnew_1(this%f_paymentGatewayInterface)
            j_hashMap => jtemp3%jm_toHashMap_0()
            call j_hashMap%jm_putAll_1(this%jm_toHashMap_0())
            associate (jstatic_N71159 => PaymentGatewayData_jstatic_NAME())
            j_paymentGatewayNode => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, JR_toString(jstatic_N71159), j_hashMap)
            end associate
            jresult => j_paymentGatewayNode
            return
  end function
end module PaymentGatewayView_m

