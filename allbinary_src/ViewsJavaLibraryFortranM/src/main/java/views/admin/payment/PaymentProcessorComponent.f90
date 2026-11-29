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
! package views.admin.payment
module PaymentProcessorComponent_m
  use JR_m
  use PaymentProcessorInterface_m
  use PaymentProcessorInterfaceFactory_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSessionInterface_m
  implicit none

  type, extends(HttpStoreComponentView) :: PaymentProcessorComponent
  contains
    procedure :: jm_addDomNodeInterfaces_0 => PaymentProcessorComponent_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => PaymentProcessorComponent_jm_view_0
  end type


contains

  function PaymentProcessorComponent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentProcessorComponent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentProcessorComponent)
      jresult => object
    end select
  end function

  recursive function PaymentProcessorComponent_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentProcessorComponent), pointer :: this
    allocate(this)
    this%jclass = 'PaymentProcessorComponent'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive subroutine PaymentProcessorComponent_jm_addDomNodeInterfaces_0(this)
    class(PaymentProcessorComponent), target :: this
    class(PaymentProcessorInterface), pointer :: j_paymentProcessorInterface
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(PaymentProcessorInterfaceFactory), pointer :: jtemp1
    class(WeblisketSessionInterface), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => PaymentProcessorInterfaceFactory_jm_getInstance_0()
        j_paymentProcessorInterface => jtemp1%jm_getInstance_1(this%jm_getTransformInfoInterface_0())
        call j_paymentProcessorInterface%jm_process_0()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(this%jm_getTransformInfoInterface_0())
        jtemp2 => j_httpTransformInfoInterface%jm_getWeblisketSession_0()
        call jtemp2%jm_removeBasket_0()
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(j_paymentProcessorInterface))
  end subroutine

  recursive function PaymentProcessorComponent_jm_view_0(this) result(jresult)
    class(PaymentProcessorComponent), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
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
end module PaymentProcessorComponent_m

