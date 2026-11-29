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
! package org.allbinary.business.category.hierarchy
module CategoryHierarchyInterface_m
  use JR_m
  use CategoryInterface_m
  implicit none

  type, extends(JObject) :: CategoryHierarchyInterface
  contains
    procedure :: jm_getLevel_0 => CategoryHierarchyInterface_jm_getLevel_0
    procedure :: jm_getLevelString_0 => CategoryHierarchyInterface_jm_getLevelString_0
    procedure :: jm_getRoot_0 => CategoryHierarchyInterface_jm_getRoot_0
    procedure :: jm_getParent_0 => CategoryHierarchyInterface_jm_getParent_0
    procedure :: jm_setLevel_1 => CategoryHierarchyInterface_jm_setLevel_1
    procedure :: jm_setRoot_1 => CategoryHierarchyInterface_jm_setRoot_1
    procedure :: jm_setParent_1 => CategoryHierarchyInterface_jm_setParent_1
  end type


contains

  function CategoryHierarchyInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryHierarchyInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryHierarchyInterface)
      jresult => object
    end select
  end function

  function CategoryHierarchyInterface_jnew_0() result(this)
    class(CategoryHierarchyInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryHierarchyInterface'
  end function

  recursive function CategoryHierarchyInterface_jm_getLevel_0(this) result(jresult)
    class(CategoryHierarchyInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: CategoryHierarchyInterface.getLevel'
  end function

  recursive function CategoryHierarchyInterface_jm_getLevelString_0(this) result(jresult)
    class(CategoryHierarchyInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: CategoryHierarchyInterface.getLevelString'
  end function

  recursive function CategoryHierarchyInterface_jm_getRoot_0(this) result(jresult)
    class(CategoryHierarchyInterface), target :: this
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryHierarchyInterface.getRoot'
  end function

  recursive function CategoryHierarchyInterface_jm_getParent_0(this) result(jresult)
    class(CategoryHierarchyInterface), target :: this
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryHierarchyInterface.getParent'
  end function

  recursive subroutine CategoryHierarchyInterface_jm_setLevel_1(this, j_level)
    class(CategoryHierarchyInterface), target :: this
    integer(4), value :: j_level
    error stop 'AbstractMethodError: CategoryHierarchyInterface.setLevel'
  end subroutine

  recursive subroutine CategoryHierarchyInterface_jm_setRoot_1(this, j_categoryInterface)
    class(CategoryHierarchyInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    error stop 'AbstractMethodError: CategoryHierarchyInterface.setRoot'
  end subroutine

  recursive subroutine CategoryHierarchyInterface_jm_setParent_1(this, j_categoryInterface)
    class(CategoryHierarchyInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    error stop 'AbstractMethodError: CategoryHierarchyInterface.setParent'
  end subroutine
end module CategoryHierarchyInterface_m

