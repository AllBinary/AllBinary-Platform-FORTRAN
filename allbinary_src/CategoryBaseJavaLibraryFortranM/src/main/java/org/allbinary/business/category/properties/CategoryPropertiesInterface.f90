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
! package org.allbinary.business.category.properties
module CategoryPropertiesInterface_m
  use JR_m
  use CategoryHierarchyInterface_m
  use TableMappingInterface_m
  use ValidationInterface_m
  use AbPath_m
  implicit none

  type, extends(TableMappingInterface) :: CategoryPropertiesInterface
  contains
    procedure :: jm_setValue_1 => CategoryPropertiesInterface_jm_setValue_1
    procedure :: jm_getValue_0 => CategoryPropertiesInterface_jm_getValue_0
    procedure :: jm_getWebAppPath_0 => CategoryPropertiesInterface_jm_getWebAppPath_0
    procedure :: jm_getPath_1 => CategoryPropertiesInterface_jm_getPath_1
    procedure :: jm_getFileName_0 => CategoryPropertiesInterface_jm_getFileName_0
    procedure :: jm_isRoot_0 => CategoryPropertiesInterface_jm_isRoot_0
    procedure :: jm_isRealRoot_0 => CategoryPropertiesInterface_jm_isRealRoot_0
  end type


contains

  function CategoryPropertiesInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPropertiesInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPropertiesInterface)
      jresult => object
    end select
  end function

  function CategoryPropertiesInterface_jnew_0() result(this)
    class(CategoryPropertiesInterface), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesInterface'
  end function

  recursive subroutine CategoryPropertiesInterface_jm_setValue_1(this, j_value)
    class(CategoryPropertiesInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: CategoryPropertiesInterface.setValue'
  end subroutine

  recursive function CategoryPropertiesInterface_jm_getValue_0(this) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.getValue'
  end function

  recursive function CategoryPropertiesInterface_jm_getWebAppPath_0(this) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.getWebAppPath'
  end function

  recursive function CategoryPropertiesInterface_jm_getPath_1(this, j_categoryHierarchyInterface) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    class(AbPath), pointer :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.getPath'
  end function

  recursive function CategoryPropertiesInterface_jm_getFileName_0(this) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.getFileName'
  end function

  recursive function CategoryPropertiesInterface_jm_isRoot_0(this) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.isRoot'
  end function

  recursive function CategoryPropertiesInterface_jm_isRealRoot_0(this) result(jresult)
    class(CategoryPropertiesInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: CategoryPropertiesInterface.isRealRoot'
  end function
end module CategoryPropertiesInterface_m

