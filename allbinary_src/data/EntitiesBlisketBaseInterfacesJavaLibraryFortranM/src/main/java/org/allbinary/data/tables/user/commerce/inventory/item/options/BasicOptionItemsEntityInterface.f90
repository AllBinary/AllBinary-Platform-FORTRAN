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
module BasicOptionItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: BasicOptionItemsEntityInterface
  contains
    procedure :: jm_delete_1 => BasicOptionItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => BasicOptionItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => BasicOptionItemsEntityInterface_jm_update_1
  end type


contains

  function BasicOptionItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemsEntityInterface)
      jresult => object
    end select
  end function

  function BasicOptionItemsEntityInterface_jnew_0() result(this)
    class(BasicOptionItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicOptionItemsEntityInterface'
  end function

  recursive subroutine BasicOptionItemsEntityInterface_jm_delete_1(this, j_value)
    class(BasicOptionItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: BasicOptionItemsEntityInterface.delete'
  end subroutine

  recursive subroutine BasicOptionItemsEntityInterface_jm_insert_1(this, j_values)
    class(BasicOptionItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: BasicOptionItemsEntityInterface.insert'
  end subroutine

  recursive subroutine BasicOptionItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(BasicOptionItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: BasicOptionItemsEntityInterface.update'
  end subroutine
end module BasicOptionItemsEntityInterface_m

