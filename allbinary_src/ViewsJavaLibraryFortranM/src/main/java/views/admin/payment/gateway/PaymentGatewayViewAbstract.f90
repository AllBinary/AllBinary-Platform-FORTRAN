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
! package views.admin.payment.gateway
module PaymentGatewayViewAbstract_m
  use JR_m
  use PaymentGatewayData_m
  use PaymentGatewayPrimaryKey_m
  use TransformInfoHttpComposite_m
  use TransformInfoInterface_m
  use WeblisketSession_m
  implicit none

  type, extends(TransformInfoHttpComposite) :: PaymentGatewayViewAbstract
    class(PaymentGatewayPrimaryKey), pointer :: f_paymentGatewayPrimaryKey => null()
  contains
    procedure :: jm_getFormData_1 => PaymentGatewayViewAbstract_jm_getFormData_1
    procedure :: jm_getPaymentGatewayPrimaryKey_0 => PaymentGatewayViewAbstract_jm_getPaymentGatewayPrimaryKey_0
    procedure :: jm_setPaymentGatewayPrimaryKey_1 => PaymentGatewayViewAbstract_jm_setPaymentGatewayPrimaryKey_1
  end type


contains

  function PaymentGatewayViewAbstract_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayViewAbstract), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayViewAbstract)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayViewAbstract_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentGatewayViewAbstract), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'PaymentGatewayViewAbstract'
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        call this%jm_getFormData_1(HttpServletRequest_jcast(jtemp1%jm_getRequest_0()))
  end function

  recursive subroutine PaymentGatewayViewAbstract_jm_getFormData_1(this, j_request)
    class(PaymentGatewayViewAbstract), target :: this
    class(HttpServletRequest), target, optional :: j_request
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: j_gatewayName
    class(WeblisketSession), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getWeblisketSession_0()
        j_storeName = jtemp2%jm_getStoreName_0()
        associate (jstatic_N68198 => PaymentGatewayData_jstatic_NAME())
        j_gatewayName = j_request%jm_getParameter_1(JR_toString(jstatic_N68198))
        end associate
        call this%jm_setPaymentGatewayPrimaryKey_1(PaymentGatewayPrimaryKey_jnew_2(j_storeName, j_gatewayName))
  end subroutine

  recursive function PaymentGatewayViewAbstract_jm_getPaymentGatewayPrimaryKey_0(this) result(jresult)
    class(PaymentGatewayViewAbstract), target :: this
    class(PaymentGatewayPrimaryKey), pointer :: jresult
        jresult => this%f_paymentGatewayPrimaryKey
        return
  end function

  recursive subroutine PaymentGatewayViewAbstract_jm_setPaymentGatewayPrimaryKey_1(this, j_paymentGatewayPrimaryKey)
    class(PaymentGatewayViewAbstract), target :: this
    class(PaymentGatewayPrimaryKey), target, optional :: j_paymentGatewayPrimaryKey
        this%f_paymentGatewayPrimaryKey => j_paymentGatewayPrimaryKey
  end subroutine
end module PaymentGatewayViewAbstract_m

