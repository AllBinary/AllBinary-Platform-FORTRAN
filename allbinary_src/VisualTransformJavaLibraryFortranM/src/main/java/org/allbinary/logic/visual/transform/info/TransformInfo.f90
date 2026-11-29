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
! package org.allbinary.logic.visual.transform.info
module TransformInfo_m
  use JR_m
  use Calendar_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontData_m
  use EntryData_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use StdUtil_m
  use LogUtil_m
  use Encoder_m
  use CryptFileReader_m
  use OutputTypeData_m
  use AbFilePath_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use TransformInfoDataData_m
  use TransformInfoObjectConfig_m
  use TransformInfoObjectConfigAndManipulatorFactory_m
  use TransformInfoObjectConfigInterface_m
  use TransformInfoTemplateData_m
  use TransformInfoObjectData_m
  use CommonSeps_m
  use CommonStrings_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use TransformInfoInterface_m
  use TransformInfoData_m
  use String_m
  use Long_m
  implicit none

  type, extends(TransformInfoInterface) :: TransformInfo
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    logical :: f_isChild = .false.
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_storeName
    character(len=:), allocatable :: f_objectFileName
    class(JObject), pointer :: f_anyType => null()
    character(len=:), allocatable :: f_objectConfigFileName
    class(TransformInfoObjectConfigInterface), pointer :: f_objectConfigInterface => null()
    character(len=:), allocatable :: f_template
    character(len=:), allocatable :: f_templateFileName
    character(len=:), allocatable :: f_dataFileName
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_override_1 => TransformInfo_jm_override_1
    procedure :: jm_log_0 => TransformInfo_jm_log_0
    procedure :: jm_setName_1 => TransformInfo_jm_setName_1
    procedure :: jm_setStoreName_1 => TransformInfo_jm_setStoreName_1
    procedure :: jm_getStoreName_0 => TransformInfo_jm_getStoreName_0
    procedure :: jm_setObject_1 => TransformInfo_jm_setObject_1
    procedure :: jm_setObjectFile_1 => TransformInfo_jm_setObjectFile_1
    procedure :: jm_setTemplate_1 => TransformInfo_jm_setTemplate_1
    procedure :: jm_setTemplateFile_1 => TransformInfo_jm_setTemplateFile_1
    procedure :: jm_setObjectConfigFileName_1 => TransformInfo_jm_setObjectConfigFileName_1
    procedure :: jm_setObjectConfigFile_1 => TransformInfo_jm_setObjectConfigFile_1
    procedure :: jm_setObjectConfig_1 => TransformInfo_jm_setObjectConfig_1
    procedure :: jm_setDataFile_1 => TransformInfo_jm_setDataFile_1
    procedure :: jm_setData_1 => TransformInfo_jm_setData_1
    procedure :: jm_getName_0 => TransformInfo_jm_getName_0
    procedure :: jm_getObject_0 => TransformInfo_jm_getObject_0
    procedure :: jm_getObjectFile_0 => TransformInfo_jm_getObjectFile_0
    procedure :: jm_getTemplate_0 => TransformInfo_jm_getTemplate_0
    procedure :: jm_getTemplateFile_0 => TransformInfo_jm_getTemplateFile_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfo_jm_getTemplateFilePath_0
    procedure :: jm_getObjectConfigFilePath_0 => TransformInfo_jm_getObjectConfigFilePath_0
    procedure :: jm_getDataFilePath_0 => TransformInfo_jm_getDataFilePath_0
    procedure :: jm_getObjectConfigFile_0 => TransformInfo_jm_getObjectConfigFile_0
    procedure :: jm_getData_0 => TransformInfo_jm_getData_0
    procedure :: jm_getDataDocument_0 => TransformInfo_jm_getDataDocument_0
    procedure :: jm_getDataFile_0 => TransformInfo_jm_getDataFile_0
    procedure :: jm_toHashMap_0 => TransformInfo_jm_toHashMap_0
    procedure :: jm_toVector_0 => TransformInfo_jm_toVector_0
    procedure :: jm_getKey_0 => TransformInfo_jm_getKey_0
    procedure :: jm_setChild_0 => TransformInfo_jm_setChild_0
    procedure :: jm_isChild_0 => TransformInfo_jm_isChild_0
    procedure :: jm_getObjectConfigInterface_0 => TransformInfo_jm_getObjectConfigInterface_0
    procedure :: jm_setObjectConfigInterface_1 => TransformInfo_jm_setObjectConfigInterface_1
  end type


contains

  function TransformInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfo)
      jresult => object
    end select
  end function

  recursive function TransformInfo_jnew_0() result(this)
    class(TransformInfo), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'TransformInfo'
    this%f_name = ''
    this%f_storeName = ''
    this%f_objectFileName = ''
    this%f_objectConfigFileName = ''
    this%f_template = ''
    this%f_templateFileName = ''
    this%f_dataFileName = ''
    this%f_data = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    this%f_isChild = .false.
    
    
    
    
    
    
    
    
    
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_data = jtemp1%f_EMPTY_STRING
        continue
  end function

  recursive function TransformInfo_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(TransformInfo), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfo'
    this%f_name = ''
    this%f_storeName = ''
    this%f_objectFileName = ''
    this%f_objectConfigFileName = ''
    this%f_template = ''
    this%f_templateFileName = ''
    this%f_dataFileName = ''
    this%f_data = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    this%f_isChild = .false.
    
    
    
    
    
    
    
    
    
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_data = jtemp1%f_EMPTY_STRING
        call this%jm_setName_1(j_name)
  end function

  recursive function TransformInfo_jnew_5(j_name, j_objectFileName, j_objectConfigFileName, j_templateFileName, j_dataFileName) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_objectFileName
    character(len=*), intent(in) :: j_objectConfigFileName
    character(len=*), intent(in) :: j_templateFileName
    character(len=*), intent(in) :: j_dataFileName
    class(TransformInfo), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfo'
    this%f_name = ''
    this%f_storeName = ''
    this%f_objectFileName = ''
    this%f_objectConfigFileName = ''
    this%f_template = ''
    this%f_templateFileName = ''
    this%f_dataFileName = ''
    this%f_data = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    this%f_isChild = .false.
    
    
    
    
    
    
    
    
    
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_data = jtemp1%f_EMPTY_STRING
        call this%jm_setName_1(j_name)
        call this%jm_setObjectFile_1(j_objectFileName)
        call this%jm_setObjectConfigFile_1(j_objectConfigFileName)
        call this%jm_setTemplateFile_1(j_templateFileName)
        call this%jm_setDataFile_1(j_dataFileName)
  end function

  recursive subroutine TransformInfo_jm_override_1(this, j_hashMap)
    class(TransformInfo), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(TransformInfoData), pointer :: j_transformInfoData
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_aName
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_aStoreName
    character(len=:), allocatable :: j_aObjectFileName
    class(AbPath), pointer :: j_fileAbPath
    character(len=:), allocatable :: j_aObject
    character(len=:), allocatable :: j_fileDataString
    character(len=:), allocatable :: j_objectConfigFileName
    character(len=:), allocatable :: j_type
    character(len=:), allocatable :: j_aTemplateFileName
    character(len=:), allocatable :: j_aTemplate
    character(len=:), allocatable :: j_aDataFileName
    character(len=:), allocatable :: j_aData
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StoreFrontData), pointer :: jtemp3
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp4
    class(AbPathData), pointer :: jtemp5
    class(StringUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(CryptFileReader), pointer :: jtemp8
    class(TransformInfoObjectData), pointer :: jtemp9
    class(TransformInfoObjectData), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(OutputTypeData), pointer :: jtemp13
    class(TransformInfoObjectConfigInterface), pointer :: jtemp14
    class(LogConfigTypeFactory), pointer :: jtemp15
    class(CryptFileReader), pointer :: jtemp16
    class(TransformInfoTemplateData), pointer :: jtemp17
    class(TransformInfoTemplateData), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(CryptFileReader), pointer :: jtemp20
    class(TransformInfoDataData), pointer :: jtemp21
    class(TransformInfoDataData), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(AbPath), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        j_aName = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_NAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aName))) then
            this%f_name = j_aName
        end if
        associate (jstatic_N75390 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75390%jm_contains_1(jtemp2%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('TransformInfo properties overridden for: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\n properties: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_hashMap%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'override(HashMap hashMap)')
        end if
        end associate
        jtemp3 => StoreFrontData_jm_getInstance_0()
        j_aStoreName = JR_toString(j_hashMap%jm_get_1(jtemp3%f_NAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aStoreName))) then
            this%f_storeName = j_aStoreName
        end if
        j_aObjectFileName = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTFILENAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aObjectFileName))) then
            this%f_objectFileName = j_aObjectFileName
        end if
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp4 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_storeName)
        jtemp5 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_SEPARATOR)
        jtemp6 => StringUtil_jm_getInstance_0()
        j_fileAbPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp6%f_EMPTY_STRING)
        j_aObject = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECT))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aObject))) then
            associate (jstatic_N76367 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76367%jm_contains_1(jtemp7%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TransformInfo override view Object for: ' // this%jm_getName_0()), this, 'override(HashMap hashMap)')
            end if
            end associate
            jtemp9 => TransformInfoObjectData_jm_getInstance_0()
            jtemp10 => TransformInfoObjectData_jm_getInstance_0()
            jtemp8 => CryptFileReader_jnew_2(jtemp9%f_UNCRYPTED_EXTENSION, jtemp10%f_ENCRYPTED_EXTENSION)
            j_fileDataString = jtemp8%jm_get_1(AbPath_jnew_2(j_fileAbPath%jm_toString_0(), j_aObject))
            if (.true.) then
                this%f_anyType => j_fileDataString
            end if
        end if
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIG))))) then
            associate (jstatic_N76759 => LogConfigTypes_jstatic_LOGGING())
            jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N76759%jm_contains_1(jtemp11%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TransformInfo override ObjectConfig for: ' // this%jm_getName_0()), this, 'override(HashMap hashMap)')
            end if
            end associate
            call this%jm_setObjectConfig_1(JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIG)))
        end if
        j_objectConfigFileName = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_OBJECTCONFIGFILENAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_objectConfigFileName))) then
            associate (jstatic_N77056 => LogConfigTypes_jstatic_LOGGING())
            jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77056%jm_contains_1(jtemp12%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TransformInfo override ObjectConfig File for: ' // this%jm_getName_0()), this, 'override(HashMap hashMap)')
            end if
            end associate
            call this%jm_setObjectConfigFile_1(j_objectConfigFileName)
        end if
        jtemp13 => OutputTypeData_jm_getInstance_0()
        j_type = JR_toString(j_hashMap%jm_get_1(jtemp13%f_NAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_type))) then
            if ((.not. associated(this%jm_getObjectConfigInterface_0()))) then
                call this%jm_setObjectConfigInterface_1(TransformInfoObjectConfig_jnew_1(this))
            end if
            jtemp14 => this%jm_getObjectConfigInterface_0()
            call jtemp14%jm_setOutputTypeName_1(j_type)
        end if
        j_aTemplateFileName = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_TEMPLATEFILENAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aTemplateFileName))) then
            this%f_templateFileName = j_aTemplateFileName
        end if
        j_aTemplate = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_TEMPLATE))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aTemplate))) then
            associate (jstatic_N77688 => LogConfigTypes_jstatic_LOGGING())
            jtemp15 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N77688%jm_contains_1(jtemp15%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TransformInfo override Template for: ' // this%jm_getName_0()), this, 'override(HashMap hashMap)')
            end if
            end associate
            jtemp17 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp18 => TransformInfoTemplateData_jm_getInstance_0()
            jtemp16 => CryptFileReader_jnew_2(jtemp17%f_UNCRYPTED_EXTENSION, jtemp18%f_ENCRYPTED_EXTENSION)
            j_fileDataString = jtemp16%jm_get_1(AbPath_jnew_2(j_fileAbPath%jm_toString_0(), j_aTemplate))
            if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_fileDataString))) then
                this%f_template = j_fileDataString
            end if
        end if
        j_aDataFileName = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_DATAFILENAME))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aDataFileName))) then
            this%f_dataFileName = j_aDataFileName
        end if
        j_aData = JR_toString(j_hashMap%jm_get_1(j_transformInfoData%f_DATA))
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_aData))) then
            associate (jstatic_N78276 => LogConfigTypes_jstatic_LOGGING())
            jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78276%jm_contains_1(jtemp19%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('TransformInfo override Data for: ' // this%jm_getName_0()), this, 'override(HashMap hashMap)')
            end if
            end associate
            jtemp21 => TransformInfoDataData_jm_getInstance_0()
            jtemp22 => TransformInfoDataData_jm_getInstance_0()
            jtemp20 => CryptFileReader_jnew_2(jtemp21%f_UNCRYPTED_EXTENSION, jtemp22%f_ENCRYPTED_EXTENSION)
            j_fileDataString = jtemp20%jm_get_1(AbPath_jnew_2(j_fileAbPath%jm_toString_0(), j_aData))
            if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_fileDataString))) then
                this%f_data = j_fileDataString
            end if
        end if
        associate (jstatic_N78605 => LogConfigTypes_jstatic_LOGGING())
        jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N78605%jm_contains_1(jtemp23%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Name: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_aName)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTemp Object File: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_aObject)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTemp Object Config File: '))
            jtemp24 => this%jm_getObjectConfigFilePath_0()
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp24%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTemp Template File: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_aTemplate)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTemp Data File: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_aData)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nStore Name: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_aStoreName)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nObjectFile: '))
            jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
            jdiscardRef => j_stringBuffer%jm_append_1('->TransformInfo')
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'TransformInfoInterface(HashMap)')
        end if
        end associate
        associate (jstatic_N79192 => LogConfigTypes_jstatic_LOGGING())
        jtemp25 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N79192%jm_contains_1(jtemp25%f_TAGHELPERFACTORY)) then
            call this%f_logUtil%jm_putF_3(this%jm_log_0(), this, 'override')
        end if
        end associate
  end subroutine

  recursive function TransformInfo_jm_log_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(CommonSeps), pointer :: jtemp26
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Name: ')
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_name)
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nObject File: '))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_objectFileName)
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nObject Config File Path: '))
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectConfigFile_0())
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nTemplate File: '))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_templateFileName)
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nData File: '))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_dataFileName)
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nStore Name: '))
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_storeName)
        jtemp26 => CommonSeps_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp26%f_NEW_LINE)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getObjectFile_0())
        jdiscardRef => j_stringBuffer%jm_append_1('->TransformInfo')
        jdiscardRef => j_stringBuffer%jm_append_1('TransformInfoInterface(HashMap)')
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine TransformInfo_jm_setName_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setStoreName_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function TransformInfo_jm_getStoreName_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_storeName
        return
  end function

  recursive subroutine TransformInfo_jm_setObject_1(this, j_anyType)
    class(TransformInfo), target :: this
    class(JObject), target, optional :: j_anyType
        this%f_anyType => j_anyType
  end subroutine

  recursive subroutine TransformInfo_jm_setObjectFile_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_objectFileName = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setTemplate_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_template = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setTemplateFile_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_templateFileName = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setObjectConfigFileName_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_objectConfigFileName = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setObjectConfigFile_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_objectConfigFileName = j_value
        jtemp27 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0()
        call this%jm_setObjectConfigInterface_1(jtemp27%jm_getInstance_3(this%f_abeClientInformation, this, this%jm_getObjectConfigFilePath_0()))
  end subroutine

  recursive subroutine TransformInfo_jm_setObjectConfig_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
    class(Document), pointer :: j_document
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jtemp28
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_1(j_value)
        jtemp28 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0()
        call this%jm_setObjectConfigInterface_1(jtemp28%jm_getInstance_3(this%f_abeClientInformation, this, j_document))
  end subroutine

  recursive subroutine TransformInfo_jm_setDataFile_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_dataFileName = j_value
  end subroutine

  recursive subroutine TransformInfo_jm_setData_1(this, j_value)
    class(TransformInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_data = j_value
  end subroutine

  recursive function TransformInfo_jm_getName_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function TransformInfo_jm_getObject_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_anyType
        return
  end function

  recursive function TransformInfo_jm_getObjectFile_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_objectFileName
        return
  end function

  recursive function TransformInfo_jm_getTemplate_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_template
        return
  end function

  recursive function TransformInfo_jm_getTemplateFile_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_templateFileName
        return
  end function

  recursive function TransformInfo_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbFilePath_jnew_1(this%jm_getTemplateFile_0())
        return
  end function

  recursive function TransformInfo_jm_getObjectConfigFilePath_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbFilePath_jnew_1(this%jm_getObjectConfigFile_0())
        return
  end function

  recursive function TransformInfo_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbFilePath_jnew_1(this%jm_getDataFile_0())
        return
  end function

  recursive function TransformInfo_jm_getObjectConfigFile_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_objectConfigFileName
        return
  end function

  recursive function TransformInfo_jm_getData_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_dataFileString
    character(len=:), allocatable :: j_fileData
    class(StringMaker), pointer :: j_stringBuffer
    class(CryptFileReader), pointer :: jtemp29
    class(TransformInfoDataData), pointer :: jtemp30
    class(TransformInfoDataData), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    class(AbPath), pointer :: jtemp35
    class(LogConfigTypeFactory), pointer :: jtemp36
    class(LogConfigTypeFactory), pointer :: jtemp37
    class(LogConfigTypeFactory), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        j_dataFileString = this%jm_getDataFile_0()
        if ((.not. j_stringValidationUtil%jm_isEmpty_1(j_dataFileString))) then
            continue ! try
                jtemp30 => TransformInfoDataData_jm_getInstance_0()
                jtemp31 => TransformInfoDataData_jm_getInstance_0()
                jtemp29 => CryptFileReader_jnew_2(jtemp30%f_UNCRYPTED_EXTENSION, jtemp31%f_ENCRYPTED_EXTENSION)
                j_fileData = jtemp29%jm_get_1(this%jm_getDataFilePath_0())
                if ((.not. j_stringValidationUtil%jm_isEmpty_1(this%f_data))) then
                    associate (jstatic_N81767 => LogConfigTypes_jstatic_LOGGING())
                    jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N81767%jm_contains_1(jtemp32%f_VIEW)) then
                        call this%f_logUtil%jm_putF_3(('Data File overriding existing data: ' // JR_toString(this%jm_getDataFilePath_0())), this, 'getData()')
                    end if
                    end associate
                end if
                this%f_data = j_fileData
        end if
        continue ! try
            if ((.not. j_stringValidationUtil%jm_isEmpty_1(this%f_data))) then
                associate (jstatic_N82531 => LogConfigTypes_jstatic_LOGGING())
                jtemp37 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N82531%jm_contains_1(jtemp37%f_VIEWERROR)) then
                    call this%f_logUtil%jm_putF_3(('Data: ' // XmlDocumentHelper_jm_toString_1(DomDocumentHelper_jm_create_1(this%f_data))), this, 'getData()')
                end if
                end associate
            else
                associate (jstatic_N82124 => LogConfigTypes_jstatic_LOGGING())
                jtemp34 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N82124%jm_contains_1(jtemp34%f_VIEWERROR)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Name: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_name)
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nEmpty Data For: '))
                    jdiscardRef => j_stringBuffer%jm_append_1(j_dataFileString)
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nPath: '))
                    jtemp35 => this%jm_getDataFilePath_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp35%jm_toFileSystemString_0())
                    associate (jstatic_N82410 => LogConfigTypes_jstatic_LOGGING())
                    jtemp36 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N82410%jm_contains_1(jtemp36%f_VIEWERROR)) then
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getData()')
                    end if
                    end associate
                end if
                end associate
            end if
        jresult = this%f_data
        return
  end function

  recursive function TransformInfo_jm_getDataDocument_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(Document), pointer :: jresult
    character(len=:), allocatable :: j_localData
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(Document), pointer :: j_document
    class(LogConfigTypeFactory), pointer :: jtemp39
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_localData = this%jm_getData_0()
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if (j_stringValidationUtil%jm_isEmpty_1(j_localData)) then
            associate (jstatic_N83075 => LogConfigTypes_jstatic_LOGGING())
            jtemp39 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N83075%jm_contains_1(jtemp39%f_VIEWERROR)) then
                call this%f_logUtil%jm_putF_3('No Data So Creating New Document', this, 'getDataDocument()')
            end if
            end associate
            jresult => DomDocumentHelper_jm_create_0()
            return
        else
            j_document => DomDocumentHelper_jm_create_1(j_localData)
            jresult => j_document
            return
        end if
  end function

  recursive function TransformInfo_jm_getDataFile_0(this) result(jresult)
    class(TransformInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_dataFileName
        return
  end function

  recursive function TransformInfo_jm_toHashMap_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(HashMap), pointer :: jresult
    class(TransformInfoData), pointer :: j_transformInfoData
    class(HashMap), pointer :: j_hashMap
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    class(StdUtil), pointer :: jtemp40
    class(StoreFrontData), pointer :: jtemp41
    character(len=:), allocatable :: jtemp42
    class(TransformInfoObjectConfigInterface), pointer :: jtemp43
    integer(8) :: jtemp44
    class(EntryData), pointer :: jtemp45
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        jtemp40 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp40%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_NAME, this%f_name)
        jtemp41 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp41%f_NAME, this%f_storeName)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_OBJECTFILENAME, this%f_objectFileName)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_OBJECT, this%f_anyType)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_OBJECTCONFIGFILENAME, this%jm_getObjectConfigFile_0())
        jtemp43 => this%jm_getObjectConfigInterface_0()
        jtemp42 = jtemp43%jm_toString_0()
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_OBJECTCONFIG, Encoder_jm_encode_1(JR_getBytes(jtemp42)))
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_TEMPLATEFILENAME, this%f_templateFileName)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_TEMPLATE, this%f_template)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_DATAFILENAME, this%f_dataFileName)
        jdiscardRef => j_hashMap%jm_put_2(j_transformInfoData%f_DATA, Encoder_jm_encode_1(JR_getBytes(this%f_data)))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp44 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp44%jm_toString_0()
        jtemp45 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp45%f_LASTMODIFIED, j_time)
        jresult => j_hashMap
        return
  end function

  recursive function TransformInfo_jm_toVector_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(Calendar), pointer :: j_calendar
    character(len=:), allocatable :: j_time
    character(len=:), allocatable :: jtemp46
    class(TransformInfoObjectConfigInterface), pointer :: jtemp47
    integer(8) :: jtemp48
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_name))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_storeName))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_objectFileName))
        jdiscardBoolean = j_vector%jm_add_1(this%f_anyType)
        jdiscardBoolean = j_vector%jm_add_1(this%jm_getObjectConfigFile_0())
        jtemp47 => this%jm_getObjectConfigInterface_0()
        jtemp46 = jtemp47%jm_toString_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(Encoder_jm_encode_1(JR_getBytes(jtemp46))))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_templateFileName))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_template))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_dataFileName))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(Encoder_jm_encode_1(JR_getBytes(this%f_data))))
        j_calendar => Calendar_jm_getInstance_0()
        jtemp48 = j_calendar%jm_getTimeInMillis_0()
        j_time = jtemp48%jm_toString_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_time))
        jresult => j_vector
        return
  end function

  recursive function TransformInfo_jm_getKey_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(JObject), pointer :: jresult
        jresult => this%jm_getName_0()
        return
  end function

  recursive subroutine TransformInfo_jm_setChild_0(this)
    class(TransformInfo), target :: this
        this%f_isChild = .true.
  end subroutine

  recursive function TransformInfo_jm_isChild_0(this) result(jresult)
    class(TransformInfo), target :: this
    logical :: jresult
        jresult = this%f_isChild
        return
  end function

  recursive function TransformInfo_jm_getObjectConfigInterface_0(this) result(jresult)
    class(TransformInfo), target :: this
    class(TransformInfoObjectConfigInterface), pointer :: jresult
        jresult => this%f_objectConfigInterface
        return
  end function

  recursive subroutine TransformInfo_jm_setObjectConfigInterface_1(this, j_transformInfoObjectConfigInterface)
    class(TransformInfo), target :: this
    class(TransformInfoObjectConfigInterface), target, optional :: j_transformInfoObjectConfigInterface
        this%f_objectConfigInterface => j_transformInfoObjectConfigInterface
  end subroutine
end module TransformInfo_m

