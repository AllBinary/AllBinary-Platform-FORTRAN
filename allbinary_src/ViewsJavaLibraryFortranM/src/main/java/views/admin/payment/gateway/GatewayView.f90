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
module GatewayView_m
  use JR_m
  use PaymentGatewayInterface_m
  use BasicPaymentTypeUtil_m
  use PaymentGatewayEntityFactory_m
  use LogUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentGatewayViewAbstract_m
  use PaymentGatewayComponent_m
  use PaymentGatewayPrimaryKey_m
  use WeblisketSession_m
  use PaymentGatewayEntity_m
  implicit none

  type, extends(PaymentGatewayViewAbstract) :: GatewayView
  contains
    procedure :: jm_getFormData_1 => GatewayView_jm_getFormData_1
    procedure :: jm_view_0 => GatewayView_jm_view_0
  end type


contains

  function GatewayView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GatewayView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GatewayView)
      jresult => object
    end select
  end function

  recursive function GatewayView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GatewayView), pointer :: this
    allocate(this)
    this%jclass = 'GatewayView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine GatewayView_jm_getFormData_1(this, j_request)
    class(GatewayView), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(StringValidationUtil), pointer :: jtemp1
    class(PaymentGatewayPrimaryKey), pointer :: jtemp2
    class(PaymentGatewayPrimaryKey), pointer :: jtemp3
    class(WeblisketSession), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%PaymentGatewayViewAbstract%jm_getFormData_1(j_request)
        jtemp2 => this%jm_getPaymentGatewayPrimaryKey_0()
        jtemp1 => StringValidationUtil_jm_getInstance_0()
        if (jtemp1%jm_isEmpty_1(jtemp2%jm_getName_0())) then
            jtemp4 => this%jm_getWeblisketSession_0()
            jtemp3 => this%jm_getPaymentGatewayPrimaryKey_0()
            call jtemp3%jm_setName_1(jtemp4%jm_getPaymentMethod_0())
        end if
  end subroutine

  recursive function GatewayView_jm_view_0(this) result(jresult)
    class(GatewayView), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentGatewayInterface), pointer :: j_paymentGatewayInterface
    class(PaymentGatewayEntity), pointer :: jtemp5
    class(PaymentGatewayPrimaryKey), pointer :: jtemp6
    class(BasicPaymentTypeUtil), pointer :: jtemp7
    class(PaymentGatewayPrimaryKey), pointer :: jtemp8
    class(PaymentGatewayComponent), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp8 => this%jm_getPaymentGatewayPrimaryKey_0()
            jtemp6 => this%jm_getPaymentGatewayPrimaryKey_0()
            jtemp7 => BasicPaymentTypeUtil_jm_getInstance_0()
            jtemp5 => PaymentGatewayEntityFactory_jm_getInstance_0()
            j_paymentGatewayInterface => jtemp5%jm_getPaymentGatewayInterface_2(jtemp6%jm_getStoreName_0(), jtemp7%jm_get_1(jtemp8%jm_getName_0()))
            jtemp9 => PaymentGatewayComponent_jnew_2(this%jm_getTransformInfoInterface_0(), j_paymentGatewayInterface)
            jresult = jtemp9%jm_view_0()
            return
  end function
end module GatewayView_m

