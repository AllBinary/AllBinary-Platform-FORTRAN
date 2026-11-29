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
! package views.generic.inventory
module InventoryView_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontFactory_m
  use InventoryData_m
  use BasicItemView_m
  use ItemInterface_m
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
  use Integer_m
  use Integer_m
  implicit none

  type, extends(HttpStoreComponentView) :: InventoryView
  contains
    procedure :: jm_toXmlNode_1 => InventoryView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => InventoryView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => InventoryView_jm_view_0
  end type

  ! InventoryView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: InventoryView_jas_DomNodeInterface
    class(InventoryView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => InventoryView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function InventoryView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryView)
      jresult => object
    class is (InventoryView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function InventoryView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(InventoryView), target :: object
    class(InventoryView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InventoryView'
    jresult%jtarget => object
  end function

  recursive function InventoryView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(InventoryView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function InventoryView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InventoryView), pointer :: this
    allocate(this)
    this%jclass = 'InventoryView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function InventoryView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(InventoryView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(InventoryEntity), pointer :: j_inventoryEntityInterface
    class(Node), pointer :: j_inventoryNode
    class(BasicArrayList), pointer :: j_itemVector
    integer(4) :: j_size
    class(ItemInterface), pointer :: j_itemInterface
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(InventoryEntityFactory), pointer :: jtemp2
    class(TransformInfoInterface), pointer :: jtemp3
    integer(4) :: jtemp4
    class(BasicItemView), pointer :: jtemp5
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
            associate (jstatic_N75584 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75584%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3('Starting', this, 'toXmlNode')
            end if
            end associate
            jtemp2 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntityInterface => jtemp2%jm_getInventoryEntityInstance_0()
            j_inventoryNode => j_document%jm_createElement_1(InventoryData_jstatic_INVENTORY())
            jtemp3 => this%jm_getTransformInfoInterface_0()
            j_itemVector => j_inventoryEntityInterface%jm_getItems_1(StoreFrontFactory_jm_getInstance_1(jtemp3%jm_getStoreName_0()))
            jtemp4 = j_itemVector%jm_size_0()
            call j_inventoryNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, SearchData_jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), jtemp4%jm_toString_0()))
            j_size = j_itemVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_itemInterface => ItemInterface_jcast(j_itemVector%jm_get_1(j_index))
                if (associated(j_itemInterface)) then
                    jtemp5 => BasicItemView_jnew_2(j_itemInterface, BasicArrayListD_jnew_0())
                    j_node => jtemp5%jm_toXmlNode_1(j_document)
                    call j_inventoryNode%jm_appendChild_1(j_node)
                else
                    call this%f_logUtil%jm_putF_3('Inventory', this, 'toXmlNode')
                end if
                j_index = j_index + 1
            end do
            jresult => j_inventoryNode
            return
  end function

  recursive subroutine InventoryView_jm_addDomNodeInterfaces_0(this)
    class(InventoryView), target :: this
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

  recursive function InventoryView_jm_view_0(this) result(jresult)
    class(InventoryView), target :: this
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
end module InventoryView_m

