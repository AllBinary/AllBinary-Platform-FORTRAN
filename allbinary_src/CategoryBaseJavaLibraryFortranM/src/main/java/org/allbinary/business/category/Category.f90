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
module Category_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CategoryHierarchy_m
  use CategoryHierarchyInterface_m
  use CategoryPropertiesFactoryInterface_m
  use CategoryPropertiesInterface_m
  use RootCategoryPropertiesInterface_m
  use LogUtil_m
  use AbPath_m
  use StringMaker_m
  use StringUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Integer_m
  use Boolean_m
  use CategoryInterface_m
  use String_m
  use Boolean_m
  implicit none

  type, extends(CategoryInterface) :: Category
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CategoryHierarchyInterface), pointer :: f_categoryHierarchyInterface => null()
    class(CategoryPropertiesInterface), pointer :: f_categoryPropertiesInterface => null()
    class(BasicArrayList), pointer :: f_childCategoryVector => null()
    class(BasicArrayList), pointer :: f_typeVector => null()
    integer(4) :: f_PROPERTIES = 0
    integer(4) :: f_CATEGORY = 0
  contains
    procedure :: jm_getKey_0 => Category_jm_getKey_0
    procedure :: jm_getRootFilePath_0 => Category_jm_getRootFilePath_0
    procedure :: jm_getFilePath_0 => Category_jm_getFilePath_0
    procedure :: jm_getWebAppPath_0 => Category_jm_getWebAppPath_0
    procedure :: jm_getPath_0 => Category_jm_getPath_0
    procedure :: jm_addChildProperty_1 => Category_jm_addChildProperty_1
    procedure :: jm_addChild_1 => Category_jm_addChild_1
    procedure :: jm_getChildNodes_0 => Category_jm_getChildNodes_0
    procedure :: jm_removeChild_1 => Category_jm_removeChild_1
    procedure :: jm_removal_1 => Category_jm_removal_1
    procedure :: jm_removeDuplicateChild_1 => Category_jm_removeDuplicateChild_1
    procedure :: jm_isLeaf_0 => Category_jm_isLeaf_0
    procedure :: jm_getProperties_0 => Category_jm_getProperties_0
    procedure :: jm_setProperties_1 => Category_jm_setProperties_1
    procedure :: jm_getHierarchy_0 => Category_jm_getHierarchy_0
    procedure :: jm_setHierarchy_1 => Category_jm_setHierarchy_1
    procedure :: jm_isValid_0 => Category_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => Category_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => Category_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => Category_jm_validationInfo_0
    procedure :: jm_toHashMap_0 => Category_jm_toHashMap_0
    procedure :: jm_toVector_0 => Category_jm_toVector_0
    procedure :: jm_log_0 => Category_jm_log_0
  end type

  character(len=:), allocatable, save :: Category_jcell_NOT_ROOT
  logical, save :: Category_jset_NOT_ROOT = .false.

contains

  function Category_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Category), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Category)
      jresult => object
    end select
  end function

  function Category_jstatic_NOT_ROOT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. Category_jset_NOT_ROOT) then
      Category_jset_NOT_ROOT = .true.
      Category_jcell_NOT_ROOT = 'This is not the root so it has no file path.'
    end if
    jresult = Category_jcell_NOT_ROOT
  end function

  subroutine Category_jsetstatic_NOT_ROOT(jvalue)
    character(len=*), intent(in) :: jvalue
    Category_jset_NOT_ROOT = .true.
    Category_jcell_NOT_ROOT = jvalue
  end subroutine

  recursive function Category_jnew_1(j_categoryPropertiesFactoryInterface) result(this)
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    class(Category), pointer :: this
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
    this%jclass = 'Category'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    this%f_childCategoryVector => BasicArrayListD_jnew_0()
    this%f_typeVector => BasicArrayListD_jnew_0()
    this%f_PROPERTIES = 1
    this%f_CATEGORY = 0
        associate (jstatic_N71763 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71763%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_CONSTRUCTOR, this, 'Category(CategoryPropertiesFactoryInterface)')
        end if
        end associate
        this%f_categoryPropertiesInterface => j_categoryPropertiesFactoryInterface%jm_getInstance_0()
        this%f_categoryHierarchyInterface => CategoryHierarchyInterface_jcast(CategoryHierarchy_jnew_2(this, this))
        call this%jm_log_0()
  end function

  recursive function Category_jnew_2(j_categoryPropertiesFactoryInterface, j_level) result(this)
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    integer(4), value :: j_level
    class(Category), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Category'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    this%f_childCategoryVector => BasicArrayListD_jnew_0()
    this%f_typeVector => BasicArrayListD_jnew_0()
    this%f_PROPERTIES = 1
    this%f_CATEGORY = 0
        this%f_categoryPropertiesInterface => j_categoryPropertiesFactoryInterface%jm_getInstance_0()
        this%f_categoryHierarchyInterface => CategoryHierarchyInterface_jcast(CategoryHierarchy_jnew_3(this, this, j_level))
        call this%jm_log_0()
  end function

  recursive function Category_jnew_3(j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface) result(this)
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(CategoryPropertiesFactoryInterface), target, optional :: j_categoryPropertiesFactoryInterface
    class(Category), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Category'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    this%f_childCategoryVector => BasicArrayListD_jnew_0()
    this%f_typeVector => BasicArrayListD_jnew_0()
    this%f_PROPERTIES = 1
    this%f_CATEGORY = 0
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(j_categoryPropertiesFactoryInterface%jm_getInstance_0())
        this%f_categoryHierarchyInterface => CategoryHierarchyInterface_jcast(CategoryHierarchy_jnew_2(j_rootCategoryInterface, j_parentCategoryInterface))
        call this%jm_log_0()
  end function

  recursive function Category_jm_getKey_0(this) result(jresult)
    class(Category), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_categoryPropertiesInterface%jm_getKey_0()
        return
  end function

  recursive function Category_jm_getRootFilePath_0(this) result(jresult)
    class(Category), target :: this
    class(AbPath), pointer :: jresult
    class(AbPath), pointer :: j_rootAbPath
    class(CategoryInterface), pointer :: j_categoryInterface
    class(RootCategoryPropertiesInterface), pointer :: j_rootCategoryPropertiesInterface
    class(StringUtil), pointer :: jtemp2
    class(CategoryPropertiesInterface), pointer :: jtemp3
        jtemp2 => StringUtil_jm_getInstance_0()
        j_rootAbPath => AbPath_jnew_2(Category_jstatic_NOT_ROOT(), jtemp2%f_EMPTY_STRING)
        j_categoryInterface => this%f_categoryHierarchyInterface%jm_getRoot_0()
        jtemp3 => j_categoryInterface%jm_getProperties_0()
        if (jtemp3%jm_isRoot_0()) then
            j_rootCategoryPropertiesInterface => RootCategoryPropertiesInterface_jcast(j_categoryInterface%jm_getProperties_0())
            j_rootAbPath => j_rootCategoryPropertiesInterface%jm_getRootFilePath_0()
        end if
        jresult => j_rootAbPath
        return
  end function

  recursive function Category_jm_getFilePath_0(this) result(jresult)
    class(Category), target :: this
    class(AbPath), pointer :: jresult
    class(AbPath), pointer :: jtemp4
    class(AbPath), pointer :: jtemp5
    class(CategoryPropertiesInterface), pointer :: jtemp6
    class(CategoryPropertiesInterface), pointer :: jtemp7
        jtemp6 => this%jm_getProperties_0()
        jtemp4 => this%jm_getRootFilePath_0()
        jtemp5 => jtemp6%jm_getPath_1(this%jm_getHierarchy_0())
        jtemp7 => this%jm_getProperties_0()
        jresult => AbPath_jnew_2((jtemp4%jm_toString_0() // jtemp5%jm_toString_0()), jtemp7%jm_getFileName_0())
        return
  end function

  recursive function Category_jm_getWebAppPath_0(this) result(jresult)
    class(Category), target :: this
    class(AbPath), pointer :: jresult
    class(CategoryInterface), pointer :: j_categoryInterface
    class(CategoryPropertiesInterface), pointer :: jtemp8
        j_categoryInterface => this%f_categoryHierarchyInterface%jm_getRoot_0()
        jtemp8 => j_categoryInterface%jm_getProperties_0()
        jresult => jtemp8%jm_getWebAppPath_0()
        return
  end function

  recursive function Category_jm_getPath_0(this) result(jresult)
    class(Category), target :: this
    class(AbPath), pointer :: jresult
        jresult => this%f_categoryPropertiesInterface%jm_getPath_1(this%f_categoryHierarchyInterface)
        return
  end function

  recursive function Category_jm_addChildProperty_1(this, j_categoryPropertiesInterface) result(jresult)
    class(Category), target :: this
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_typeVector%jm_add_1(this%f_PROPERTIES)
        jresult = this%f_childCategoryVector%jm_add_1(j_categoryPropertiesInterface)
        return
  end function

  recursive function Category_jm_addChild_1(this, j_categoryInterface) result(jresult)
    class(Category), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    logical :: jresult
    class(CategoryHierarchyInterface), pointer :: j_childCategoryHierarchyInterface
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(CategoryHierarchyInterface), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%jm_removeDuplicateChild_1(j_categoryInterface)
        associate (jstatic_N73323 => LogConfigTypes_jstatic_LOGGING())
        jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73323%jm_contains_1(jtemp9%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3('adding', this, 'addChild')
        end if
        end associate
        j_childCategoryHierarchyInterface => j_categoryInterface%jm_getHierarchy_0()
        call j_childCategoryHierarchyInterface%jm_setParent_1(this)
        jtemp10 => this%jm_getHierarchy_0()
        call j_childCategoryHierarchyInterface%jm_setRoot_1(jtemp10%jm_getRoot_0())
        call j_categoryInterface%jm_setHierarchy_1(j_childCategoryHierarchyInterface)
        jdiscardBoolean = this%f_typeVector%jm_add_1(this%f_CATEGORY)
        jresult = this%f_childCategoryVector%jm_add_1(j_categoryInterface)
        return
  end function

  recursive function Category_jm_getChildNodes_0(this) result(jresult)
    class(Category), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_childCategoryVector
        return
  end function

  recursive function Category_jm_removeChild_1(this, j_categoryInterface) result(jresult)
    class(Category), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    logical :: jresult
    class(BasicArrayList), pointer :: j_removalVector
    logical :: j_bool_return
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    class(CategoryInterface), pointer :: j_currentCategoryInterface
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp11
    class(CategoryPropertiesInterface), pointer :: jtemp12
    class(CategoryPropertiesInterface), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_removalVector => BasicArrayListD_jnew_0()
        j_bool_return = .false.
        j_size = this%f_childCategoryVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            if (JR_same(this%f_CATEGORY, this%f_typeVector%jm_get_1(j_index))) then
                j_anyType => this%f_childCategoryVector%jm_get_1(j_index)
                j_currentCategoryInterface => CategoryInterface_jcast(j_anyType)
                jtemp13 => j_categoryInterface%jm_getProperties_0()
                jtemp12 => j_currentCategoryInterface%jm_getProperties_0()
                jtemp11 = jtemp12%jm_getValue_0()
                if ((JR_compareTo(jtemp11, jtemp13%jm_getValue_0()) == 0)) then
                    jdiscardBoolean = j_removalVector%jm_add_1(j_currentCategoryInterface)
                    j_bool_return = .true.
                end if
            end if
            j_index = j_index + 1
        end do
        call this%jm_removal_1(j_removalVector)
        jresult = j_bool_return
        return
  end function

  recursive subroutine Category_jm_removal_1(this, j_removalVector)
    class(Category), target :: this
    class(BasicArrayList), target, optional :: j_removalVector
    integer(4) :: j_removalSize
    class(JObject), pointer :: j_anyType
    integer(4) :: j_objectIndex
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_removalSize = j_removalVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_removalSize))
            j_anyType => j_removalVector%jm_get_1(j_index)
            j_objectIndex = this%f_childCategoryVector%jm_indexOf_1(j_anyType)
            jdiscardBoolean = this%f_typeVector%jm_remove_1(j_objectIndex)
            jdiscardBoolean = this%f_childCategoryVector%jm_remove_1(j_objectIndex)
            j_index = j_index + 1
        end do
  end subroutine

  recursive function Category_jm_removeDuplicateChild_1(this, j_categoryInterface) result(jresult)
    class(Category), target :: this
    class(CategoryInterface), target, optional :: j_categoryInterface
    logical :: jresult
    class(BasicArrayList), pointer :: j_removalVector
    logical :: j_bool_return
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    class(CategoryInterface), pointer :: j_existingCategoryInterface
    class(CategoryPropertiesInterface), pointer :: j_categoryPropertiesInterface
    integer(4) :: j_index
    character(len=:), allocatable :: jtemp14
    class(CategoryPropertiesInterface), pointer :: jtemp15
    character(len=:), allocatable :: jtemp16
    class(CategoryPropertiesInterface), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_removalVector => BasicArrayListD_jnew_0()
        j_bool_return = .false.
        j_size = this%f_childCategoryVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_anyType => this%f_childCategoryVector%jm_get_1(j_index)
            if (JR_same(this%f_PROPERTIES, this%f_typeVector%jm_get_1(j_index))) then
                j_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(j_anyType)
                jtemp17 => j_categoryInterface%jm_getProperties_0()
                jtemp16 = jtemp17%jm_getValue_0()
                if ((JR_compareTo(jtemp16, j_categoryPropertiesInterface%jm_getValue_0()) == 0)) then
                    jdiscardBoolean = j_removalVector%jm_add_1(j_categoryPropertiesInterface)
                    j_bool_return = .true.
                    exit
                end if
            else if (JR_same(this%f_CATEGORY, this%f_typeVector%jm_get_1(j_index))) then
                j_existingCategoryInterface => CategoryInterface_jcast(j_anyType)
                j_categoryPropertiesInterface => j_existingCategoryInterface%jm_getProperties_0()
                jtemp15 => j_categoryInterface%jm_getProperties_0()
                jtemp14 = jtemp15%jm_getValue_0()
                if ((JR_compareTo(jtemp14, j_categoryPropertiesInterface%jm_getValue_0()) == 0)) then
                    jdiscardBoolean = j_removalVector%jm_add_1(j_existingCategoryInterface)
                    j_bool_return = .true.
                    exit
                end if
            end if
            j_index = j_index + 1
        end do
        call this%jm_removal_1(j_removalVector)
        jresult = j_bool_return
        return
  end function

  recursive function Category_jm_isLeaf_0(this) result(jresult)
    class(Category), target :: this
    logical :: jresult
        if ((.not. associated(this%f_childCategoryVector))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        if ((this%f_childCategoryVector%jm_size_0() == 0)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function Category_jm_getProperties_0(this) result(jresult)
    class(Category), target :: this
    class(CategoryPropertiesInterface), pointer :: jresult
        jresult => this%f_categoryPropertiesInterface
        return
  end function

  recursive subroutine Category_jm_setProperties_1(this, j_categoryPropertiesInterface)
    class(Category), target :: this
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
        this%f_categoryPropertiesInterface => j_categoryPropertiesInterface
  end subroutine

  recursive function Category_jm_getHierarchy_0(this) result(jresult)
    class(Category), target :: this
    class(CategoryHierarchyInterface), pointer :: jresult
        jresult => this%f_categoryHierarchyInterface
        return
  end function

  recursive subroutine Category_jm_setHierarchy_1(this, j_categoryHierarchyInterface)
    class(Category), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
        this%f_categoryHierarchyInterface => j_categoryHierarchyInterface
  end subroutine

  recursive function Category_jm_isValid_0(this) result(jresult)
    class(Category), target :: this
    logical :: jresult
    integer(4) :: j_size
    class(JObject), pointer :: j_anyType
    class(CategoryInterface), pointer :: j_categoryInterface
    class(CategoryPropertiesInterface), pointer :: j_categoryPropertiesInterface
    integer(4) :: j_index
    logical :: jtemp18
    logical :: jtemp19
    logical :: jtemp20
        jtemp18 = this%f_categoryPropertiesInterface%jm_isValid_0()
        if ((.not. jtemp18)) then
            jresult = .false.
            return
        end if
        j_size = this%f_childCategoryVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_anyType => this%f_childCategoryVector%jm_get_1(j_index)
            if (JR_same(this%f_PROPERTIES, this%f_typeVector%jm_get_1(j_index))) then
                j_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(j_anyType)
                jtemp20 = j_categoryPropertiesInterface%jm_isValid_0()
                if ((.not. jtemp20)) then
                    jresult = .false.
                    return
                end if
            else if (JR_same(this%f_CATEGORY, this%f_typeVector%jm_get_1(j_index))) then
                j_categoryInterface => CategoryInterface_jcast(j_anyType)
                jtemp19 = j_categoryInterface%jm_isValid_0()
                if ((.not. jtemp19)) then
                    jresult = .false.
                    return
                end if
            end if
            j_index = j_index + 1
        end do
        jresult = .true.
        return
  end function

  recursive function Category_jm_toValidationInfoDoc_0(this) result(jresult)
    class(Category), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function Category_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(Category), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function Category_jm_validationInfo_0(this) result(jresult)
    class(Category), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function Category_jm_toHashMap_0(this) result(jresult)
    class(Category), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_categoryHashMap
        j_categoryHashMap => this%f_categoryPropertiesInterface%jm_toHashMap_0()
        jresult => j_categoryHashMap
        return
  end function

  recursive function Category_jm_toVector_0(this) result(jresult)
    class(Category), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_categoryVector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_categoryVector => this%f_categoryPropertiesInterface%jm_toVector_0()
        jdiscardBoolean = j_categoryVector%jm_add_1(this%f_childCategoryVector)
        jresult => j_categoryVector
        return
  end function

  recursive subroutine Category_jm_log_0(this)
    class(Category), target :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp21
    class(AbPath), pointer :: jtemp22
    class(AbPath), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N76922 => LogConfigTypes_jstatic_LOGGING())
        jtemp21 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76922%jm_contains_1(jtemp21%f_CATEGORY)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Category Name: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_categoryPropertiesInterface%jm_getValue_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nPath = '))
            jtemp22 => this%jm_getPath_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp22%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nFile Path: '))
            jtemp23 => this%jm_getFilePath_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp23%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'log()')
        end if
        end associate
  end subroutine
end module Category_m

