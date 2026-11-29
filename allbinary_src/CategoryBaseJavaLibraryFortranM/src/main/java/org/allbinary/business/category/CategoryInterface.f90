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
module CategoryInterface_m
  use JR_m
  use BasicArrayList_m
  use CategoryHierarchyInterface_m
  use CategoryPropertiesInterface_m
  use TableMappingInterface_m
  use ValidationInterface_m
  use AbPath_m
  implicit none

  type, extends(TableMappingInterface) :: CategoryInterface
  contains
    procedure :: jm_getChildNodes_0 => CategoryInterface_jm_getChildNodes_0
    procedure :: jm_addChildProperty_1 => CategoryInterface_jm_addChildProperty_1
    procedure :: jm_addChild_1 => CategoryInterface_jm_addChild_1
    procedure :: jm_removeChild_1 => CategoryInterface_jm_removeChild_1
    procedure :: jm_isLeaf_0 => CategoryInterface_jm_isLeaf_0
    procedure :: jm_getProperties_0 => CategoryInterface_jm_getProperties_0
    procedure :: jm_setProperties_1 => CategoryInterface_jm_setProperties_1
    procedure :: jm_getHierarchy_0 => CategoryInterface_jm_getHierarchy_0
    procedure :: jm_setHierarchy_1 => CategoryInterface_jm_setHierarchy_1
    procedure :: jm_getPath_0 => CategoryInterface_jm_getPath_0
    procedure :: jm_getFilePath_0 => CategoryInterface_jm_getFilePath_0
    procedure :: jm_getWebAppPath_0 => CategoryInterface_jm_getWebAppPath_0
    procedure :: jm_getRootFilePath_0 => CategoryInterface_jm_getRootFilePath_0
    procedure :: jm_log_0 => CategoryInterface_jm_log_0
  end type


contains

  function CategoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryInterface)
      jresult => object
    end select
  end function

  function CategoryInterface_jnew_0() result(this)
    class(CategoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryInterface'
  end function

  recursive function CategoryInterface_jm_getChildNodes_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getChildNodes'
  end function

  recursive function CategoryInterface_jm_addChildProperty_1(this, j_categoryPropertiesInterface) result(jresult)
    class(CategoryInterface), target :: this
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
    logical :: jresult
    error stop 'AbstractMethodError: CategoryInterface.addChildProperty'
  end function

  recursive function CategoryInterface_jm_addChild_1(this, j_categoryInterface) result(jresult)
    class(CategoryInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    logical :: jresult
    error stop 'AbstractMethodError: CategoryInterface.addChild'
  end function

  recursive function CategoryInterface_jm_removeChild_1(this, j_categoryInterface) result(jresult)
    class(CategoryInterface), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    logical :: jresult
    error stop 'AbstractMethodError: CategoryInterface.removeChild'
  end function

  recursive function CategoryInterface_jm_isLeaf_0(this) result(jresult)
    class(CategoryInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: CategoryInterface.isLeaf'
  end function

  recursive function CategoryInterface_jm_getProperties_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(CategoryPropertiesInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getProperties'
  end function

  recursive subroutine CategoryInterface_jm_setProperties_1(this, j_categoryPropertiesInterface)
    class(CategoryInterface), target :: this
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
    error stop 'AbstractMethodError: CategoryInterface.setProperties'
  end subroutine

  recursive function CategoryInterface_jm_getHierarchy_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(CategoryHierarchyInterface), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getHierarchy'
  end function

  recursive subroutine CategoryInterface_jm_setHierarchy_1(this, j_categoryHierarchyInterface)
    class(CategoryInterface), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    error stop 'AbstractMethodError: CategoryInterface.setHierarchy'
  end subroutine

  recursive function CategoryInterface_jm_getPath_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getPath'
  end function

  recursive function CategoryInterface_jm_getFilePath_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getFilePath'
  end function

  recursive function CategoryInterface_jm_getWebAppPath_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getWebAppPath'
  end function

  recursive function CategoryInterface_jm_getRootFilePath_0(this) result(jresult)
    class(CategoryInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryInterface.getRootFilePath'
  end function

  recursive subroutine CategoryInterface_jm_log_0(this)
    class(CategoryInterface), target :: this
    error stop 'AbstractMethodError: CategoryInterface.log'
  end subroutine
end module CategoryInterface_m

