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
! package org.allbinary.data.tables.user.commerce.inventory.item.permissions
module PermissionItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: PermissionItemsEntityInterface
  contains
    procedure :: jm_delete_1 => PermissionItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => PermissionItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => PermissionItemsEntityInterface_jm_update_1
  end type


contains

  function PermissionItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PermissionItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PermissionItemsEntityInterface)
      jresult => object
    end select
  end function

  function PermissionItemsEntityInterface_jnew_0() result(this)
    class(PermissionItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'PermissionItemsEntityInterface'
  end function

  recursive subroutine PermissionItemsEntityInterface_jm_delete_1(this, j_value)
    class(PermissionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: PermissionItemsEntityInterface.delete'
  end subroutine

  recursive subroutine PermissionItemsEntityInterface_jm_insert_1(this, j_values)
    class(PermissionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: PermissionItemsEntityInterface.insert'
  end subroutine

  recursive subroutine PermissionItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(PermissionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: PermissionItemsEntityInterface.update'
  end subroutine
end module PermissionItemsEntityInterface_m

