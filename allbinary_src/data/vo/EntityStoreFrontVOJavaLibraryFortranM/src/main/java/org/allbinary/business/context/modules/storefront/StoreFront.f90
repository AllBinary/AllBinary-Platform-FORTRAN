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
! package org.allbinary.business.context.modules.storefront
module StoreFront_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ContextConfiguration_m
  use ContextConfigurationDomDocumentMapping_m
  use ContextConfigurationInterface_m
  use ContextConfigurationInterfaceFactory_m
  use EntryData_m
  use UserData_m
  use DomDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use StdUtil_m
  use RequestParams_m
  use LogUtil_m
  use AbFile_m
  use FileUtil_m
  use Directory_m
  use AbPath_m
  use AbPathData_m
  use AbPathUtil_m
  use SpecialCharacterUtil_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use Replace_m
  use Tokenizer_m
  use CommonSeps_m
  use CommonStrings_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StringEscapeUtils_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use StoreFrontInterface_m
  use StoreFrontData_m
  use Long_m
  implicit none

  type, extends(StoreFrontInterface) :: StoreFront
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(Directory), pointer :: f_directory => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    class(AbPathUtil), pointer :: f_abPathUtil => null()
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_basketName
    character(len=:), allocatable :: f_homeHostName
    class(AbPath), pointer :: f_homeHostNamePath => null()
    character(len=:), allocatable :: f_hostName
    class(AbPath), pointer :: f_hostNamePath => null()
    character(len=:), allocatable :: f_testHomeHostName
    class(AbPath), pointer :: f_testHomeHostNamePath => null()
    character(len=:), allocatable :: f_testHostName
    class(AbPath), pointer :: f_testHostNamePath => null()
    class(AbPath), pointer :: f_imagePath => null()
    class(AbPath), pointer :: f_staticPath => null()
    class(AbPath), pointer :: f_categoryPath => null()
    character(len=:), allocatable :: f_inventoryControl
    class(ContextConfigurationInterface), pointer :: f_contextConfigurationInterface => null()
    character(len=:), allocatable :: f_subStores
    character(len=:), allocatable :: f_tagLocation
    character(len=:), allocatable :: f_packageLocation
    character(len=:), allocatable :: f_ftp
    class(AbPath), pointer :: f_ftpPath => null()
    character(len=:), allocatable :: f_ftpUserName
    character(len=:), allocatable :: f_ftpPassword
    character(len=:), allocatable :: f_testFtp
    class(AbPath), pointer :: f_testFtpPath => null()
    character(len=:), allocatable :: f_testFtpUserName
    character(len=:), allocatable :: f_testFtpPassword
    character(len=:), allocatable :: f_timeCreated
    character(len=:), allocatable :: f_lastModified
    integer(4) :: f_MINCHAR = 0
    integer(4) :: f_MINSTORENAMELENGTH = 0
    integer(4) :: f_MAXCHAR = 0
    character(len=:), allocatable :: f_EMPTY_STRING
    type(JString), allocatable :: f_ONE_EMPTY_STRING_ARRAY(:)
  contains
    procedure :: jm_isColumn_1 => StoreFront_jm_isColumn_1
    procedure :: jm_createPath_2 => StoreFront_jm_createPath_2
    procedure :: jm_createPath_3 => StoreFront_jm_createPath_3
    procedure :: jm_get_2 => StoreFront_jm_get_2
    procedure :: jm_create_3 => StoreFront_jm_create_3
    procedure :: jm_getFormData_1 => StoreFront_jm_getFormData_1
    procedure :: jm_isNameValid_0 => StoreFront_jm_isNameValid_0
    procedure :: jm_isValid_0 => StoreFront_jm_isValid_0
    procedure :: jm_nameValidationInfo_0 => StoreFront_jm_nameValidationInfo_0
    procedure :: jm_validationInfo_0 => StoreFront_jm_validationInfo_0
    procedure :: jm_getTestHtmlPath_0 => StoreFront_jm_getTestHtmlPath_0
    procedure :: jm_getCurrentHostName_0 => StoreFront_jm_getCurrentHostName_0
    procedure :: jm_getCurrentHostNamePath_0 => StoreFront_jm_getCurrentHostNamePath_0
    procedure :: jm_getCurrentHomeHostName_0 => StoreFront_jm_getCurrentHomeHostName_0
    procedure :: jm_getCurrentHomeHostNamePath_0 => StoreFront_jm_getCurrentHomeHostNamePath_0
    procedure :: jm_getName_0 => StoreFront_jm_getName_0
    procedure :: jm_getBasketName_0 => StoreFront_jm_getBasketName_0
    procedure :: jm_getHomeHostName_0 => StoreFront_jm_getHomeHostName_0
    procedure :: jm_getHomeHostNamePath_0 => StoreFront_jm_getHomeHostNamePath_0
    procedure :: jm_getHostName_0 => StoreFront_jm_getHostName_0
    procedure :: jm_getHostNamePath_0 => StoreFront_jm_getHostNamePath_0
    procedure :: jm_getTestHomeHostName_0 => StoreFront_jm_getTestHomeHostName_0
    procedure :: jm_getTestHomeHostNamePath_0 => StoreFront_jm_getTestHomeHostNamePath_0
    procedure :: jm_getTestHostName_0 => StoreFront_jm_getTestHostName_0
    procedure :: jm_getTestHostNamePath_0 => StoreFront_jm_getTestHostNamePath_0
    procedure :: jm_getStaticPath_0 => StoreFront_jm_getStaticPath_0
    procedure :: jm_getCategoryPath_0 => StoreFront_jm_getCategoryPath_0
    procedure :: jm_getInventoryControl_0 => StoreFront_jm_getInventoryControl_0
    procedure :: jm_getSubStores_0 => StoreFront_jm_getSubStores_0
    procedure :: jm_getTagLocation_0 => StoreFront_jm_getTagLocation_0
    procedure :: jm_getPackageLocation_0 => StoreFront_jm_getPackageLocation_0
    procedure :: jm_getFtp_0 => StoreFront_jm_getFtp_0
    procedure :: jm_getFtpUserName_0 => StoreFront_jm_getFtpUserName_0
    procedure :: jm_getFtpPassword_0 => StoreFront_jm_getFtpPassword_0
    procedure :: jm_getTestFtp_0 => StoreFront_jm_getTestFtp_0
    procedure :: jm_getTestFtpUserName_0 => StoreFront_jm_getTestFtpUserName_0
    procedure :: jm_getTestFtpPassword_0 => StoreFront_jm_getTestFtpPassword_0
    procedure :: jm_getFtpPath_0 => StoreFront_jm_getFtpPath_0
    procedure :: jm_getTestFtpPath_0 => StoreFront_jm_getTestFtpPath_0
    procedure :: jm_getTimeCreated_0 => StoreFront_jm_getTimeCreated_0
    procedure :: jm_getLastModified_0 => StoreFront_jm_getLastModified_0
    procedure :: jm_setName_1 => StoreFront_jm_setName_1
    procedure :: jm_setBasketName_1 => StoreFront_jm_setBasketName_1
    procedure :: jm_setHomeHostName_1 => StoreFront_jm_setHomeHostName_1
    procedure :: jm_setHomeHostNamePath_1 => StoreFront_jm_setHomeHostNamePath_1
    procedure :: jm_setHostName_1 => StoreFront_jm_setHostName_1
    procedure :: jm_setHostNamePath_1 => StoreFront_jm_setHostNamePath_1
    procedure :: jm_setTestHomeHostName_1 => StoreFront_jm_setTestHomeHostName_1
    procedure :: jm_setTestHomeHostNamePath_1 => StoreFront_jm_setTestHomeHostNamePath_1
    procedure :: jm_setTestHostName_1 => StoreFront_jm_setTestHostName_1
    procedure :: jm_setTestHostNamePath_1 => StoreFront_jm_setTestHostNamePath_1
    procedure :: jm_setImagePath_1 => StoreFront_jm_setImagePath_1
    procedure :: jm_setStaticPath_1 => StoreFront_jm_setStaticPath_1
    procedure :: jm_setCategoryPath_1 => StoreFront_jm_setCategoryPath_1
    procedure :: jm_setSubStores_1 => StoreFront_jm_setSubStores_1
    procedure :: jm_setTagLocation_1 => StoreFront_jm_setTagLocation_1
    procedure :: jm_setPackageLocation_1 => StoreFront_jm_setPackageLocation_1
    procedure :: jm_setInventoryControl_1 => StoreFront_jm_setInventoryControl_1
    procedure :: jm_getPackageLocation_1 => StoreFront_jm_getPackageLocation_1
    procedure :: jm_setFtp_1 => StoreFront_jm_setFtp_1
    procedure :: jm_setFtpUserName_1 => StoreFront_jm_setFtpUserName_1
    procedure :: jm_setFtpPassword_1 => StoreFront_jm_setFtpPassword_1
    procedure :: jm_setTestFtp_1 => StoreFront_jm_setTestFtp_1
    procedure :: jm_setTestFtpUserName_1 => StoreFront_jm_setTestFtpUserName_1
    procedure :: jm_setTestFtpPassword_1 => StoreFront_jm_setTestFtpPassword_1
    procedure :: jm_setTimeCreated_1 => StoreFront_jm_setTimeCreated_1
    procedure :: jm_setLastModified_1 => StoreFront_jm_setLastModified_1
    procedure :: jm_setFtpPath_1 => StoreFront_jm_setFtpPath_1
    procedure :: jm_setTestFtpPath_1 => StoreFront_jm_setTestFtpPath_1
    procedure :: jm_createDirectories_0 => StoreFront_jm_createDirectories_0
    procedure :: jm_install_2 => StoreFront_jm_install_2
    procedure :: jm_installViews_4 => StoreFront_jm_installViews_4
    procedure :: jm_installResources_3 => StoreFront_jm_installResources_3
    procedure :: jm_installMedia_3 => StoreFront_jm_installMedia_3
    procedure :: jm_toVector_0 => StoreFront_jm_toVector_0
    procedure :: jm_toHashMap_0 => StoreFront_jm_toHashMap_0
    procedure :: jm_getKey_0 => StoreFront_jm_getKey_0
    procedure :: jm_getContextConfigurationInterface_0 => StoreFront_jm_getContextConfigurationInterface_0
    procedure :: jm_setContextConfigurationInterface_1 => StoreFront_jm_setContextConfigurationInterface_1
  end type

  character(len=:), allocatable, save :: StoreFront_jcell_RESOURCES
  logical, save :: StoreFront_jset_RESOURCES = .false.

contains

  function StoreFront_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFront), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFront)
      jresult => object
    end select
  end function

  function StoreFront_jstatic_RESOURCES() result(jresult)
    character(len=:), allocatable :: jresult
    class(AbPathData), pointer :: jtemp1
    if (.not. StoreFront_jset_RESOURCES) then
      StoreFront_jset_RESOURCES = .true.
      jtemp1 => AbPathData_jm_getInstance_0()
    StoreFront_jcell_RESOURCES = (' Resources' // jtemp1%f_SEPARATOR)
    end if
    jresult = StoreFront_jcell_RESOURCES
  end function

  subroutine StoreFront_jsetstatic_RESOURCES(jvalue)
    character(len=*), intent(in) :: jvalue
    StoreFront_jset_RESOURCES = .true.
    StoreFront_jcell_RESOURCES = jvalue
  end subroutine

  recursive function StoreFront_jnew_0() result(this)
    class(StoreFront), pointer :: this
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    allocate(this)
    this%jclass = 'StoreFront'
    this%f_name = ''
    this%f_basketName = ''
    this%f_homeHostName = ''
    this%f_hostName = ''
    this%f_testHomeHostName = ''
    this%f_testHostName = ''
    this%f_inventoryControl = ''
    this%f_subStores = ''
    this%f_tagLocation = ''
    this%f_packageLocation = ''
    this%f_ftp = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    this%f_testFtp = ''
    this%f_testFtpUserName = ''
    this%f_testFtpPassword = ''
    this%f_timeCreated = ''
    this%f_lastModified = ''
    this%f_EMPTY_STRING = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_abPathUtil => AbPathUtil_jm_getInstance_0()
    this%f_name = this%f_stringUtil%f_EMPTY_STRING
    this%f_basketName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_hostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_hostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHomeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHomeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_imagePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_staticPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_categoryPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_inventoryControl = this%f_stringUtil%f_EMPTY_STRING
    
    this%f_subStores = this%f_stringUtil%f_EMPTY_STRING
    this%f_tagLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_packageLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftp = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_ftpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtp = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testFtpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_timeCreated = this%f_stringUtil%f_EMPTY_STRING
    this%f_lastModified = this%f_stringUtil%f_EMPTY_STRING
    this%f_MINCHAR = 0
    this%f_MINSTORENAMELENGTH = 1
    this%f_MAXCHAR = 255
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_EMPTY_STRING = jtemp2%f_EMPTY_STRING
    jtemp3 => StringUtil_jm_getInstance_0()
    this%f_ONE_EMPTY_STRING_ARRAY = jtemp3%f_ONE_EMPTY_STRING_ARRAY
        this%f_contextConfigurationInterface => ContextConfiguration_jnew_0()
  end function

  recursive function StoreFront_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(StoreFront), pointer :: this
    class(RequestParams), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(ContextConfigurationInterfaceFactory), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFront'
    this%f_name = ''
    this%f_basketName = ''
    this%f_homeHostName = ''
    this%f_hostName = ''
    this%f_testHomeHostName = ''
    this%f_testHostName = ''
    this%f_inventoryControl = ''
    this%f_subStores = ''
    this%f_tagLocation = ''
    this%f_packageLocation = ''
    this%f_ftp = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    this%f_testFtp = ''
    this%f_testFtpUserName = ''
    this%f_testFtpPassword = ''
    this%f_timeCreated = ''
    this%f_lastModified = ''
    this%f_EMPTY_STRING = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_abPathUtil => AbPathUtil_jm_getInstance_0()
    this%f_name = this%f_stringUtil%f_EMPTY_STRING
    this%f_basketName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_hostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_hostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHomeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHomeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_imagePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_staticPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_categoryPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_inventoryControl = this%f_stringUtil%f_EMPTY_STRING
    
    this%f_subStores = this%f_stringUtil%f_EMPTY_STRING
    this%f_tagLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_packageLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftp = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_ftpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtp = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testFtpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_timeCreated = this%f_stringUtil%f_EMPTY_STRING
    this%f_lastModified = this%f_stringUtil%f_EMPTY_STRING
    this%f_MINCHAR = 0
    this%f_MINSTORENAMELENGTH = 1
    this%f_MAXCHAR = 255
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_EMPTY_STRING = jtemp2%f_EMPTY_STRING
    jtemp3 => StringUtil_jm_getInstance_0()
    this%f_ONE_EMPTY_STRING_ARRAY = jtemp3%f_ONE_EMPTY_STRING_ARRAY
        jtemp4 => RequestParams_jnew_1(j_request)
        call this%jm_getFormData_1(jtemp4%jm_toHashMap_0())
        associate (jstatic_N77032 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77032%jm_contains_1(jtemp5%f_EMAILLOGGING)) then
            call this%f_logUtil%jm_putF_3('TWB- needs update for adding and updating context configuration - currently defaults to admin context config', this, 'StoreFront')
        end if
        end associate
        jtemp6 => ContextConfigurationInterfaceFactory_jm_getInstance_0()
        call this%jm_setContextConfigurationInterface_1(jtemp6%jm_getInstance_1('Admin'))
  end function

  recursive function StoreFront_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(StoreFront), pointer :: this
    character(len=:), allocatable :: j_domDocumentString
    class(Document), pointer :: j_document
    class(StoreFrontData), pointer :: jtemp7
    class(ContextConfigurationInterfaceFactory), pointer :: jtemp8
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFront'
    this%f_name = ''
    this%f_basketName = ''
    this%f_homeHostName = ''
    this%f_hostName = ''
    this%f_testHomeHostName = ''
    this%f_testHostName = ''
    this%f_inventoryControl = ''
    this%f_subStores = ''
    this%f_tagLocation = ''
    this%f_packageLocation = ''
    this%f_ftp = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    this%f_testFtp = ''
    this%f_testFtpUserName = ''
    this%f_testFtpPassword = ''
    this%f_timeCreated = ''
    this%f_lastModified = ''
    this%f_EMPTY_STRING = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_directory => Directory_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_abPathUtil => AbPathUtil_jm_getInstance_0()
    this%f_name = this%f_stringUtil%f_EMPTY_STRING
    this%f_basketName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_homeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_hostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_hostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHomeHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHomeHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testHostName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testHostNamePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_imagePath => this%f_abPathUtil%f_NO_ABPATH
    this%f_staticPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_categoryPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_inventoryControl = this%f_stringUtil%f_EMPTY_STRING
    
    this%f_subStores = this%f_stringUtil%f_EMPTY_STRING
    this%f_tagLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_packageLocation = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftp = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_ftpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_ftpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtp = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPath => this%f_abPathUtil%f_NO_ABPATH
    this%f_testFtpUserName = this%f_stringUtil%f_EMPTY_STRING
    this%f_testFtpPassword = this%f_stringUtil%f_EMPTY_STRING
    this%f_timeCreated = this%f_stringUtil%f_EMPTY_STRING
    this%f_lastModified = this%f_stringUtil%f_EMPTY_STRING
    this%f_MINCHAR = 0
    this%f_MINSTORENAMELENGTH = 1
    this%f_MAXCHAR = 255
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_EMPTY_STRING = jtemp2%f_EMPTY_STRING
    jtemp3 => StringUtil_jm_getInstance_0()
    this%f_ONE_EMPTY_STRING_ARRAY = jtemp3%f_ONE_EMPTY_STRING_ARRAY
        call this%jm_getFormData_1(j_hashMap)
        jtemp7 => StoreFrontData_jm_getInstance_0()
        j_domDocumentString = JR_toString(j_hashMap%jm_get_1(jtemp7%f_CONFIGURATION))
        if (.false.) then
            j_document => DomDocumentHelper_jm_create_1(j_domDocumentString)
            jtemp8 => ContextConfigurationInterfaceFactory_jm_getInstance_0()
            call this%jm_setContextConfigurationInterface_1(jtemp8%jm_getInstance_1(j_document))
        end if
  end function

  recursive function StoreFront_jm_isColumn_1(this, j_columnName) result(jresult)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_columnName
    logical :: jresult
    class(StoreFrontData), pointer :: jtemp9
    logical :: jsc_N77553
        jtemp9 => StoreFrontData_jm_getInstance_0()
        jsc_N77553 = (JR_compareTo(j_columnName, jtemp9%f_NAME) == 0)
        if (.not. jsc_N77553) then
            jsc_N77553 = (JR_compareTo(j_columnName, UserData_jstatic_MAINEMAIL()) == 0)
        end if
        if (jsc_N77553) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function StoreFront_jm_createPath_2(this, j_key, j_hashMap) result(jresult)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_key
    class(HashMap), target, optional :: j_hashMap
    class(AbPath), pointer :: jresult
    class(StringUtil), pointer :: jtemp10
        jtemp10 => StringUtil_jm_getInstance_0()
        jresult => AbPath_jnew_2(this%jm_create_3(this%f_EMPTY_STRING, j_key, j_hashMap), jtemp10%f_EMPTY_STRING)
        return
  end function

  recursive function StoreFront_jm_createPath_3(this, j_append, j_key, j_hashMap) result(jresult)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_append
    character(len=*), intent(in) :: j_key
    class(HashMap), target, optional :: j_hashMap
    class(AbPath), pointer :: jresult
    class(StringUtil), pointer :: jtemp11
        jtemp11 => StringUtil_jm_getInstance_0()
        jresult => AbPath_jnew_2(this%jm_create_3(j_append, j_key, j_hashMap), jtemp11%f_EMPTY_STRING)
        return
  end function

  recursive function StoreFront_jm_get_2(this, j_key, j_hashMap) result(jresult)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_key
    class(HashMap), target, optional :: j_hashMap
    character(len=:), allocatable :: jresult
        jresult = this%jm_create_3(this%f_EMPTY_STRING, j_key, j_hashMap)
        return
  end function

  recursive function StoreFront_jm_create_3(this, j_append, j_key, j_hashMap) result(jresult)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_append
    character(len=*), intent(in) :: j_key
    class(HashMap), target, optional :: j_hashMap
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_path
    class(StringValidationUtil), pointer :: jtemp12
        j_path = JR_toString(j_hashMap%jm_get_1(j_key))
        jtemp12 => StringValidationUtil_jm_getInstance_0()
        if (jtemp12%jm_isEmpty_1(j_path)) then
            jresult = this%f_EMPTY_STRING
            return
        else
            if (this%jm_isColumn_1(j_path)) then
                jresult = (JR_toString(JR_toString(j_hashMap%jm_get_1(j_path))) // j_append)
                return
            else
                jresult = j_path
                return
            end if
        end if
  end function

  recursive subroutine StoreFront_jm_getFormData_1(this, j_storeHashMap)
    class(StoreFront), target :: this
    class(HashMap), target, optional :: j_storeHashMap
    class(StoreFrontData), pointer :: j_storeFrontData
    class(AbPathData), pointer :: jtemp13
    class(EntryData), pointer :: jtemp14
    class(EntryData), pointer :: jtemp15
        j_storeFrontData => StoreFrontData_jm_getInstance_0()
        this%f_name = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_NAME))
        this%f_basketName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_NAME))
        this%f_homeHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOMEHOSTNAME))
        this%f_homeHostNamePath => this%jm_createPath_2(j_storeFrontData%f_HOMEHOSTNAMEPATH, j_storeHashMap)
        this%f_hostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_HOSTNAME))
        this%f_hostNamePath => this%jm_createPath_2(j_storeFrontData%f_HOSTNAMEPATH, j_storeHashMap)
        this%f_testHomeHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOMEHOSTNAME))
        this%f_testHomeHostNamePath => this%jm_createPath_2(j_storeFrontData%f_TESTHOMEHOSTNAMEPATH, j_storeHashMap)
        this%f_testHostName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTHOSTNAME))
        this%f_testHostNamePath => this%jm_createPath_2(j_storeFrontData%f_TESTHOSTNAMEPATH, j_storeHashMap)
        this%f_imagePath => this%jm_createPath_3(StoreFront_jstatic_RESOURCES(), j_storeFrontData%f_IMAGEPATH, j_storeHashMap)
        jtemp13 => AbPathData_jm_getInstance_0()
        this%f_staticPath => this%jm_createPath_3((' Products' // jtemp13%f_SEPARATOR), j_storeFrontData%f_STATICPATH, j_storeHashMap)
        this%f_categoryPath => this%jm_createPath_3(StoreFront_jstatic_RESOURCES(), j_storeFrontData%f_CATEGORYPATH, j_storeHashMap)
        this%f_inventoryControl = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_INVENTORYCONTROL))
        this%f_subStores = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_SUBSTORES))
        this%f_tagLocation = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TAGLOCATION))
        this%f_packageLocation = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_PACKAGELOCATION))
        this%f_ftp = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTP))
        this%f_ftpPath => this%jm_createPath_2(j_storeFrontData%f_FTPPATH, j_storeHashMap)
        this%f_ftpUserName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTPUSERNAME))
        this%f_ftpPassword = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_FTPPASSWORD))
        this%f_testFtp = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTP))
        this%f_testFtpPath => this%jm_createPath_2(j_storeFrontData%f_TESTFTPPATH, j_storeHashMap)
        this%f_testFtpUserName = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTPUSERNAME))
        this%f_testFtpPassword = JR_toString(j_storeHashMap%jm_get_1(j_storeFrontData%f_TESTFTPPASSWORD))
        jtemp14 => EntryData_jm_getInstance_0()
        this%f_timeCreated = JR_toString(j_storeHashMap%jm_get_1(jtemp14%f_TIMECREATED))
        jtemp15 => EntryData_jm_getInstance_0()
        this%f_lastModified = JR_toString(j_storeHashMap%jm_get_1(jtemp15%f_LASTMODIFIED))
  end subroutine

  recursive function StoreFront_jm_isNameValid_0(this) result(jresult)
    class(StoreFront), target :: this
    logical :: jresult
    logical :: j_isEscapedCharactersContained
    character(len=:), allocatable :: j_storeNameEscaped
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    logical :: j_isSpacesContained
    class(HashMap), pointer :: j_hashMap
    class(StringValidationUtil), pointer :: jtemp16
    class(CommonSeps), pointer :: jtemp17
    class(Replace), pointer :: jtemp18
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp16%jm_isValidRequired_3(this%f_name, this%f_MINSTORENAMELENGTH, this%f_MAXCHAR))) then
            jresult = .false.
            return
        else
            j_isEscapedCharactersContained = .false.
            j_storeNameEscaped = StringEscapeUtils_jm_escapeHtml3_1(this%f_name)
            if ((JR_compareTo(this%f_name, j_storeNameEscaped) /= 0)) then
                j_isEscapedCharactersContained = .true.
            end if
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            j_isSpacesContained = .false.
            if (j_stringValidationUtil%jm_containsSpaces_1(this%f_name)) then
                j_isSpacesContained = .true.
            end if
            if ((j_isSpacesContained .or. j_isEscapedCharactersContained)) then
                j_hashMap => SpecialCharacterUtil_jm_getHashMap_0()
                jtemp17 => CommonSeps_jm_getInstance_0()
                jdiscardRef => j_hashMap%jm_put_2([JString :: JString(jtemp17%f_SPACE)], this%f_ONE_EMPTY_STRING_ARRAY)
                jtemp18 => Replace_jnew_1(j_hashMap)
                this%f_name = jtemp18%jm_all_1(this%f_name)
            end if
        end if
        jresult = .true.
        return
  end function

  recursive function StoreFront_jm_isValid_0(this) result(jresult)
    class(StoreFront), target :: this
    logical :: jresult
    logical :: j_valid
    class(StringValidationUtil), pointer :: j_stringValidationUtil
        j_valid = .true.
        j_valid = this%jm_isNameValid_0()
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_basketName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_homeHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_homeHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_hostName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_hostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHomeHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHomeHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_imagePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_categoryPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryControl, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_subStores, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_tagLocation, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_packageLocation, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftp, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpUserName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpPassword, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtp, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpUserName, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpPassword, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_valid = .false.
        end if
        if ((j_valid .eqv. .true.)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function StoreFront_jm_nameValidationInfo_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_name, this%f_MINCHAR, this%f_MAXCHAR))) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Name is invalid. Must be < ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
            jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            jresult = j_stringBuffer%jm_toString_0()
            return
        end if
        jresult = this%f_EMPTY_STRING
        return
  end function

  recursive function StoreFront_jm_validationInfo_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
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
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_nameValidationInfo_0())
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_basketName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Basket name is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_homeHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Home host name is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_homeHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Home host name path is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_hostName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Host name is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_hostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Host name path is invalid. Must be < ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_MAXCHAR)
                jdiscardRef => j_stringBuffer%jm_append_1(' and > 0 characters.<br>')
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHomeHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test home host name is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHomeHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test home host name path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHostName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test host name is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testHostNamePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test host name path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_imagePath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Image path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_staticPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Static path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_categoryPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Category path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_inventoryControl, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Inventory control is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_subStores, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Sub stores is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_tagLocation, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Tag location is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidRequired_3(this%f_packageLocation, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Package location is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftp, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Ftp is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Ftp path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpUserName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Ftp username is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_ftpPassword, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Ftp password is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtp, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test ftp is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpPath%jm_toString_0(), this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test ftp Path is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpUserName, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test ftp username is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            if ((.not. j_stringValidationUtil%jm_isValidNotRequired_3(this%f_testFtpPassword, this%f_MINCHAR, this%f_MAXCHAR))) then
                jdiscardRef => j_stringBuffer%jm_append_1((('Test ftp password is invalid. Must be < ' // JR_intString(this%f_MAXCHAR)) // ' and > 0 characters.<br>'))
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function StoreFront_jm_getTestHtmlPath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = (URLGLOBALS_jm_getTestHtmlPath_0() + this%jm_getCurrentHostNamePath_0())
        return
  end function

  recursive function StoreFront_jm_getCurrentHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = this%f_EMPTY_STRING
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHostName_0()
        else
            j_location = this%jm_getHostName_0()
        end if
        jresult = j_location
        return
  end function

  recursive function StoreFront_jm_getCurrentHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = this%f_EMPTY_STRING
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHostNamePath_0()
        else
            j_location = this%jm_getHostNamePath_0()
        end if
        jresult = j_location
        return
  end function

  recursive function StoreFront_jm_getCurrentHomeHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = this%f_EMPTY_STRING
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHomeHostName_0()
        else
            j_location = this%jm_getHomeHostName_0()
        end if
        jresult = j_location
        return
  end function

  recursive function StoreFront_jm_getCurrentHomeHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_location
        j_location = this%f_EMPTY_STRING
        if (URLGLOBALS_jm_isTestingMode_0()) then
            j_location = this%jm_getTestHomeHostNamePath_0()
        else
            j_location = this%jm_getHomeHostNamePath_0()
        end if
        jresult = j_location
        return
  end function

  recursive function StoreFront_jm_getName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function StoreFront_jm_getBasketName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_basketName
        return
  end function

  recursive function StoreFront_jm_getHomeHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_homeHostName
        return
  end function

  recursive function StoreFront_jm_getHomeHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_homeHostNamePath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_hostName
        return
  end function

  recursive function StoreFront_jm_getHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_hostNamePath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getTestHomeHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHomeHostName
        return
  end function

  recursive function StoreFront_jm_getTestHomeHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHomeHostNamePath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getTestHostName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHostName
        return
  end function

  recursive function StoreFront_jm_getTestHostNamePath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testHostNamePath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getStaticPath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_staticPath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getCategoryPath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_categoryPath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getInventoryControl_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_inventoryControl
        return
  end function

  recursive function StoreFront_jm_getSubStores_0(this) result(jresult)
    class(StoreFront), target :: this
    class(BasicArrayList), pointer :: jresult
    class(Tokenizer), pointer :: j_tokenizer
    class(BasicArrayList), pointer :: j_subStoreVector
    class(CommonSeps), pointer :: jtemp20
        continue ! try
            jtemp20 => CommonSeps_jm_getInstance_0()
            j_tokenizer => Tokenizer_jnew_1(jtemp20%f_SEMICOLON)
            j_subStoreVector => j_tokenizer%jm_getTokensFromString_2(this%f_subStores, BasicArrayListD_jnew_0())
            jresult => j_subStoreVector
            return
  end function

  recursive function StoreFront_jm_getTagLocation_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_tagLocation
        return
  end function

  recursive function StoreFront_jm_getPackageLocation_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_packageLocation
        return
  end function

  recursive function StoreFront_jm_getFtp_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftp
        return
  end function

  recursive function StoreFront_jm_getFtpUserName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpUserName
        return
  end function

  recursive function StoreFront_jm_getFtpPassword_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPassword
        return
  end function

  recursive function StoreFront_jm_getTestFtp_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtp
        return
  end function

  recursive function StoreFront_jm_getTestFtpUserName_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpUserName
        return
  end function

  recursive function StoreFront_jm_getTestFtpPassword_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpPassword
        return
  end function

  recursive function StoreFront_jm_getFtpPath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getTestFtpPath_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_testFtpPath%jm_toString_0()
        return
  end function

  recursive function StoreFront_jm_getTimeCreated_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_timeCreated
        return
  end function

  recursive function StoreFront_jm_getLastModified_0(this) result(jresult)
    class(StoreFront), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_lastModified
        return
  end function

  recursive subroutine StoreFront_jm_setName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setBasketName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_basketName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setHomeHostName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_homeHostName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setHomeHostNamePath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp21
        jtemp21 => StringUtil_jm_getInstance_0()
        this%f_homeHostNamePath => AbPath_jnew_2(j_value, jtemp21%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setHostName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_hostName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setHostNamePath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp22
        jtemp22 => StringUtil_jm_getInstance_0()
        this%f_hostNamePath => AbPath_jnew_2(j_value, jtemp22%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setTestHomeHostName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testHomeHostName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTestHomeHostNamePath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp23
        jtemp23 => StringUtil_jm_getInstance_0()
        this%f_testHomeHostNamePath => AbPath_jnew_2(j_value, jtemp23%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setTestHostName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testHostName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTestHostNamePath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp24
        jtemp24 => StringUtil_jm_getInstance_0()
        this%f_testHostNamePath => AbPath_jnew_2(j_value, jtemp24%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setImagePath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp25
        jtemp25 => StringUtil_jm_getInstance_0()
        this%f_imagePath => AbPath_jnew_2(j_value, jtemp25%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setStaticPath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp26
        jtemp26 => StringUtil_jm_getInstance_0()
        this%f_staticPath => AbPath_jnew_2(j_value, jtemp26%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setCategoryPath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp27
        jtemp27 => StringUtil_jm_getInstance_0()
        this%f_categoryPath => AbPath_jnew_2(j_value, jtemp27%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setSubStores_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_subStores = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTagLocation_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_tagLocation = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setPackageLocation_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_packageLocation = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setInventoryControl_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_inventoryControl = j_value
  end subroutine

  recursive subroutine StoreFront_jm_getPackageLocation_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_packageLocation = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setFtp_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftp = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setFtpUserName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpUserName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setFtpPassword_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpPassword = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTestFtp_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testFtp = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTestFtpUserName_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testFtpUserName = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTestFtpPassword_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testFtpPassword = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setTimeCreated_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_timeCreated = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setLastModified_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
        this%f_lastModified = j_value
  end subroutine

  recursive subroutine StoreFront_jm_setFtpPath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp28
        jtemp28 => StringUtil_jm_getInstance_0()
        this%f_ftpPath => AbPath_jnew_2(j_value, jtemp28%f_EMPTY_STRING)
  end subroutine

  recursive subroutine StoreFront_jm_setTestFtpPath_1(this, j_value)
    class(StoreFront), target :: this
    character(len=*), intent(in) :: j_value
    class(StringUtil), pointer :: jtemp29
        jtemp29 => StringUtil_jm_getInstance_0()
        this%f_testFtpPath => AbPath_jnew_2(j_value, jtemp29%f_EMPTY_STRING)
  end subroutine

  recursive function StoreFront_jm_createDirectories_0(this) result(jresult)
    class(StoreFront), target :: this
    logical :: jresult
    class(AbPath), pointer :: j_storeAbPath
    class(StringUtil), pointer :: jtemp30
    class(StringUtil), pointer :: jtemp31
    class(StringUtil), pointer :: jtemp32
        jtemp30 => StringUtil_jm_getInstance_0()
        j_storeAbPath => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // JR_toString(this%jm_getCurrentHomeHostNamePath_0())), jtemp30%f_EMPTY_STRING)
        if ((.not. this%f_directory%jm_create_1(j_storeAbPath))) then
            jresult = .false.
            return
        end if
        jtemp31 => StringUtil_jm_getInstance_0()
        if ((.not. this%f_directory%jm_create_1(AbPath_jnew_2((j_storeAbPath + this%jm_getCategoryPath_0()), jtemp31%f_EMPTY_STRING)))) then
            jresult = .false.
            return
        end if
        jtemp32 => StringUtil_jm_getInstance_0()
        if ((.not. this%f_directory%jm_create_1(AbPath_jnew_2((j_storeAbPath + this%jm_getStaticPath_0()), jtemp32%f_EMPTY_STRING)))) then
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive subroutine StoreFront_jm_install_2(this, j_current, j_total)
    class(StoreFront), target :: this
    integer(4), value :: j_current
    integer(4), value :: j_total
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_viewPath
    class(AbPath), pointer :: j_fromDirectoryAbPath
    class(AbPath), pointer :: j_fromSpecialDirectoryAbPath
    class(AbPath), pointer :: j_toDirectoryAbPath
    integer(4) :: j_viewTotal
    integer(4) :: j_installTotal
    class(AbFile), pointer :: j_file
    integer(4) :: j_halfViewTotal
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp33
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp34
    class(StringUtil), pointer :: jtemp35
    class(AbPathData), pointer :: jtemp36
    class(StringUtil), pointer :: jtemp37
    class(AbPathData), pointer :: jtemp38
    class(StringUtil), pointer :: jtemp39
    class(LogConfigTypeFactory), pointer :: jtemp40
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. this%jm_createDirectories_0())) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
            jtemp33 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp33%f_XSLPATH)
            j_viewPath = j_stringBuffer%jm_toString_0()
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_viewPath)
            jtemp34 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp34%f_INSTALLPATH)
            jtemp35 => StringUtil_jm_getInstance_0()
            j_fromDirectoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp35%f_EMPTY_STRING)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_viewPath)
            jdiscardRef => j_stringBuffer%jm_append_1('special')
            jtemp36 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp36%f_SEPARATOR)
            jtemp37 => StringUtil_jm_getInstance_0()
            j_fromSpecialDirectoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp37%f_EMPTY_STRING)
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_viewPath)
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
            jtemp38 => AbPathData_jm_getInstance_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp38%f_SEPARATOR)
            jtemp39 => StringUtil_jm_getInstance_0()
            j_toDirectoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp39%f_EMPTY_STRING)
            if ((j_current == 0)) then
                if ((.not. this%f_directory%jm_create_1(j_toDirectoryAbPath))) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            end if
            j_viewTotal = (((j_total * 85)) / 100)
            j_installTotal = (((j_total * 93)) / 100)
            if ((j_current < j_viewTotal)) then
                j_file => AbFile_jm_createAbFileFromAbPath_1(j_fromSpecialDirectoryAbPath)
                if (j_file%jm_isDirectory_0()) then
                    j_halfViewTotal = (j_viewTotal / 2)
                    if ((j_current < j_halfViewTotal)) then
                        call this%jm_installViews_4(j_fromSpecialDirectoryAbPath, j_toDirectoryAbPath, j_current, j_halfViewTotal)
                    else if ((j_current < j_viewTotal)) then
                        call this%jm_installViews_4(j_fromDirectoryAbPath, j_toDirectoryAbPath, (j_current - j_halfViewTotal), (j_viewTotal - j_halfViewTotal))
                    end if
                else
                    call this%jm_installViews_4(j_fromDirectoryAbPath, j_toDirectoryAbPath, j_current, j_viewTotal)
                end if
            else if ((j_current < j_installTotal)) then
                call this%jm_installResources_3(j_fromDirectoryAbPath, (j_current - j_viewTotal), (j_installTotal - j_viewTotal))
            else
                call this%jm_installMedia_3(j_fromDirectoryAbPath, (j_current - j_installTotal), (j_total - j_installTotal))
            end if
  end subroutine

  recursive subroutine StoreFront_jm_installViews_4(this, j_fromDirectoryAbPath, j_toDirectoryAbPath, j_current, j_total)
    class(StoreFront), target :: this
    class(AbPath), target, optional :: j_fromDirectoryAbPath
    class(AbPath), target, optional :: j_toDirectoryAbPath
    integer(4), value :: j_current
    integer(4), value :: j_total
    class(FileUtil), pointer :: jtemp41
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp41 => FileUtil_jm_getInstance_0()
        call jtemp41%jm_copyDirectoryPortion_6(j_fromDirectoryAbPath, j_toDirectoryAbPath, .true., .false., j_current, j_total)
  end subroutine

  recursive subroutine StoreFront_jm_installResources_3(this, j_fromDirectoryAbPath, j_current, j_total)
    class(StoreFront), target :: this
    class(AbPath), target, optional :: j_fromDirectoryAbPath
    integer(4), value :: j_current
    integer(4), value :: j_total
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_installCategoryAbPath
    class(AbPath), pointer :: j_categoryAbPath
    class(AbPathData), pointer :: jtemp42
    class(AbPathData), pointer :: jtemp43
    class(StringUtil), pointer :: jtemp44
    class(AbPathData), pointer :: jtemp45
    class(StringUtil), pointer :: jtemp46
    class(FileUtil), pointer :: jtemp47
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_fromDirectoryAbPath%jm_toString_0())
        jtemp42 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp42%f_SEPARATOR)
        jdiscardRef => j_stringBuffer%jm_append_1('Resources')
        jtemp43 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp43%f_SEPARATOR)
        jtemp44 => StringUtil_jm_getInstance_0()
        j_installCategoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp44%f_EMPTY_STRING)
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getCurrentHomeHostNamePath_0())
        jtemp45 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp45%f_SEPARATOR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getCategoryPath_0())
        jtemp46 => StringUtil_jm_getInstance_0()
        j_categoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp46%f_EMPTY_STRING)
        jtemp47 => FileUtil_jm_getInstance_0()
        call jtemp47%jm_copyDirectoryPortion_6(j_installCategoryAbPath, j_categoryAbPath, .true., .false., j_current, j_total)
  end subroutine

  recursive subroutine StoreFront_jm_installMedia_3(this, j_fromDirectoryAbPath, j_current, j_total)
    class(StoreFront), target :: this
    class(AbPath), target, optional :: j_fromDirectoryAbPath
    integer(4), value :: j_current
    integer(4), value :: j_total
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_viewStoreImagesDirectoryAbPath
    class(AbPath), pointer :: j_storeAbPath
    class(AbPathData), pointer :: jtemp48
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp49
    class(AbPathData), pointer :: jtemp50
    class(StringUtil), pointer :: jtemp51
    class(StringUtil), pointer :: jtemp52
    class(FileUtil), pointer :: jtemp53
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_fromDirectoryAbPath%jm_toString_0())
        jtemp48 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp48%f_SEPARATOR)
        jtemp49 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp49%f_TEMPLATEPATH)
        jdiscardRef => j_stringBuffer%jm_append_1('images')
        jtemp50 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp50%f_SEPARATOR)
        jtemp51 => StringUtil_jm_getInstance_0()
        j_viewStoreImagesDirectoryAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp51%f_EMPTY_STRING)
        jtemp52 => StringUtil_jm_getInstance_0()
        j_storeAbPath => AbPath_jnew_2((URLGLOBALS_jm_getWebappPath_0() // JR_toString(this%jm_getCurrentHomeHostNamePath_0())), jtemp52%f_EMPTY_STRING)
        jtemp53 => FileUtil_jm_getInstance_0()
        call jtemp53%jm_copyDirectoryPortion_6(j_viewStoreImagesDirectoryAbPath, j_storeAbPath, .true., .false., j_current, j_total)
  end subroutine

  recursive function StoreFront_jm_toVector_0(this) result(jresult)
    class(StoreFront), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_dataVector
    class(ContextConfigurationDomDocumentMapping), pointer :: j_contextConfigurationDomDocumentMapping
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    integer(8) :: jtemp54
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_dataVector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_name))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_homeHostName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_homeHostNamePath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_hostName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_hostNamePath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testHomeHostName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testHomeHostNamePath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testHostName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testHostNamePath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_imagePath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_staticPath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_categoryPath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_inventoryControl))
        j_contextConfigurationDomDocumentMapping => ContextConfigurationDomDocumentMapping_jnew_1(this%jm_getContextConfigurationInterface_0())
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(j_contextConfigurationDomDocumentMapping%jm_toDomDocumentString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_subStores))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_tagLocation))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_packageLocation))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_ftp))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_ftpPath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_ftpUserName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_ftpPassword))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testFtp))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testFtpPath%jm_toString_0()))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testFtpUserName))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(this%f_testFtpPassword))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp54 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp54%jm_toString_0()
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_dataVector%jm_add_1(JR_boxString(j_time))
        jresult => j_dataVector
        return
  end function

  recursive function StoreFront_jm_toHashMap_0(this) result(jresult)
    class(StoreFront), target :: this
    class(HashMap), pointer :: jresult
    class(StoreFrontData), pointer :: j_storeFrontData
    class(HashMap), pointer :: j_dataHashMap
    class(ContextConfigurationDomDocumentMapping), pointer :: j_contextConfigurationDomDocumentMapping
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp55
    integer(8) :: jtemp56
    class(EntryData), pointer :: jtemp57
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_storeFrontData => StoreFrontData_jm_getInstance_0()
        jtemp55 => StdUtil_jm_getInstance_0()
        j_dataHashMap => jtemp55%jm_createHashMap_0()
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_NAME, this%f_name)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_HOMEHOSTNAME, this%f_homeHostName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_HOMEHOSTNAMEPATH, this%f_homeHostNamePath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_HOSTNAME, this%f_hostName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_HOSTNAMEPATH, this%f_hostNamePath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTHOMEHOSTNAME, this%f_testHomeHostName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTHOMEHOSTNAMEPATH, this%f_testHomeHostNamePath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTHOSTNAME, this%f_testHostName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTHOSTNAMEPATH, this%f_testHostNamePath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_IMAGEPATH, this%f_imagePath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_STATICPATH, this%f_staticPath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_CATEGORYPATH, this%f_categoryPath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_INVENTORYCONTROL, this%f_inventoryControl)
        j_contextConfigurationDomDocumentMapping => ContextConfigurationDomDocumentMapping_jnew_1(this%jm_getContextConfigurationInterface_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_CONFIGURATION, j_contextConfigurationDomDocumentMapping%jm_toDomDocumentString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_SUBSTORES, this%f_subStores)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TAGLOCATION, this%f_tagLocation)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_PACKAGELOCATION, this%f_packageLocation)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_FTP, this%f_ftp)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_FTPPATH, this%f_ftpPath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_FTPUSERNAME, this%f_ftpUserName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_FTPPASSWORD, this%f_ftpPassword)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTFTP, this%f_testFtp)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTFTPPATH, this%f_testFtpPath%jm_toString_0())
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTFTPUSERNAME, this%f_testFtpUserName)
        jdiscardRef => j_dataHashMap%jm_put_2(j_storeFrontData%f_TESTFTPPASSWORD, this%f_testFtpPassword)
        j_calendar => Calendar_jm_getInstance_0()
        jtemp56 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp56%jm_toString_0()
        jtemp57 => EntryData_jm_getInstance_0()
        jdiscardRef => j_dataHashMap%jm_put_2(jtemp57%f_LASTMODIFIED, j_time)
        jresult => j_dataHashMap
        return
  end function

  recursive function StoreFront_jm_getKey_0(this) result(jresult)
    class(StoreFront), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getName_0()
        return
  end function

  recursive function StoreFront_jm_getContextConfigurationInterface_0(this) result(jresult)
    class(StoreFront), target :: this
    class(ContextConfigurationInterface), pointer :: jresult
        jresult => this%f_contextConfigurationInterface
        return
  end function

  recursive subroutine StoreFront_jm_setContextConfigurationInterface_1(this, j_contextConfigurationInterface)
    class(StoreFront), target :: this
    class(ContextConfigurationInterface), target, optional :: j_contextConfigurationInterface
        this%f_contextConfigurationInterface => j_contextConfigurationInterface
  end subroutine
end module StoreFront_m

