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
! package views.admin.payment.gateways
module SelectNewView_m
  use JR_m
  use BasicArrayList_m
  use BasicPaymentTypeUtil_m
  use PaymentGatewayEntityFactory_m
  use PaymentGatewayEntityInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use PaymentGatewayViewAbstract_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentGatewaysView_m
  use PaymentGatewayPrimaryKey_m
  implicit none

  type, extends(PaymentGatewayViewAbstract) :: SelectNewView
  contains
    procedure :: jm_view_0 => SelectNewView_jm_view_0
  end type


contains

  function SelectNewView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectNewView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectNewView)
      jresult => object
    end select
  end function

  recursive function SelectNewView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(SelectNewView), pointer :: this
    allocate(this)
    this%jclass = 'SelectNewView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function SelectNewView_jm_view_0(this) result(jresult)
    class(SelectNewView), target :: this
    character(len=:), allocatable :: jresult
    class(PaymentGatewayEntityInterface), pointer :: j_paymentGatewayEntityInterface
    class(BasicArrayList), pointer :: j_existingGateways
    class(BasicArrayList), pointer :: j_allGatewaysLessExisting
    class(PaymentGatewayPrimaryKey), pointer :: jtemp1
    class(BasicPaymentTypeUtil), pointer :: jtemp2
    class(PaymentGatewaysView), pointer :: jtemp3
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
            j_paymentGatewayEntityInterface => PaymentGatewayEntityFactory_jm_getInstance_0()
            jtemp1 => this%jm_getPaymentGatewayPrimaryKey_0()
            j_existingGateways => j_paymentGatewayEntityInterface%jm_findPaymentTypeVectorByStore_1(jtemp1%jm_getStoreName_0())
            jtemp2 => BasicPaymentTypeUtil_jm_getInstance_0()
            j_allGatewaysLessExisting => jtemp2%jm_difference_1(j_existingGateways)
            jtemp3 => PaymentGatewaysView_jnew_2(this%jm_getTransformInfoInterface_0(), j_allGatewaysLessExisting)
            jresult = jtemp3%jm_view_0()
            return
  end function
end module SelectNewView_m

