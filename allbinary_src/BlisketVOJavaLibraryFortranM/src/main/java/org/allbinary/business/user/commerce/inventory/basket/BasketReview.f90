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
! package org.allbinary.business.user.commerce.inventory.basket
module BasketReview_m
  use JR_m
  use HashSet_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Item_m
  use ItemView_m
  use Document_m
  use Node_m
  use Integer_m
  use Float_m
  use Boolean_m
  use BasketData_m
  use String_m
  use Float_m
  implicit none

  type, extends(JObject) :: BasketReview
    class(BasicArrayList), pointer :: f_items => null()
  contains
    procedure :: jm_isValid_0 => BasketReview_jm_isValid_0
    procedure :: jm_addItem_1 => BasketReview_jm_addItem_1
    procedure :: jm_getItems_0 => BasketReview_jm_getItems_0
    procedure :: jm_removeItem_1 => BasketReview_jm_removeItem_1
    procedure :: jm_adjustItem_2 => BasketReview_jm_adjustItem_2
    procedure :: jm_getTotalWeight_0 => BasketReview_jm_getTotalWeight_0
    procedure :: jm_getNumberOfItems_0 => BasketReview_jm_getNumberOfItems_0
    procedure :: jm_getIds_0 => BasketReview_jm_getIds_0
    procedure :: jm_getNumberOf_1 => BasketReview_jm_getNumberOf_1
    procedure :: jm_toXmlNode_1 => BasketReview_jm_toXmlNode_1
  end type


contains

  function BasketReview_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasketReview), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasketReview)
      jresult => object
    end select
  end function

  recursive function BasketReview_jnew_0() result(this)
    class(BasketReview), pointer :: this
    allocate(this)
    this%jclass = 'BasketReview'
    this%f_items => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function BasketReview_jm_isValid_0(this) result(jresult)
    class(BasketReview), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive subroutine BasketReview_jm_addItem_1(this, j_item)
    class(BasketReview), target :: this
    class(Item), target, optional :: j_item
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_items%jm_add_1(j_item)
  end subroutine

  recursive function BasketReview_jm_getItems_0(this) result(jresult)
    class(BasketReview), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_items
        return
  end function

  recursive subroutine BasketReview_jm_removeItem_1(this, j_id)
    class(BasketReview), target :: this
    character(len=*), intent(in) :: j_id
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jtemp1 = j_item%jm_getId_0()
            if ((JR_compareTo(jtemp1, j_id) == 0)) then
                jdiscardBoolean = this%f_items%jm_remove_1(j_item)
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine BasketReview_jm_adjustItem_2(this, j_id, j_num)
    class(BasketReview), target :: this
    character(len=*), intent(in) :: j_id
    character(len=*), intent(in) :: j_num
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jtemp2 = j_item%jm_getId_0()
            if ((JR_compareTo(jtemp2, j_id) == 0)) then
                call j_item%jm_setNumber_1(j_num)
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function BasketReview_jm_getTotalWeight_0(this) result(jresult)
    class(BasketReview), target :: this
    character(len=:), allocatable :: jresult
    real(4) :: j_weightFloat
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    real(4) :: jtemp3
    real(4) :: jtemp4
        j_weightFloat = 0.0
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jtemp3 = j_item%jm_getWeight_0()
            j_weightFloat = (j_weightFloat + jtemp3%jm_floatValue_0())
            j_index = j_index + 1
        end do
        jtemp4 = j_weightFloat
        jresult = jtemp4%jm_toString_0()
        return
  end function

  recursive function BasketReview_jm_getNumberOfItems_0(this) result(jresult)
    class(BasketReview), target :: this
    integer(4) :: jresult
        jresult = this%f_items%jm_size_0()
        return
  end function

  recursive function BasketReview_jm_getIds_0(this) result(jresult)
    class(BasketReview), target :: this
    class(JObject), pointer :: jresult
    class(HashSet), pointer :: j_idSet
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_idSet => HashSet_jnew_0()
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jdiscardBoolean = j_idSet%jm_add_1(j_item%jm_getId_0())
            j_index = j_index + 1
        end do
        jresult => Set_jcast(j_idSet)
        return
  end function

  recursive function BasketReview_jm_getNumberOf_1(this, j_id) result(jresult)
    class(BasketReview), target :: this
    character(len=*), intent(in) :: j_id
    integer(4) :: jresult
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp5
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jtemp5 = j_item%jm_getId_0()
            if ((JR_compareTo(jtemp5, j_id) == 0)) then
                jresult = j_item%jm_getNumber_0()
                return
            end if
            j_index = j_index + 1
        end do
        jresult = 0
        return
  end function

  recursive function BasketReview_jm_toXmlNode_1(this, j_document) result(jresult)
    class(BasketReview), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    type(JRef), allocatable :: j_itemArray(:)
    integer(4) :: j_size
    class(Item), pointer :: j_item
    integer(4) :: j_index
    class(ItemView), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(BasketData_jstatic_BASKET())
        j_itemArray = this%f_items%jm_toArray_0()
        j_size = size(j_itemArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_item => Item_jcast(j_itemArray((j_index) + 1)%v)
            jtemp6 => ItemView_jnew_2(Item_jas_OrderItemInterface_jnew(j_item), BasicArrayListD_jnew_0())
            call j_node%jm_appendChild_1(jtemp6%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function
end module BasketReview_m

