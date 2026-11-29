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
! package views.generic.basket.mini
module MiniBasketView_m
  use JR_m
  use BasketData_m
  use BasketInterface_m
  use DomNodeInterface_m
  use LogUtil_m
  use SearchData_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  use Integer_m
  use String_m
  use Money_m
  implicit none

  type, extends(HttpStoreComponentView) :: MiniBasketView
  contains
    procedure :: jm_toXmlNode_1 => MiniBasketView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => MiniBasketView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => MiniBasketView_jm_view_0
  end type

  ! MiniBasketView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: MiniBasketView_jas_DomNodeInterface
    class(MiniBasketView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => MiniBasketView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function MiniBasketView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MiniBasketView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MiniBasketView)
      jresult => object
    class is (MiniBasketView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function MiniBasketView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(MiniBasketView), target :: object
    class(MiniBasketView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'MiniBasketView'
    jresult%jtarget => object
  end function

  recursive function MiniBasketView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MiniBasketView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function MiniBasketView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(MiniBasketView), pointer :: this
    allocate(this)
    this%jclass = 'MiniBasketView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function MiniBasketView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(MiniBasketView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(BasketInterface), pointer :: j_basketInterface
    class(Node), pointer :: j_basketNode
    class(Node), pointer :: j_totalNumberNode
    class(Node), pointer :: j_totalNumberTextNode
    class(Node), pointer :: j_totalWeightNode
    class(Node), pointer :: j_totalWeightTextNode
    class(Node), pointer :: j_subTotalNode
    class(Node), pointer :: j_subTotalTextNode
    class(OrderInterface), pointer :: jtemp1
    class(WeblisketSession), pointer :: jtemp2
    integer(4) :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(Money), pointer :: jtemp5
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
            jtemp2 => this%jm_getWeblisketSession_0()
            jtemp1 => jtemp2%jm_getOrder_0()
            j_basketInterface => jtemp1%jm_getBasket_0()
            j_basketNode => j_document%jm_createElement_1(BasketData_jstatic_BASKET())
            j_totalNumberNode => j_document%jm_createElement_1(SearchData_jstatic_TOTAL_NUMBER_ITEMS())
            jtemp3 = j_basketInterface%jm_getNumberOfItems_0()
            j_totalNumberTextNode => j_document%jm_createTextNode_1(JR_toString(jtemp3))
            call j_totalNumberNode%jm_appendChild_1(j_totalNumberTextNode)
            j_totalWeightNode => j_document%jm_createElement_1(BasketData_jstatic_TOTALWEIGHT())
            jtemp4 = j_basketInterface%jm_getTotalWeight_0()
            j_totalWeightTextNode => j_document%jm_createTextNode_1(jtemp4)
            call j_totalWeightNode%jm_appendChild_1(j_totalWeightTextNode)
            j_subTotalNode => j_document%jm_createElement_1(BasketData_jstatic_SUBTOTAL())
            jtemp5 => j_basketInterface%jm_getSubTotal_0()
            j_subTotalTextNode => j_document%jm_createTextNode_1(jtemp5%jm_toString_0())
            call j_subTotalNode%jm_appendChild_1(j_subTotalTextNode)
            call j_basketNode%jm_appendChild_1(j_totalNumberNode)
            call j_basketNode%jm_appendChild_1(j_totalWeightNode)
            call j_basketNode%jm_appendChild_1(j_subTotalNode)
            jresult => j_basketNode
            return
  end function

  recursive subroutine MiniBasketView_jm_addDomNodeInterfaces_0(this)
    class(MiniBasketView), target :: this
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

  recursive function MiniBasketView_jm_view_0(this) result(jresult)
    class(MiniBasketView), target :: this
    character(len=:), allocatable :: jresult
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
end module MiniBasketView_m

