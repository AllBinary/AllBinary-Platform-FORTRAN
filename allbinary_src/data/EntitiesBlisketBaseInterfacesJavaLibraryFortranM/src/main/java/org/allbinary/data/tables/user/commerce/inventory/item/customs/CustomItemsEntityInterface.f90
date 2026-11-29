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
! package org.allbinary.data.tables.user.commerce.inventory.item.customs
module CustomItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: CustomItemsEntityInterface
  contains
    procedure :: jm_delete_1 => CustomItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => CustomItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => CustomItemsEntityInterface_jm_update_1
  end type


contains

  function CustomItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomItemsEntityInterface)
      jresult => object
    end select
  end function

  function CustomItemsEntityInterface_jnew_0() result(this)
    class(CustomItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'CustomItemsEntityInterface'
  end function

  recursive subroutine CustomItemsEntityInterface_jm_delete_1(this, j_value)
    class(CustomItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: CustomItemsEntityInterface.delete'
  end subroutine

  recursive subroutine CustomItemsEntityInterface_jm_insert_1(this, j_values)
    class(CustomItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: CustomItemsEntityInterface.insert'
  end subroutine

  recursive subroutine CustomItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(CustomItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: CustomItemsEntityInterface.update'
  end subroutine
end module CustomItemsEntityInterface_m

