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
module PaymentGatewayComponent_m
  use JR_m
  use PaymentGatewayInterface_m
  use PaymentGatewayDomNodeFactoryInterface_m
  use BasicPaymentType_m
  use BasicPaymentTypeUtil_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: PaymentGatewayComponent
    class(PaymentGatewayInterface), pointer :: f_paymentGatewayInterface => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => PaymentGatewayComponent_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => PaymentGatewayComponent_jm_view_0
  end type


contains

  function PaymentGatewayComponent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewayComponent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewayComponent)
      jresult => object
    end select
  end function

  recursive function PaymentGatewayComponent_jnew_2(j_transformInfoInterface, j_paymentGatewayInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentGatewayInterface), target, optional :: j_paymentGatewayInterface
    class(PaymentGatewayComponent), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewayComponent'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_paymentGatewayInterface => j_paymentGatewayInterface
  end function

  recursive subroutine PaymentGatewayComponent_jm_addDomNodeInterfaces_0(this)
    class(PaymentGatewayComponent), target :: this
    class(BasicPaymentType), pointer :: j_paymentType
    class(PaymentGatewayDomNodeFactoryInterface), pointer :: j_paymentGatewayDomNodeFactoryInterface
    class(DomNodeInterface), pointer :: j_domNodeInterface
    class(BasicPaymentTypeUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => BasicPaymentTypeUtil_jm_getInstance_0()
        j_paymentType => jtemp1%jm_get_1(this%f_paymentGatewayInterface%jm_getName_0())
        j_paymentGatewayDomNodeFactoryInterface => j_paymentType%jm_getPaymentGatewayDomNodeFactoryInterface_0()
        j_domNodeInterface => DomNodeInterface_jcast(j_paymentGatewayDomNodeFactoryInterface%jm_getInstance_1(this%f_paymentGatewayInterface))
        call this%jm_addDomNodeInterface_1(j_domNodeInterface)
  end subroutine

  recursive function PaymentGatewayComponent_jm_view_0(this) result(jresult)
    class(PaymentGatewayComponent), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module PaymentGatewayComponent_m

