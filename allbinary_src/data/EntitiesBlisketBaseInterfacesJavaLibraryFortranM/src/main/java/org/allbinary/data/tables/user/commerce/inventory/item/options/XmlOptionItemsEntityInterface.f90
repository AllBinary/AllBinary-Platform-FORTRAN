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
! package org.allbinary.data.tables.user.commerce.inventory.item.options
module XmlOptionItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: XmlOptionItemsEntityInterface
  contains
    procedure :: jm_delete_1 => XmlOptionItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => XmlOptionItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => XmlOptionItemsEntityInterface_jm_update_1
  end type


contains

  function XmlOptionItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(XmlOptionItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (XmlOptionItemsEntityInterface)
      jresult => object
    end select
  end function

  function XmlOptionItemsEntityInterface_jnew_0() result(this)
    class(XmlOptionItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'XmlOptionItemsEntityInterface'
  end function

  recursive subroutine XmlOptionItemsEntityInterface_jm_delete_1(this, j_value)
    class(XmlOptionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: XmlOptionItemsEntityInterface.delete'
  end subroutine

  recursive subroutine XmlOptionItemsEntityInterface_jm_insert_1(this, j_values)
    class(XmlOptionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: XmlOptionItemsEntityInterface.insert'
  end subroutine

  recursive subroutine XmlOptionItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(XmlOptionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: XmlOptionItemsEntityInterface.update'
  end subroutine
end module XmlOptionItemsEntityInterface_m

