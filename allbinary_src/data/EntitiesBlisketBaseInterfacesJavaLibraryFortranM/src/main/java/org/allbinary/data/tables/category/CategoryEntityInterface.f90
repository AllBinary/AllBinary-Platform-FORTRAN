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
! package org.allbinary.data.tables.category
module CategoryEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  implicit none

  type, extends(BasicDataTableInterface) :: CategoryEntityInterface
  contains
    procedure :: jm_delete_1 => CategoryEntityInterface_jm_delete_1
    procedure :: jm_insert_1 => CategoryEntityInterface_jm_insert_1
    procedure :: jm_update_1 => CategoryEntityInterface_jm_update_1
  end type


contains

  function CategoryEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryEntityInterface)
      jresult => object
    end select
  end function

  function CategoryEntityInterface_jnew_0() result(this)
    class(CategoryEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryEntityInterface'
  end function

  recursive subroutine CategoryEntityInterface_jm_delete_1(this, j_value)
    class(CategoryEntityInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: CategoryEntityInterface.delete'
  end subroutine

  recursive subroutine CategoryEntityInterface_jm_insert_1(this, j_values)
    class(CategoryEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: CategoryEntityInterface.insert'
  end subroutine

  recursive subroutine CategoryEntityInterface_jm_update_1(this, j_updatedValues)
    class(CategoryEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: CategoryEntityInterface.update'
  end subroutine
end module CategoryEntityInterface_m

