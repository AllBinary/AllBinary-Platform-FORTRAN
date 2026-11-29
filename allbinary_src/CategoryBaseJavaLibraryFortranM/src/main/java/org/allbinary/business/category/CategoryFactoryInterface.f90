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
! package org.allbinary.business.category
module CategoryFactoryInterface_m
  use JR_m
  use HashMap_m
  use AbPath_m
  use Node_m
  use CategoryInterface_m
  implicit none

  type, extends(JObject) :: CategoryFactoryInterface
  contains
    procedure :: jm_getRootInstance_0 => CategoryFactoryInterface_jm_getRootInstance_0
    procedure :: jm_getRootInstance_1 => CategoryFactoryInterface_jm_getRootInstance_1
    procedure :: jm_getRootInstanceFromNode_1 => CategoryFactoryInterface_jm_getRootInstanceFromNode_1
    procedure :: jm_getInstance_3 => CategoryFactoryInterface_jm_getInstance_3
    procedure :: jm_getInstance_3b => CategoryFactoryInterface_jm_getInstance_3b
    procedure :: jm_getInstance_3c => CategoryFactoryInterface_jm_getInstance_3c
  end type


contains

  function CategoryFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryFactoryInterface)
      jresult => object
    end select
  end function

  function CategoryFactoryInterface_jnew_0() result(this)
    class(CategoryFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryFactoryInterface'
  end function

  recursive function CategoryFactoryInterface_jm_getRootInstance_0(this) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getRootInstance'
  end function

  recursive function CategoryFactoryInterface_jm_getRootInstance_1(this, j_categoryPath) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(AbPath), target, optional :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getRootInstance'
  end function

  recursive function CategoryFactoryInterface_jm_getRootInstanceFromNode_1(this, j_node) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getRootInstanceFromNode'
  end function

  recursive function CategoryFactoryInterface_jm_getInstance_3(this, j_rootCategoryInterface, j_parentCategoryInterface, j_name) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    character(len=*), intent(in) :: j_name
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getInstance'
  end function

  recursive function CategoryFactoryInterface_jm_getInstance_3b(this, j_rootCategoryInterface, j_parentCategoryInterface, j_node) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getInstance'
  end function

  recursive function CategoryFactoryInterface_jm_getInstance_3c(this, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesHashMap) result(jresult)
    class(CategoryFactoryInterface), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryFactoryInterface.getInstance'
  end function
end module CategoryFactoryInterface_m

