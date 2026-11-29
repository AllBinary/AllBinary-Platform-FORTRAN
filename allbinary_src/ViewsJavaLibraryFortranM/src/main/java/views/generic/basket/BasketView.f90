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
! package views.generic.basket
module BasketView_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayListD_m
  use BasketData_m
  use BasketInterface_m
  use BasicItemView_m
  use ItemInterface_m
  use Money_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use DomNodeInterface_m
  use ModDomHelper_m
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
  implicit none

  type, extends(HttpStoreComponentView) :: BasketView
    class(HttpServletRequest), pointer :: f_request => null()
  contains
    procedure :: jm_toXmlNode_1 => BasketView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => BasketView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => BasketView_jm_view_0
  end type

  ! BasketView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: BasketView_jas_DomNodeInterface
    class(BasketView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => BasketView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function BasketView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketView)
      jresult => object
    class is (BasketView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function BasketView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(BasketView), target :: object
    class(BasketView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasketView'
    jresult%jtarget => object
  end function

  recursive function BasketView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasketView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function BasketView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasketView), pointer :: this
    class(PageContext), pointer :: jtemp1
    allocate(this)
    this%jclass = 'BasketView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
  end function

  recursive function BasketView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasketView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(InventoryEntity), pointer :: j_inventoryEntity
    class(BasketInterface), pointer :: j_basketInterface
    class(Node), pointer :: j_basketNode
    class(HashMap), pointer :: j_itemsAndNumberInBasket
    integer(4) :: j_numberOfResults
    class(JObject), pointer :: j_items
    type(JRef), allocatable :: j_productArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_product
    class(ItemInterface), pointer :: j_itemInterface
    class(BasicItemView), pointer :: j_basicItemView
    class(Node), pointer :: j_node
    character(len=:), allocatable :: j_numberInBasket
    class(Money), pointer :: j_itemPrice
    class(Money), pointer :: j_itemTotal
    integer(4) :: j_index
    class(Node), pointer :: j_totalNumberNode
    class(Node), pointer :: j_totalNumberTextNode
    class(Node), pointer :: j_totalWeightNode
    class(Node), pointer :: j_totalWeightTextNode
    class(Node), pointer :: j_subTotalNode
    class(Node), pointer :: j_subTotalTextNode
    class(InventoryEntityFactory), pointer :: jtemp2
    class(OrderInterface), pointer :: jtemp3
    class(WeblisketSession), pointer :: jtemp4
    integer(4) :: jtemp5
    integer(4) :: jtemp6
    integer(4) :: jtemp7
    character(len=:), allocatable :: jtemp8
    class(Money), pointer :: jtemp9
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
            jtemp2 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntity => jtemp2%jm_getInventoryEntityInstance_0()
            jtemp4 => this%jm_getWeblisketSession_0()
            jtemp3 => jtemp4%jm_getOrder_0()
            j_basketInterface => jtemp3%jm_getBasket_0()
            j_basketNode => j_document%jm_createElement_1(BasketData_jstatic_BASKET())
            j_itemsAndNumberInBasket => j_basketInterface%jm_getItems_0()
            j_numberOfResults = 1
            j_items => j_itemsAndNumberInBasket%jm_keySet_0()
            j_productArray = j_items%jm_toArray_0()
            j_size = size(j_productArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_product = JR_toString(j_productArray((j_index) + 1)%v)
                j_itemInterface => j_inventoryEntity%jm_getItem_1(j_product)
                if (associated(j_itemInterface)) then
                    j_basicItemView => BasicItemView_jnew_2(j_itemInterface, BasicArrayListD_jnew_0())
                    j_node => j_basicItemView%jm_toXmlNode_1(j_document)
                    jtemp5 = j_basketInterface%jm_getNumberOf_1(j_product)
                    j_numberInBasket = JR_toString(jtemp5)
                    call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, BasketData_jstatic_ITEMTOTALINBASKET(), j_numberInBasket))
                    j_itemPrice => j_itemInterface%jm_getPrice_0()
                    j_itemTotal => Money_jnew_1(j_itemPrice)
                    jtemp6 = j_basketInterface%jm_getNumberOf_1(j_product)
                    call j_itemTotal%jm_multiply_1(int(jtemp6, 4))
                    call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, BasketData_jstatic_ITEMTOTAL(), j_itemTotal%jm_toString_0()))
                    call j_basketNode%jm_appendChild_1(j_node)
                else
                    call this%f_logUtil%jm_putF_3(('Product Failed: ' // j_product), this, 'toXmlNode')
                end if
                j_numberOfResults = j_numberOfResults + 1
                j_index = j_index + 1
            end do
            j_totalNumberNode => j_document%jm_createElement_1(SearchData_jstatic_TOTAL_NUMBER_ITEMS())
            jtemp7 = j_basketInterface%jm_getNumberOfItems_0()
            j_totalNumberTextNode => j_document%jm_createTextNode_1(JR_toString(jtemp7))
            call j_totalNumberNode%jm_appendChild_1(j_totalNumberTextNode)
            j_totalWeightNode => j_document%jm_createElement_1(BasketData_jstatic_TOTALWEIGHT())
            jtemp8 = j_basketInterface%jm_getTotalWeight_0()
            j_totalWeightTextNode => j_document%jm_createTextNode_1(jtemp8)
            call j_totalWeightNode%jm_appendChild_1(j_totalWeightTextNode)
            j_subTotalNode => j_document%jm_createElement_1(BasketData_jstatic_SUBTOTAL())
            jtemp9 => j_basketInterface%jm_getSubTotal_0()
            j_subTotalTextNode => j_document%jm_createTextNode_1(jtemp9%jm_toString_0())
            call j_subTotalNode%jm_appendChild_1(j_subTotalTextNode)
            call j_basketNode%jm_appendChild_1(j_totalNumberNode)
            call j_basketNode%jm_appendChild_1(j_totalWeightNode)
            call j_basketNode%jm_appendChild_1(j_subTotalNode)
            jresult => j_basketNode
            return
  end function

  recursive subroutine BasketView_jm_addDomNodeInterfaces_0(this)
    class(BasketView), target :: this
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

  recursive function BasketView_jm_view_0(this) result(jresult)
    class(BasketView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp11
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
end module BasketView_m

