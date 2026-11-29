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
! package org.allbinary.data.tables.user.commerce.inventory.item.special
module SpecialItemsEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: SpecialItemsEntityInterface
  contains
    procedure :: jm_delete_1 => SpecialItemsEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => SpecialItemsEntityInterface_jm_insert_1
    procedure :: jm_update_1 => SpecialItemsEntityInterface_jm_update_1
  end type


contains

  function SpecialItemsEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpecialItemsEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpecialItemsEntityInterface)
      jresult => object
    end select
  end function

  function SpecialItemsEntityInterface_jnew_0() result(this)
    class(SpecialItemsEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'SpecialItemsEntityInterface'
  end function

  recursive subroutine SpecialItemsEntityInterface_jm_delete_1(this, j_value)
    class(SpecialItemsEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: SpecialItemsEntityInterface.delete'
  end subroutine

  recursive subroutine SpecialItemsEntityInterface_jm_insert_1(this, j_values)
    class(SpecialItemsEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: SpecialItemsEntityInterface.insert'
  end subroutine

  recursive subroutine SpecialItemsEntityInterface_jm_update_1(this, j_updatedValues)
    class(SpecialItemsEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: SpecialItemsEntityInterface.update'
  end subroutine
end module SpecialItemsEntityInterface_m

