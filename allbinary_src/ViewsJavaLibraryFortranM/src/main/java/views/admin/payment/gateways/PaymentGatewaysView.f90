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
module PaymentGatewaysView_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use EntryData_m
  use PaymentGatewayData_m
  use PaymentGatewaysData_m
  use BasicPaymentType_m
  use PaymentTypeUtil_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use PaymentType_m
  implicit none

  type, extends(HttpStoreComponentView) :: PaymentGatewaysView
    class(BasicArrayList), pointer :: f_paymentGatewayVector => null()
  contains
    procedure :: jm_toXmlNode_1 => PaymentGatewaysView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => PaymentGatewaysView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => PaymentGatewaysView_jm_view_0
  end type

  ! PaymentGatewaysView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: PaymentGatewaysView_jas_DomNodeInterface
    class(PaymentGatewaysView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => PaymentGatewaysView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function PaymentGatewaysView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PaymentGatewaysView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PaymentGatewaysView)
      jresult => object
    class is (PaymentGatewaysView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function PaymentGatewaysView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(PaymentGatewaysView), target :: object
    class(PaymentGatewaysView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'PaymentGatewaysView'
    jresult%jtarget => object
  end function

  recursive function PaymentGatewaysView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PaymentGatewaysView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function PaymentGatewaysView_jnew_2(j_transformInfoInterface, j_gatewayVector) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicArrayList), target, optional :: j_gatewayVector
    class(PaymentGatewaysView), pointer :: this
    allocate(this)
    this%jclass = 'PaymentGatewaysView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_paymentGatewayVector => j_gatewayVector
  end function

  recursive function PaymentGatewaysView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(PaymentGatewaysView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    character(len=:), allocatable :: j_storeName
    class(Node), pointer :: j_paymentGatewaysNode
    integer(4) :: j_size
    class(BasicPaymentType), pointer :: j_paymentType
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_paymentGatewayNode
    integer(4) :: j_index
    class(TransformInfoInterface), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(BasicPaymentType), pointer :: jtemp3
    class(PaymentType), pointer :: jtemp4
    class(PaymentTypeUtil), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getTransformInfoInterface_0()
            j_storeName = jtemp1%jm_getStoreName_0()
            j_paymentGatewaysNode => j_document%jm_createElement_1(PaymentGatewaysData_jstatic_NAME())
            j_size = this%f_paymentGatewayVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_paymentType => BasicPaymentType_jcast(this%f_paymentGatewayVector%jm_get_1(j_index))
                j_hashMap => j_paymentType%jm_toHashMap_0()
                jtemp5 => PaymentTypeUtil_jm_getInstance_0()
                jtemp4 => jtemp5%jm_getDefault_1(j_storeName)
                jtemp2 => EntryData_jm_getInstance_0()
                jtemp3 => jtemp4%jm_getBasicPaymentType_0()
                jdiscardRef => j_hashMap%jm_put_2(jtemp2%f_DEFAULT, jtemp3%jm_getName_0())
                associate (jstatic_N71611 => PaymentGatewayData_jstatic_NAME())
                j_paymentGatewayNode => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, JR_toString(jstatic_N71611), j_hashMap)
                end associate
                call j_paymentGatewaysNode%jm_appendChild_1(j_paymentGatewayNode)
                j_index = j_index + 1
            end do
            jresult => j_paymentGatewaysNode
            return
  end function

  recursive subroutine PaymentGatewaysView_jm_addDomNodeInterfaces_0(this)
    class(PaymentGatewaysView), target :: this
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

  recursive function PaymentGatewaysView_jm_view_0(this) result(jresult)
    class(PaymentGatewaysView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp7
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
end module PaymentGatewaysView_m

