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
! package org.allbinary.business.category.properties.root.store
module RootStoreCategoryProperties_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CategoryData_m
  use CategoryUtil_m
  use CategoryHierarchyInterface_m
  use CategoryPropertiesInterface_m
  use RootCategoryPropertiesInterface_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use URLGLOBALS_m
  use StdUtil_m
  use LogUtil_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  implicit none

  type, extends(RootCategoryPropertiesInterface) :: RootStoreCategoryProperties
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbPathData), pointer :: f_pathData => null()
    class(AbPath), pointer :: f_fileAbPath => null()
    class(AbPath), pointer :: f_abPath => null()
    character(len=:), allocatable :: f_category
    logical :: f_isRealRoot = .false.
    class(AbPath), pointer :: f_webAppAbPath => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_initPath_0 => RootStoreCategoryProperties_jm_initPath_0
    procedure :: jm_isRealRoot_0 => RootStoreCategoryProperties_jm_isRealRoot_0
    procedure :: jm_isRoot_0 => RootStoreCategoryProperties_jm_isRoot_0
    procedure :: jm_getKey_0 => RootStoreCategoryProperties_jm_getKey_0
    procedure :: jm_setPath_1 => RootStoreCategoryProperties_jm_setPath_1
    procedure :: jm_setRootFilePath_1 => RootStoreCategoryProperties_jm_setRootFilePath_1
    procedure :: jm_getRootFilePath_0 => RootStoreCategoryProperties_jm_getRootFilePath_0
    procedure :: jm_getValue_0 => RootStoreCategoryProperties_jm_getValue_0
    procedure :: jm_getWebAppPath_0 => RootStoreCategoryProperties_jm_getWebAppPath_0
    procedure :: jm_getPath_1 => RootStoreCategoryProperties_jm_getPath_1
    procedure :: jm_getFileName_0 => RootStoreCategoryProperties_jm_getFileName_0
    procedure :: jm_setValue_1 => RootStoreCategoryProperties_jm_setValue_1
    procedure :: jm_isValid_0 => RootStoreCategoryProperties_jm_isValid_0
    procedure :: jm_toHashMap_0 => RootStoreCategoryProperties_jm_toHashMap_0
    procedure :: jm_toVector_0 => RootStoreCategoryProperties_jm_toVector_0
    procedure :: jm_toValidationInfoDoc_0 => RootStoreCategoryProperties_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => RootStoreCategoryProperties_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => RootStoreCategoryProperties_jm_validationInfo_0
    procedure :: jm_log_0 => RootStoreCategoryProperties_jm_log_0
  end type

  ! RootStoreCategoryProperties used as a CategoryPropertiesInterface
  type, extends(CategoryPropertiesInterface) :: RootStoreCategoryProperties_jas_CategoryPropertiesInterface
    class(RootStoreCategoryProperties), pointer :: jtarget => null()
  contains
    procedure :: jm_isRealRoot_0 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_6da4b2ee
    procedure :: jm_isRoot_0 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_187af230
    procedure :: jm_getValue_0 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_6a589c3f
    procedure :: jm_getWebAppPath_0 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_d4c8d1e6
    procedure :: jm_getPath_1 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_f0f2839a
    procedure :: jm_getFileName_0 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_85d1339b
    procedure :: jm_setValue_1 => RootStoreCategoryProperties_jas_CategoryPropertiesInte_ddc9e9b4
  end type


contains

  function RootStoreCategoryProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootStoreCategoryProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootStoreCategoryProperties)
      jresult => object
    class is (RootStoreCategoryProperties_jas_CategoryPropertiesInterface)
      jresult => object%jtarget
    end select
  end function

  function RootStoreCategoryProperties_jas_CategoryPropertiesInte_c728c7ff(object) result(jresult)
    class(RootStoreCategoryProperties), target :: object
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RootStoreCategoryProperties'
    jresult%jtarget => object
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_6da4b2ee(this) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isRealRoot_0()
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_187af230(this) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isRoot_0()
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_6a589c3f(this) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getValue_0()
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_d4c8d1e6(this) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    class(AbPath), pointer :: jresult
    jresult => this%jtarget%jm_getWebAppPath_0()
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_f0f2839a(this, j_categoryHierarchyInterface) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    class(AbPath), pointer :: jresult
    jresult => this%jtarget%jm_getPath_1(j_categoryHierarchyInterface)
  end function

  recursive function RootStoreCategoryProperties_jas_CategoryPropertiesInte_85d1339b(this) result(jresult)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getFileName_0()
  end function

  recursive subroutine RootStoreCategoryProperties_jas_CategoryPropertiesInte_ddc9e9b4(this, j_value)
    class(RootStoreCategoryProperties_jas_CategoryPropertiesInterface), target :: this
    character(len=*), intent(in) :: j_value
    call this%jtarget%jm_setValue_1(j_value)
  end subroutine

  recursive function RootStoreCategoryProperties_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(RootStoreCategoryProperties), pointer :: this
    class(CategoryData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RootStoreCategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_pathData => AbPathData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_abPath => AbPath_jm_createAbPath_0()
        jtemp1 => CategoryData_jm_getInstance_0()
        this%f_category = jtemp1%f_ROOTCATEGORY
        this%f_isRealRoot = .true.
        call this%jm_initPath_0()
        call this%jm_log_0()
  end function

  recursive function RootStoreCategoryProperties_jnew_2(j_transformInfoInterface, j_categoryAbPath) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_categoryAbPath
    class(RootStoreCategoryProperties), pointer :: this
    class(StringValidationUtil), pointer :: jtemp2
    class(CategoryData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RootStoreCategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_pathData => AbPathData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        this%f_abPath => j_categoryAbPath
        this%f_category = this%f_pathData%jm_getNameFromPath_1(j_categoryAbPath%jm_toString_0())
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if (jtemp2%jm_isEmpty_1(this%f_category)) then
            this%f_isRealRoot = .true.
            jtemp3 => CategoryData_jm_getInstance_0()
            this%f_category = jtemp3%f_ROOTCATEGORY
        end if
        call this%jm_initPath_0()
        call this%jm_log_0()
  end function

  recursive function RootStoreCategoryProperties_jnew_2b(j_transformInfoInterface, j_node) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Node), target, optional :: j_node
    class(RootStoreCategoryProperties), pointer :: this
    character(len=:), allocatable :: j_categoryPath
    class(StringUtil), pointer :: jtemp4
    class(StringValidationUtil), pointer :: jtemp5
    class(CategoryData), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RootStoreCategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_pathData => AbPathData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        j_categoryPath = CategoryUtil_jm_getNameFromNode_1(j_node)
        jtemp4 => StringUtil_jm_getInstance_0()
        this%f_abPath => AbPath_jnew_2(j_categoryPath, jtemp4%f_EMPTY_STRING)
        this%f_category = this%f_pathData%jm_getNameFromPath_1(j_categoryPath)
        jtemp5 => StringValidationUtil_jm_getInstance_0()
        if (jtemp5%jm_isEmpty_1(this%f_category)) then
            this%f_isRealRoot = .true.
            jtemp6 => CategoryData_jm_getInstance_0()
            this%f_category = jtemp6%f_ROOTCATEGORY
        end if
        call this%jm_initPath_0()
        call this%jm_log_0()
  end function

  recursive function RootStoreCategoryProperties_jnew_2c(j_transformInfoInterface, j_categoryPropertiesHashMap) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(RootStoreCategoryProperties), pointer :: this
    character(len=:), allocatable :: j_categoryPath
    class(CategoryData), pointer :: jtemp7
    class(StringUtil), pointer :: jtemp8
    class(StringValidationUtil), pointer :: jtemp9
    class(CategoryData), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RootStoreCategoryProperties'
    this%f_category = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_pathData => AbPathData_jm_getInstance_0()
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        jtemp7 => CategoryData_jm_getInstance_0()
        j_categoryPath = JR_toString(j_categoryPropertiesHashMap%jm_get_1(jtemp7%f_NAME))
        jtemp8 => StringUtil_jm_getInstance_0()
        this%f_abPath => AbPath_jnew_2(j_categoryPath, jtemp8%f_EMPTY_STRING)
        this%f_category = this%f_pathData%jm_getNameFromPath_1(j_categoryPath)
        jtemp9 => StringValidationUtil_jm_getInstance_0()
        if (jtemp9%jm_isEmpty_1(this%f_category)) then
            this%f_isRealRoot = .true.
            jtemp10 => CategoryData_jm_getInstance_0()
            this%f_category = jtemp10%f_ROOTCATEGORY
        end if
        call this%jm_initPath_0()
        call this%jm_log_0()
  end function

  recursive subroutine RootStoreCategoryProperties_jm_initPath_0(this)
    class(RootStoreCategoryProperties), target :: this
    class(TransformInfoHttpInterface), pointer :: j_transformInfoHttpStoreInterface
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_postPath
    class(HttpServletRequest), pointer :: j_httpServletRequest
    class(PageContext), pointer :: jtemp11
    class(StringUtil), pointer :: jtemp12
    class(StringUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoHttpStoreInterface => TransformInfoHttpInterface_jcast(this%f_transformInfoInterface)
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_transformInfoHttpStoreInterface%jm_getStoreName_0())
        j_postPath = (j_storeFrontInterface%jm_getCurrentHostNamePath_0() // j_storeFrontInterface%jm_getCategoryPath_0())
        jtemp11 => j_transformInfoHttpStoreInterface%jm_getPageContext_0()
        j_httpServletRequest => HttpServletRequest_jcast(jtemp11%jm_getRequest_0())
        jtemp12 => StringUtil_jm_getInstance_0()
        this%f_webAppAbPath => AbPath_jnew_2((j_httpServletRequest%jm_getContextPath_0() // j_postPath), jtemp12%f_EMPTY_STRING)
        jtemp13 => StringUtil_jm_getInstance_0()
        call this%jm_setRootFilePath_1(AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // j_postPath), jtemp13%f_EMPTY_STRING))
  end subroutine

  recursive function RootStoreCategoryProperties_jm_isRealRoot_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    logical :: jresult
        jresult = this%f_isRealRoot
        return
  end function

  recursive function RootStoreCategoryProperties_jm_isRoot_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RootStoreCategoryProperties_jm_getKey_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getValue_0()
        return
  end function

  recursive subroutine RootStoreCategoryProperties_jm_setPath_1(this, j_path)
    class(RootStoreCategoryProperties), target :: this
    class(AbPath), target, optional :: j_path
        this%f_abPath => j_path
  end subroutine

  recursive subroutine RootStoreCategoryProperties_jm_setRootFilePath_1(this, j_value)
    class(RootStoreCategoryProperties), target :: this
    class(AbPath), target, optional :: j_value
        this%f_fileAbPath => j_value
  end subroutine

  recursive function RootStoreCategoryProperties_jm_getRootFilePath_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(AbPath), pointer :: jresult
        jresult => this%f_fileAbPath
        return
  end function

  recursive function RootStoreCategoryProperties_jm_getValue_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_category
        return
  end function

  recursive function RootStoreCategoryProperties_jm_getWebAppPath_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(AbPath), pointer :: jresult
        jresult => this%f_webAppAbPath
        return
  end function

  recursive function RootStoreCategoryProperties_jm_getPath_1(this, j_categoryHierarchyInterface) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(CategoryHierarchyInterface), target, optional :: j_categoryHierarchyInterface
    class(AbPath), pointer :: jresult
        jresult => this%f_abPath
        return
  end function

  recursive function RootStoreCategoryProperties_jm_getFileName_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    character(len=:), allocatable :: jresult
    class(AbPathData), pointer :: jtemp14
    class(CategoryData), pointer :: jtemp15
        jtemp14 => AbPathData_jm_getInstance_0()
        jtemp15 => CategoryData_jm_getInstance_0()
        jresult = ((JR_toString(this%jm_getValue_0()) // jtemp14%f_EXTENSION_SEP) // jtemp15%f_UNCRYPTED_EXTENSION)
        return
  end function

  recursive subroutine RootStoreCategoryProperties_jm_setValue_1(this, j_value)
    class(RootStoreCategoryProperties), target :: this
    character(len=*), intent(in) :: j_value
        this%f_category = j_value
  end subroutine

  recursive function RootStoreCategoryProperties_jm_isValid_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function RootStoreCategoryProperties_jm_toHashMap_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_categoryHashMap
    class(StdUtil), pointer :: jtemp16
    class(CategoryData), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => StdUtil_jm_getInstance_0()
        j_categoryHashMap => jtemp16%jm_createHashMap_0()
        jtemp17 => CategoryData_jm_getInstance_0()
        jdiscardRef => j_categoryHashMap%jm_put_2(jtemp17%f_NAME, this%jm_getValue_0())
        jresult => j_categoryHashMap
        return
  end function

  recursive function RootStoreCategoryProperties_jm_toVector_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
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
        j_categoryVector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_categoryVector%jm_add_1(this%jm_getValue_0())
        jresult => j_categoryVector
        return
  end function

  recursive function RootStoreCategoryProperties_jm_toValidationInfoDoc_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function RootStoreCategoryProperties_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function RootStoreCategoryProperties_jm_validationInfo_0(this) result(jresult)
    class(RootStoreCategoryProperties), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive subroutine RootStoreCategoryProperties_jm_log_0(this)
    class(RootStoreCategoryProperties), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N76373 => LogConfigTypes_jstatic_LOGGING())
        jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76373%jm_contains_1(jtemp18%f_CATEGORY)) then
            jtemp25 => StringMaker_jnew_0()
            jtemp24 => jtemp25%jm_append_1('filePath = ')
            jtemp23 => jtemp24%jm_append_1(this%f_fileAbPath%jm_toString_0())
            jtemp22 => jtemp23%jm_append_1(JR_unescape('\npath = '))
            jtemp21 => jtemp22%jm_append_1(this%f_abPath%jm_toString_0())
            jtemp20 => jtemp21%jm_append_1(JR_unescape('\ncategory = '))
            jtemp19 => jtemp20%jm_append_1(this%f_category)
            call this%f_logUtil%jm_putF_3(jtemp19%jm_toString_0(), this, 'log()')
        end if
        end associate
  end subroutine
end module RootStoreCategoryProperties_m

