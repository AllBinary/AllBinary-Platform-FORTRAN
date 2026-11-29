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
! package org.allbinary.business.user.commerce.inventory.item
module ItemView_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use StreetAddressData_m
  use ModDomHelper_m
  use StringUtil_m
  use Document_m
  use Node_m
  use OrderItemInterface_m
  use ItemData_m
  use BasicItemView_m
  use StreetAddress_m
  implicit none

  type, extends(JObject) :: ItemView
    class(OrderItemInterface), pointer :: f_itemInterface => null()
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_toXmlNode_1 => ItemView_jm_toXmlNode_1
  end type


contains

  function ItemView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ItemView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ItemView)
      jresult => object
    end select
  end function

  recursive function ItemView_jnew_2(j_itemInterface, j_vector) result(this)
    class(OrderItemInterface), target, optional :: j_itemInterface
    class(BasicArrayList), target, optional :: j_vector
    class(ItemView), pointer :: this
    allocate(this)
    this%jclass = 'ItemView'
    
    
        this%f_itemInterface => j_itemInterface
        this%f_vector => j_vector
  end function

  recursive function ItemView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ItemView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_keySet
    class(Node), pointer :: j_node
    class(BasicItemView), pointer :: j_basicItemView
    class(StringUtil), pointer :: j_stringUtil
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(Node), pointer :: j_shippingAddressNode
    class(StreetAddress), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hashMap => this%f_itemInterface%jm_toHashMap_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_node => j_document%jm_createElement_1(ItemData_jstatic_ITEM())
        j_basicItemView => BasicItemView_jnew_2(this%f_itemInterface, this%f_vector)
        call j_node%jm_appendChild_1(j_basicItemView%jm_toXmlNode_1(j_document))
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_nameArray = j_keySet%jm_toArray_0()
        j_size = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_name = JR_toString(j_nameArray((j_index) + 1)%v)
            j_value = JR_toString(j_hashMap%jm_get_1(j_name))
            j_value = j_stringUtil%jm_getNonNull_1(j_value)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_index = j_index + 1
        end do
        j_shippingAddressNode => j_document%jm_createElement_1(StreetAddressData_jstatic_NAME())
        jtemp1 => this%f_itemInterface%jm_getShippingAddress_0()
        call j_shippingAddressNode%jm_appendChild_1(jtemp1%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module ItemView_m

