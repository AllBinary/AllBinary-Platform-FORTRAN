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
module InventorySearchProductUtil_m
  use JR_m
  use BasicArrayListD_m
  use BasicItemView_m
  use ItemInterface_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use SearchRequest_m
  use AbeClientInformationInterface_m
  use StoreTransformer_m
  use TransformDocumentInterface_m
  use TransformStoreDocumentFactory_m
  use TransformInfoHttpSearch_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Node_m
  implicit none

  type, extends(JObject) :: InventorySearchProductUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_ITEM_NOT_FOUND
  contains
    procedure :: jm_getProduct_3 => InventorySearchProductUtil_jm_getProduct_3
  end type

  class(InventorySearchProductUtil), pointer, save :: InventorySearchProductUtil_jcell_instance => null()
  logical, save :: InventorySearchProductUtil_jset_instance = .false.

contains

  function InventorySearchProductUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventorySearchProductUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventorySearchProductUtil)
      jresult => object
    end select
  end function

  function InventorySearchProductUtil_jstatic_instance() result(jresult)
    class(InventorySearchProductUtil), pointer :: jresult
    if (.not. InventorySearchProductUtil_jset_instance) then
      InventorySearchProductUtil_jset_instance = .true.
      InventorySearchProductUtil_jcell_instance => InventorySearchProductUtil_jnew_0()
    end if
    jresult => InventorySearchProductUtil_jcell_instance
  end function

  subroutine InventorySearchProductUtil_jsetstatic_instance(jvalue)
    class(InventorySearchProductUtil), target, optional :: jvalue
    InventorySearchProductUtil_jset_instance = .true.
    if (present(jvalue)) then
      InventorySearchProductUtil_jcell_instance => jvalue
    else
      InventorySearchProductUtil_jcell_instance => null()
    end if
  end subroutine

  function InventorySearchProductUtil_jnew_0() result(this)
    class(InventorySearchProductUtil), pointer :: this
    allocate(this)
    this%jclass = 'InventorySearchProductUtil'
    this%f_ITEM_NOT_FOUND = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_ITEM_NOT_FOUND = 'Item Not Found.'
  end function

  recursive function InventorySearchProductUtil_jm_getInstance_0() result(jresult)
    class(InventorySearchProductUtil), pointer :: jresult
        jresult => InventorySearchProductUtil_jstatic_instance()
        return
  end function

  recursive function InventorySearchProductUtil_jm_getProduct_3(this, j_abeClientInformation, j_searchRequest, j_product) result(jresult)
    class(InventorySearchProductUtil), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SearchRequest), target, optional :: j_searchRequest
    character(len=*), intent(in) :: j_product
    character(len=:), allocatable :: jresult
    class(InventoryEntity), pointer :: j_inventoryEntityInterface
    class(ItemInterface), pointer :: j_itemInterface
    class(TransformDocumentInterface), pointer :: j_viewDocumentInterface
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_outputStr
    class(InventoryEntityFactory), pointer :: jtemp1
    class(Node), pointer :: jtemp2
    class(BasicItemView), pointer :: jtemp3
    class(StoreTransformer), pointer :: jtemp4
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
            jtemp1 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntityInterface => jtemp1%jm_getInventoryEntityInstance_0()
            j_itemInterface => j_inventoryEntityInterface%jm_getItem_1(j_product)
            if (associated(j_itemInterface)) then
                j_viewDocumentInterface => TransformStoreDocumentFactory_jm_getInstance_1(j_searchRequest)
                jtemp3 => BasicItemView_jnew_2(j_itemInterface, BasicArrayListD_jnew_0())
                jtemp2 => j_viewDocumentInterface%jm_getBaseNode_0()
                jdiscardRef => jtemp2%jm_appendChild_1(jtemp3%jm_toXmlNode_1(j_viewDocumentInterface%jm_getDoc_0()))
                j_success = XmlDocumentHelper_jm_toString_1(j_viewDocumentInterface%jm_getDoc_0())
                jtemp4 => StoreTransformer_jnew_2(j_abeClientInformation, TransformInfoInterface_jcast(TransformInfoHttpSearch_jnew_1(j_searchRequest)))
                j_outputStr = jtemp4%jm_translate_1(j_success)
                jresult = j_outputStr
                return
            else
                jresult = this%f_ITEM_NOT_FOUND
                return
            end if
  end function
end module InventorySearchProductUtil_m

