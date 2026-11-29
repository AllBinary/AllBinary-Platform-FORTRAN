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
! package views.generic.payment
module PaymentView_m
  use JR_m
  use BasicArrayList_m
  use Payment_m
  use PaymentData_m
  use PaymentEntityFactory_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentEntity_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: PaymentView
  contains
    procedure :: jm_toXmlNode_1 => PaymentView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => PaymentView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => PaymentView_jm_view_0
  end type

  ! PaymentView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: PaymentView_jas_DomNodeInterface
    class(PaymentView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => PaymentView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function PaymentView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentView)
      jresult => object
    class is (PaymentView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function PaymentView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(PaymentView), target :: object
    class(PaymentView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PaymentView'
    jresult%jtarget => object
  end function

  recursive function PaymentView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PaymentView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function PaymentView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(PaymentView), pointer :: this
    allocate(this)
    this%jclass = 'PaymentView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function PaymentView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PaymentView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_paymentNode
    class(BasicArrayList), pointer :: j_paymentVector
    integer(4) :: j_size
    class(Payment), pointer :: j_payment
    integer(4) :: j_index
    class(PaymentEntity), pointer :: jtemp1
    class(PaymentEntityFactory), pointer :: jtemp2
    class(WeblisketSession), pointer :: jtemp3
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
            j_paymentNode => j_document%jm_createElement_1(PaymentData_jstatic_PAYMENT())
            call j_document%jm_appendChild_1(j_paymentNode)
            jtemp3 => this%jm_getWeblisketSession_0()
            jtemp2 => PaymentEntityFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getPaymentEntityInstance_0()
            j_paymentVector => jtemp1%jm_get_1(jtemp3%jm_getUserName_0())
            j_size = j_paymentVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_payment => Payment_jcast(j_paymentVector%jm_get_1(j_index))
                call j_paymentNode%jm_appendChild_1(j_payment%jm_toXmlNode_1(j_document))
                j_index = j_index + 1
            end do
            jresult => j_paymentNode
            return
  end function

  recursive subroutine PaymentView_jm_addDomNodeInterfaces_0(this)
    class(PaymentView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function PaymentView_jm_view_0(this) result(jresult)
    class(PaymentView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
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
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module PaymentView_m

