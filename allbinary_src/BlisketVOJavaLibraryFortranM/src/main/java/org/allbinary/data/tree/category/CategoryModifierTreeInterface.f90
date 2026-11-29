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
! package org.allbinary.data.tree.category
module CategoryModifierTreeInterface_m
  use JR_m
  use CategoryInterface_m
  implicit none

  type, extends(JObject) :: CategoryModifierTreeInterface
  contains
    procedure :: jm_insert_2 => CategoryModifierTreeInterface_jm_insert_2
    procedure :: jm_delete_2 => CategoryModifierTreeInterface_jm_delete_2
  end type


contains

  function CategoryModifierTreeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryModifierTreeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryModifierTreeInterface)
      jresult => object
    end select
  end function

  function CategoryModifierTreeInterface_jnew_0() result(this)
    class(CategoryModifierTreeInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryModifierTreeInterface'
  end function

  recursive subroutine CategoryModifierTreeInterface_jm_insert_2(this, j_parentCategoryInterface, j_newChildCategoryInterface)
    class(CategoryModifierTreeInterface), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_newChildCategoryInterface
    error stop 'AbstractMethodError: CategoryModifierTreeInterface.insert'
  end subroutine

  recursive subroutine CategoryModifierTreeInterface_jm_delete_2(this, j_parentCategoryInterface, j_newChildCategoryInterface)
    class(CategoryModifierTreeInterface), target :: this
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryInterface), target, optional :: j_newChildCategoryInterface
    error stop 'AbstractMethodError: CategoryModifierTreeInterface.delete'
  end subroutine
end module CategoryModifierTreeInterface_m

