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
! package org.allbinary.business.category.store.theme
module StoreThemeCategoryFactory_m
  use JR_m
  use HashMap_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use CategoryUtil_m
  use CategoryPropertiesFactory_m
  use CategoryPropertiesFactoryInterface_m
  use RootStoreThemeCategoryPropertiesFactory_m
  use LogUtil_m
  use AbPath_m
  use StringUtil_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StoreThemeCategory_m
  implicit none

  type, extends(CategoryFactoryInterface) :: StoreThemeCategoryFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_getRootInstance_0 => StoreThemeCategoryFactory_jm_getRootInstance_0
    procedure :: jm_getRootInstance_1 => StoreThemeCategoryFactory_jm_getRootInstance_1
    procedure :: jm_getRootInstanceFromNode_1 => StoreThemeCategoryFactory_jm_getRootInstanceFromNode_1
    procedure :: jm_getInstance_2 => StoreThemeCategoryFactory_jm_getInstance_2
    procedure :: jm_getInstance_3 => StoreThemeCategoryFactory_jm_getInstance_3
    procedure :: jm_getInstance_2b => StoreThemeCategoryFactory_jm_getInstance_2b
    procedure :: jm_getInstance_3b => StoreThemeCategoryFactory_jm_getInstance_3b
    procedure :: jm_getInstance_2c => StoreThemeCategoryFactory_jm_getInstance_2c
    procedure :: jm_getInstance_3c => StoreThemeCategoryFactory_jm_getInstance_3c
  end type


contains

  function StoreThemeCategoryFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreThemeCategoryFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreThemeCategoryFactory)
      jresult => object
    end select
  end function

  recursive function StoreThemeCategoryFactory_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreThemeCategoryFactory), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreThemeCategoryFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        associate (jstatic_N71016 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71016%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
        end if
        end associate
        this%f_transformInfoInterface => j_transformInfoInterface
  end function

  recursive function StoreThemeCategoryFactory_jm_getRootInstance_0(this) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreThemeCategoryPropertiesFactory_jnew_1(this%f_transformInfoInterface))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_3(this%f_transformInfoInterface, j_categoryPropertiesFactoryInterface, 0))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getRootInstance_1(this, j_categoryPath) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(AbPath), target, optional :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
    integer(4) :: j_level
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_level = CategoryUtil_jm_getPathLevel_1(j_categoryPath)
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreThemeCategoryPropertiesFactory_jnew_2(this%f_transformInfoInterface, j_categoryPath))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_3(this%f_transformInfoInterface, j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getRootInstanceFromNode_1(this, j_node) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(AbPath), pointer :: j_categoryPath
    integer(4) :: j_level
    class(StringUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreThemeCategoryPropertiesFactory_jnew_2(this%f_transformInfoInterface, j_node))
            jtemp4 => StringUtil_jm_getInstance_0()
            j_categoryPath => AbPath_jnew_2(CategoryUtil_jm_getNameFromNode_1(j_node), jtemp4%f_EMPTY_STRING)
            j_level = CategoryUtil_jm_getPathLevel_1(j_categoryPath)
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_4(this%f_transformInfoInterface, j_node, j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_2(this, j_categoryPath, j_level) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    character(len=*), intent(in) :: j_categoryPath
    integer(4), value :: j_level
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryPath))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_3(this%f_transformInfoInterface, j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_3(this, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPath) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    character(len=*), intent(in) :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryPath))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_4(this%f_transformInfoInterface, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_2b(this, j_node, j_level) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(Node), target, optional :: j_node
    integer(4), value :: j_level
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_node))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_3(this%f_transformInfoInterface, j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_3b(this, j_rootCategoryInterface, j_parentCategoryInterface, j_node) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_node))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_4(this%f_transformInfoInterface, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_2c(this, j_categoryPropertiesHashMap, j_level) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    integer(4), value :: j_level
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryPropertiesHashMap))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_3(this%f_transformInfoInterface, j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreThemeCategoryFactory_jm_getInstance_3c(this, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesHashMap) result(jresult)
    class(StoreThemeCategoryFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryPropertiesHashMap))
            jresult => CategoryInterface_jcast(StoreThemeCategory_jnew_4(this%f_transformInfoInterface, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function
end module StoreThemeCategoryFactory_m

