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
! package org.allbinary.data.tables.user.commerce.inventory.item.groups
module BasicGroupItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: BasicGroupItemsEntityInterface
  contains
    procedure :: jm_delete_1 => BasicGroupItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => BasicGroupItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => BasicGroupItemsEntityInterface_jm_update_1
  end type


contains

  function BasicGroupItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemsEntityInterface)
      jresult => object
    end select
  end function

  function BasicGroupItemsEntityInterface_jnew_0() result(this)
    class(BasicGroupItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemsEntityInterface'
  end function

  recursive subroutine BasicGroupItemsEntityInterface_jm_delete_1(this, j_value)
    class(BasicGroupItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: BasicGroupItemsEntityInterface.delete'
  end subroutine

  recursive subroutine BasicGroupItemsEntityInterface_jm_insert_1(this, j_values)
    class(BasicGroupItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: BasicGroupItemsEntityInterface.insert'
  end subroutine

  recursive subroutine BasicGroupItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(BasicGroupItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: BasicGroupItemsEntityInterface.update'
  end subroutine
end module BasicGroupItemsEntityInterface_m

