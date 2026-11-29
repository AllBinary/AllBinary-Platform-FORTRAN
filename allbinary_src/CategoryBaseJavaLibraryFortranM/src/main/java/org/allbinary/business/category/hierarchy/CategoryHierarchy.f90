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
module CategoryHierarchy_m
  use JR_m
  use HashMap_m
  use CategoryData_m
  use CategoryInterface_m
  use StringUtil_m
  use Integer_m
  use CategoryHierarchyInterface_m
  use Integer_m
  implicit none

  type, extends(CategoryHierarchyInterface) :: CategoryHierarchy
    class(CategoryInterface), pointer :: f_rootCategoryInterface => null()
    class(CategoryInterface), pointer :: f_parentCategoryInterface => null()
    integer(4) :: f_level = 0
  contains
    procedure :: jm_getLevel_0 => CategoryHierarchy_jm_getLevel_0
    procedure :: jm_getLevelString_0 => CategoryHierarchy_jm_getLevelString_0
    procedure :: jm_setLevel_1 => CategoryHierarchy_jm_setLevel_1
    procedure :: jm_setParent_1 => CategoryHierarchy_jm_setParent_1
    procedure :: jm_setRoot_1 => CategoryHierarchy_jm_setRoot_1
    procedure :: jm_getRoot_0 => CategoryHierarchy_jm_getRoot_0
    procedure :: jm_getParent_0 => CategoryHierarchy_jm_getParent_0
  end type


contains

  function CategoryHierarchy_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryHierarchy), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryHierarchy)
      jresult => object
    end select
  end function

  recursive function CategoryHierarchy_jnew_2(j_rootCategoryInterface, j_parentCategoryInterface) result(this)
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryHierarchy), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryHierarchy'
    
    
    
        this%f_level = 0
        call this%jm_setRoot_1(j_rootCategoryInterface)
        call this%jm_setParent_1(j_parentCategoryInterface)
  end function

  recursive function CategoryHierarchy_jnew_3(j_rootCategoryInterface, j_parentCategoryInterface, j_level) result(this)
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    integer(4), value :: j_level
    class(CategoryHierarchy), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryHierarchy'
    
    
    
        this%f_level = j_level
        call this%jm_setRoot_1(j_rootCategoryInterface)
        call this%jm_setParent_1(j_parentCategoryInterface)
  end function

  recursive function CategoryHierarchy_jnew_3b(j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesHashMap) result(this)
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryHierarchy), pointer :: this
    character(len=:), allocatable :: j_levelString
    class(StringUtil), pointer :: jtemp1
    class(CategoryData), pointer :: jtemp2
    integer(4) :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'CategoryHierarchy'
    
    
    
        jtemp2 => CategoryData_jm_getInstance_0()
        jtemp1 => StringUtil_jm_getInstance_0()
        j_levelString = jtemp1%jm_getNonNull_1(JR_toString(j_categoryPropertiesHashMap%jm_get_1(jtemp2%f_LEVEL)))
        jtemp3 = Integer_jm_parseInt_1(j_levelString)
        this%f_level = int(jtemp3, 4)
        call this%jm_setRoot_1(j_rootCategoryInterface)
        call this%jm_setParent_1(j_parentCategoryInterface)
  end function

  recursive function CategoryHierarchy_jm_getLevel_0(this) result(jresult)
    class(CategoryHierarchy), target :: this
    integer(4) :: jresult
        jresult = this%f_level
        return
  end function

  recursive function CategoryHierarchy_jm_getLevelString_0(this) result(jresult)
    class(CategoryHierarchy), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_intString(this%f_level)
        return
  end function

  recursive subroutine CategoryHierarchy_jm_setLevel_1(this, j_level)
    class(CategoryHierarchy), target :: this
    integer(4), value :: j_level
        this%f_level = j_level
  end subroutine

  recursive subroutine CategoryHierarchy_jm_setParent_1(this, j_categoryInterface)
    class(CategoryHierarchy), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
        this%f_parentCategoryInterface => j_categoryInterface
  end subroutine

  recursive subroutine CategoryHierarchy_jm_setRoot_1(this, j_categoryInterface)
    class(CategoryHierarchy), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
        this%f_rootCategoryInterface => j_categoryInterface
  end subroutine

  recursive function CategoryHierarchy_jm_getRoot_0(this) result(jresult)
    class(CategoryHierarchy), target :: this
    class(CategoryInterface), pointer :: jresult
        jresult => this%f_rootCategoryInterface
        return
  end function

  recursive function CategoryHierarchy_jm_getParent_0(this) result(jresult)
    class(CategoryHierarchy), target :: this
    class(CategoryInterface), pointer :: jresult
        jresult => this%f_parentCategoryInterface
        return
  end function
end module CategoryHierarchy_m

