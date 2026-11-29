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
module BasicItemView_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use StringUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicItemData_m
  use ItemInterface_m
  use Money_m
  implicit none

  type, extends(DomNodeInterface) :: BasicItemView
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(ItemInterface), pointer :: f_itemInterface => null()
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_toXmlNode_1 => BasicItemView_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => BasicItemView_jm_toXmlDoc_0
    procedure :: jm_view_0 => BasicItemView_jm_view_0
  end type


contains

  function BasicItemView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicItemView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicItemView)
      jresult => object
    end select
  end function

  recursive function BasicItemView_jnew_2(j_itemInterface, j_vector) result(this)
    class(ItemInterface), target, optional :: j_itemInterface
    class(BasicArrayList), target, optional :: j_vector
    class(BasicItemView), pointer :: this
    allocate(this)
    this%jclass = 'BasicItemView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
        this%f_itemInterface => j_itemInterface
        this%f_vector => j_vector
  end function

  recursive function BasicItemView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasicItemView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_EMPTY_STRING
    class(StringUtil), pointer :: j_stringUtil
    class(JObject), pointer :: j_keySet
    class(Node), pointer :: j_node
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size2
    character(len=:), allocatable :: j_name
    character(len=:), allocatable :: j_value
    integer(4) :: j_index
    class(Node), pointer :: j_totalNode
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_domNodeInterface
    class(Node), pointer :: j_customNode
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(Money), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N70438 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70438%jm_contains_1(jtemp1%f_PRODUCTSEARCHLOGGING)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'toXmlNode')
        end if
        end associate
        j_hashMap => this%f_itemInterface%jm_toHashMap_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp2%f_EMPTY_STRING
        jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_IMAGE, j_EMPTY_STRING)
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_keySet => j_hashMap%jm_keySet_0()
        j_node => j_document%jm_createElement_1(this%f_basicItemData%f_ITEM)
        j_nameArray = j_keySet%jm_toArray_0()
        j_size2 = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size2))
            j_name = JR_toString(j_nameArray((j_index) + 1)%v)
            j_value = JR_toString(j_hashMap%jm_get_1(j_name))
            j_value = j_stringUtil%jm_getNonNull_1(j_value)
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, j_name, j_value))
            j_index = j_index + 1
        end do
        jtemp3 => this%f_itemInterface%jm_getTotal_0()
        j_totalNode => ModDomHelper_jm_createNameValueNodes_3(j_document, this%f_basicItemData%f_TOTAL, jtemp3%jm_toString_0())
        call j_node%jm_appendChild_1(j_totalNode)
        j_size = this%f_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_domNodeInterface => DomNodeInterface_jcast(this%f_vector%jm_get_1(j_index))
            j_customNode => j_domNodeInterface%jm_toXmlNode_1(j_document)
            call j_node%jm_appendChild_1(j_customNode)
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function BasicItemView_jm_toXmlDoc_0(this) result(jresult)
    class(BasicItemView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function BasicItemView_jm_view_0(this) result(jresult)
    class(BasicItemView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module BasicItemView_m

