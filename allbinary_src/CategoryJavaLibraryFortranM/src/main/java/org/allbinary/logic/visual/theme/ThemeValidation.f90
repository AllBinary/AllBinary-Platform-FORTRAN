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
! package org.allbinary.logic.visual.theme
module ThemeValidation_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CategoryData_m
  use CategoryFactoryInterface_m
  use StoreThemeCategoryFactory_m
  use StoreThemeCategoryInterface_m
  use CategoryLoaderFactory_m
  use CategoryLoaderInterface_m
  use DomData_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use DomDocumentHelper_m
  use StdUtil_m
  use LogUtil_m
  use AbSqlData_m
  use CryptFileReader_m
  use ValidationInterface_m
  use AbPath_m
  use AbPathData_m
  use PathUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use CompositeTransformInfoInterface_m
  use TransformInfoInterface_m
  use CssStyleValidation_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use ThemeInterface_m
  use ThemeData_m
  use Boolean_m
  implicit none

  type, extends(ThemeInterface) :: ThemeValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
    class(ValidationInterface), pointer :: f_styleValidationInterface => null()
    character(len=:), allocatable :: f_themeName
    character(len=:), allocatable :: f_themePreviewImageName
    class(AbPath), pointer :: f_webAppAbPath => null()
    class(AbPath), pointer :: f_categoryAbPath => null()
    class(AbPath), pointer :: f_fileAbPath => null()
  contains
    procedure :: jm_init_0 => ThemeValidation_jm_init_0
    procedure :: jm_init_1 => ThemeValidation_jm_init_1
    procedure :: jm_getTransformInfoInterface_0 => ThemeValidation_jm_getTransformInfoInterface_0
    procedure :: jm_getName_0 => ThemeValidation_jm_getName_0
    procedure :: jm_getPreviewImageName_0 => ThemeValidation_jm_getPreviewImageName_0
    procedure :: jm_getPreviewImagePath_0 => ThemeValidation_jm_getPreviewImagePath_0
    procedure :: jm_getPath_0 => ThemeValidation_jm_getPath_0
    procedure :: jm_getCssStyleValidation_0 => ThemeValidation_jm_getCssStyleValidation_0
    procedure :: jm_isValid_0 => ThemeValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => ThemeValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ThemeValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ThemeValidation_jm_toValidationInfoNode_1
    procedure :: jm_getKey_0 => ThemeValidation_jm_getKey_0
    procedure :: jm_toVector_0 => ThemeValidation_jm_toVector_0
    procedure :: jm_toHashMap_0 => ThemeValidation_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => ThemeValidation_jm_toXmlNode_1
  end type

  ! ThemeValidation used as a ValidationInterface
  type, extends(ValidationInterface) :: ThemeValidation_jas_ValidationInterface
    class(ThemeValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => ThemeValidation_jas_ValidationInterface_jm_isValid_0
    procedure :: jm_validationInfo_0 => ThemeValidation_jas_ValidationInterface_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ThemeValidation_jas_ValidationInterface_jm_toValidatio_c76eb98a
    procedure :: jm_toValidationInfoNode_1 => ThemeValidation_jas_ValidationInterface_jm_toValidatio_37797eb3
  end type

  ! ThemeValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: ThemeValidation_jas_DomNodeInterface
    class(ThemeValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => ThemeValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type

  ! ThemeValidation used as a CompositeTransformInfoInterface
  type, extends(CompositeTransformInfoInterface) :: ThemeValidation_jas_CompositeTransformInfoInterface
    class(ThemeValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_getTransformInfoInterface_0 => ThemeValidation_jas_CompositeTransformInfoInterface_jm_fc66e563
  end type


contains

  function ThemeValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemeValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemeValidation)
      jresult => object
    class is (ThemeValidation_jas_ValidationInterface)
      jresult => object%jtarget
    class is (ThemeValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    class is (ThemeValidation_jas_CompositeTransformInfoInterface)
      jresult => object%jtarget
    end select
  end function

  function ThemeValidation_jas_ValidationInterface_jnew(object) result(jresult)
    class(ThemeValidation), target :: object
    class(ThemeValidation_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ThemeValidation'
    jresult%jtarget => object
  end function

  recursive function ThemeValidation_jas_ValidationInterface_jm_isValid_0(this) result(jresult)
    class(ThemeValidation_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function ThemeValidation_jas_ValidationInterface_jm_validationInfo_0(this) result(jresult)
    class(ThemeValidation_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function ThemeValidation_jas_ValidationInterface_jm_toValidatio_c76eb98a(this) result(jresult)
    class(ThemeValidation_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function ThemeValidation_jas_ValidationInterface_jm_toValidatio_37797eb3(this, j_document) result(jresult)
    class(ThemeValidation_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  function ThemeValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(ThemeValidation), target :: object
    class(ThemeValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ThemeValidation'
    jresult%jtarget => object
  end function

  recursive function ThemeValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ThemeValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  function ThemeValidation_jas_CompositeTransformInfoInterface_jnew(object) result(jresult)
    class(ThemeValidation), target :: object
    class(ThemeValidation_jas_CompositeTransformInfoInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ThemeValidation'
    jresult%jtarget => object
  end function

  recursive function ThemeValidation_jas_CompositeTransformInfoInterface_jm_fc66e563(this) result(jresult)
    class(ThemeValidation_jas_CompositeTransformInfoInterface), target :: this
    class(TransformInfoInterface), pointer :: jresult
    jresult => this%jtarget%jm_getTransformInfoInterface_0()
  end function

  recursive function ThemeValidation_jnew_3(j_transformInfoInterface, j_cssStyleValidation, j_categoryThemePath) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(CssStyleValidation), target, optional :: j_cssStyleValidation
    character(len=*), intent(in) :: j_categoryThemePath
    class(ThemeValidation), pointer :: this
    class(AbPathData), pointer :: j_pathData
    class(PathUtil), pointer :: j_pathUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ThemeValidation'
    this%f_themeName = ''
    this%f_themePreviewImageName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        j_pathData => AbPathData_jm_getInstance_0()
        j_pathUtil => PathUtil_jm_getInstance_0()
        this%f_categoryAbPath => j_pathUtil%jm_removeNameFromPath_1(j_categoryThemePath)
        this%f_themeName = j_pathData%jm_getNameFromPath_1(j_categoryThemePath)
        this%f_styleValidationInterface => j_cssStyleValidation
        call this%jm_init_0()
  end function

  recursive function ThemeValidation_jnew_2(j_transformInfoInterface, j_hashMap) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HashMap), target, optional :: j_hashMap
    class(ThemeValidation), pointer :: this
    class(AbPath), pointer :: j_categoryThemeAbPath
    class(AbPathData), pointer :: j_pathData
    class(PathUtil), pointer :: j_pathUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(ThemeData), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ThemeValidation'
    this%f_themeName = ''
    this%f_themePreviewImageName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
        jtemp1 => ThemeData_jm_getInstance_0()
        jtemp2 => StringUtil_jm_getInstance_0()
        j_categoryThemeAbPath => AbPath_jnew_2(JR_toString(j_hashMap%jm_get_1(jtemp1%f_PATH)), jtemp2%f_EMPTY_STRING)
        j_pathData => AbPathData_jm_getInstance_0()
        j_pathUtil => PathUtil_jm_getInstance_0()
        this%f_categoryAbPath => j_pathUtil%jm_removeNameFromPath_1(j_categoryThemeAbPath%jm_toString_0())
        this%f_themeName = j_pathData%jm_getNameFromPath_1(j_categoryThemeAbPath%jm_toString_0())
        associate (jstatic_N74308 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74308%jm_contains_1(jtemp3%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('CategoryThemePath: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_categoryThemeAbPath%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' & CategoryPath: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_categoryAbPath%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' & ThemeName: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_themeName)
            call this%f_logUtil%jm_putF_3('Http Request Constructor', this, j_stringBuffer%jm_toString_0())
        end if
        end associate
        call this%jm_init_0()
  end function

  recursive function ThemeValidation_jnew_2b(j_storeThemeCategoryInterface, j_node) result(this)
    class(StoreThemeCategoryInterface), target, optional :: j_storeThemeCategoryInterface
    class(Node), target, optional :: j_node
    class(ThemeValidation), pointer :: this
    class(Node), pointer :: j_themeNameNode
    class(Node), pointer :: j_valueNode
    class(Node), pointer :: j_previewImageNameNode
    class(Node), pointer :: j_previewImageNameValueNode
    class(ThemeData), pointer :: jtemp4
    class(ThemeData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ThemeValidation'
    this%f_themeName = ''
    this%f_themePreviewImageName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
        this%f_transformInfoInterface => j_storeThemeCategoryInterface%jm_getTransformInfoInterface_0()
        this%f_categoryAbPath => j_storeThemeCategoryInterface%jm_getPath_0()
        jtemp4 => ThemeData_jm_getInstance_0()
        j_themeNameNode => DomSearchHelper_jm_getNode_2(jtemp4%f_NAME, j_node%jm_getChildNodes_0())
        j_valueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_themeNameNode%jm_getChildNodes_0())
        this%f_themeName = DomNodeHelper_jm_getTextNodeValue_1(j_valueNode)
        jtemp5 => ThemeData_jm_getInstance_0()
        j_previewImageNameNode => DomSearchHelper_jm_getNode_2(jtemp5%f_PREVIEW_IMAGE_NAME, j_node%jm_getChildNodes_0())
        j_previewImageNameValueNode => DomSearchHelper_jm_getNode_2(DomData_jstatic_VALUE(), j_previewImageNameNode%jm_getChildNodes_0())
        this%f_themePreviewImageName = DomNodeHelper_jm_getTextNodeValue_1(j_previewImageNameValueNode)
        this%f_webAppAbPath => j_storeThemeCategoryInterface%jm_getWebAppPath_0()
        call this%jm_init_1(j_storeThemeCategoryInterface)
  end function

  recursive subroutine ThemeValidation_jm_init_0(this)
    class(ThemeValidation), target :: this
    class(CategoryFactoryInterface), pointer :: j_categoryFactoryInterface
    class(CategoryLoaderInterface), pointer :: j_categoryLoaderInterface
    class(StoreThemeCategoryInterface), pointer :: j_rootStoreThemeCategoryInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_categoryFactoryInterface => StoreThemeCategoryFactory_jnew_1(this%jm_getTransformInfoInterface_0())
        j_categoryLoaderInterface => CategoryLoaderFactory_jm_getInstance_1(j_categoryFactoryInterface)
        j_rootStoreThemeCategoryInterface => StoreThemeCategoryInterface_jcast(j_categoryFactoryInterface%jm_getRootInstance_0())
        call this%jm_init_1(j_rootStoreThemeCategoryInterface)
  end subroutine

  recursive subroutine ThemeValidation_jm_init_1(this, j_storeThemeCategoryInterface)
    class(ThemeValidation), target :: this
    class(StoreThemeCategoryInterface), target, optional :: j_storeThemeCategoryInterface
    class(JObject), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
        jtemp6 => j_storeThemeCategoryInterface%jm_getRootFilePath_0()
        jtemp7 => StringUtil_jm_getInstance_0()
        this%f_fileAbPath => AbPath_jnew_2((JR_toString(jtemp6) // this%f_categoryAbPath%jm_toString_0()), jtemp7%f_EMPTY_STRING)
        this%f_webAppAbPath => j_storeThemeCategoryInterface%jm_getWebAppPath_0()
  end subroutine

  recursive function ThemeValidation_jm_getTransformInfoInterface_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive function ThemeValidation_jm_getName_0(this) result(jresult)
    class(ThemeValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_themeName
        return
  end function

  recursive function ThemeValidation_jm_getPreviewImageName_0(this) result(jresult)
    class(ThemeValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_themePreviewImageName
        return
  end function

  recursive function ThemeValidation_jm_getPreviewImagePath_0(this) result(jresult)
    class(ThemeValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = (this%f_webAppAbPath%jm_toString_0() // this%f_categoryAbPath%jm_toString_0())
        return
  end function

  recursive function ThemeValidation_jm_getPath_0(this) result(jresult)
    class(ThemeValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_categoryAbPath%jm_toString_0()
        return
  end function

  recursive function ThemeValidation_jm_getCssStyleValidation_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(CssStyleValidation), pointer :: jresult
    class(AbPath), pointer :: j_cssStyleFileAbPath
    class(CryptFileReader), pointer :: j_cryptFileReader
    class(Document), pointer :: j_document
    class(AbPathData), pointer :: jtemp8
    class(CategoryData), pointer :: jtemp9
    class(CategoryData), pointer :: jtemp10
    class(CategoryData), pointer :: jtemp11
        if ((.not. associated(this%f_styleValidationInterface))) then
            jtemp8 => AbPathData_jm_getInstance_0()
            jtemp9 => CategoryData_jm_getInstance_0()
            j_cssStyleFileAbPath => AbPath_jnew_2(this%f_fileAbPath%jm_toString_0(), ((this%f_themeName // jtemp8%f_EXTENSION_SEP) // jtemp9%f_UNCRYPTED_EXTENSION))
            jtemp10 => CategoryData_jm_getInstance_0()
            jtemp11 => CategoryData_jm_getInstance_0()
            j_cryptFileReader => CryptFileReader_jnew_2(jtemp10%f_UNCRYPTED_EXTENSION, jtemp11%f_ENCRYPTED_EXTENSION)
            j_document => DomDocumentHelper_jm_create_1(j_cryptFileReader%jm_get_1(j_cssStyleFileAbPath))
            this%f_styleValidationInterface => CssStyleValidation_jnew_1(j_document)
        end if
        jresult => CssStyleValidation_jcast(this%f_styleValidationInterface)
        return
  end function

  recursive function ThemeValidation_jm_isValid_0(this) result(jresult)
    class(ThemeValidation), target :: this
    logical :: jresult
    logical :: j_isValid
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(StringValidationUtil), pointer :: jtemp13
    class(StringValidationUtil), pointer :: jtemp14
    logical :: jtemp15
    class(CssStyleValidation), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_isValid = .true.
            associate (jstatic_N76561 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76561%jm_contains_1(jtemp12%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jtemp13 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp13%jm_isValidRequired_3(this%f_categoryAbPath%jm_toString_0(), AbSqlData_jstatic_MINSTRING(), AbSqlData_jstatic_MAXSTRING()))) then
                j_isValid = .false.
            end if
            jtemp14 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp14%jm_isValidRequired_3(this%f_themeName, AbSqlData_jstatic_MINSTRING(), AbSqlData_jstatic_MAXSTRING()))) then
                j_isValid = .false.
            end if
            jtemp16 => this%jm_getCssStyleValidation_0()
            jtemp15 = jtemp16%jm_isValid_0()
            if ((.not. jtemp15)) then
                j_isValid = .false.
            end if
            associate (jstatic_N77012 => LogConfigTypes_jstatic_LOGGING())
            jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77012%jm_contains_1(jtemp17%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('End: ' // JR_toString(j_isValid)), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = j_isValid
            return
  end function

  recursive function ThemeValidation_jm_validationInfo_0(this) result(jresult)
    class(ThemeValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Theme Validation Error')
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function ThemeValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ThemeValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ThemeValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ThemeValidation_jm_getKey_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getName_0()
        return
  end function

  recursive function ThemeValidation_jm_toVector_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%jm_getName_0()))
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getPath_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getPreviewImageName_0())
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getPreviewImagePath_0())
        jresult => j_vector
        return
  end function

  recursive function ThemeValidation_jm_toHashMap_0(this) result(jresult)
    class(ThemeValidation), target :: this
    class(HashMap), pointer :: jresult
    class(ThemeData), pointer :: j_themeData
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_themeData => ThemeData_jm_getInstance_0()
        jtemp20 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp20%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(j_themeData%f_NAME, this%jm_getName_0())
        jdiscardRef => j_hashMap%jm_put_2(j_themeData%f_PATH, this%jm_getPath_0())
        jdiscardRef => j_hashMap%jm_put_2(j_themeData%f_PREVIEW_IMAGE_NAME, this%jm_getPreviewImageName_0())
        jdiscardRef => j_hashMap%jm_put_2(j_themeData%f_PREVIEW_IMAGE_PATH, this%jm_getPreviewImagePath_0())
        jresult => j_hashMap
        return
  end function

  recursive function ThemeValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ThemeValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(DomNodeInterface), pointer :: j_domNodeInterface
    class(ThemeData), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp21 => ThemeData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp21%f_NAME, this%jm_toHashMap_0())
        j_domNodeInterface => DomNodeInterface_jcast(this%jm_getCssStyleValidation_0())
        call j_node%jm_appendChild_1(j_domNodeInterface%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module ThemeValidation_m

