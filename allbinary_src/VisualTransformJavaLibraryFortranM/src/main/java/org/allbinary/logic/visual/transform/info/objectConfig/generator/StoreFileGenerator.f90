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
! package org.allbinary.logic.visual.transform.info.objectConfig.generator
module StoreFileGenerator_m
  use JR_m
  use ByteArrayInputStream_m
  use InputStream_m
  use HashMap_m
  use URLGLOBALS_m
  use StdUtil_m
  use WeblisketSession_m
  use LogUtil_m
  use InputOutputTypeData_m
  use AbFile_m
  use FileUtil_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use Replace_m
  use TransformInfoHttpInterface_m
  use TransformInfoHttpStoreInterface_m
  use TransformInfoInterface_m
  use TransformInfosData_m
  use CommonSeps_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigGenerator_m
  use String_m
  implicit none

  type, extends(TransformInfoObjectConfigGenerator) :: StoreFileGenerator
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_output
    class(AbPath), pointer :: f_fileAbPath => null()
    class(AbFile), pointer :: f_file => null()
  contains
    procedure :: jm_process_1 => StoreFileGenerator_jm_process_1
  end type


contains

  function StoreFileGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFileGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFileGenerator)
      jresult => object
    end select
  end function

  recursive function StoreFileGenerator_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreFileGenerator), pointer :: this
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(WeblisketSession), pointer :: j_weblisketSession
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPath), pointer :: j_abPath
    character(len=:), allocatable :: j_fileName
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    class(TransformInfoHttpStoreInterface), pointer :: j_transformInfoHttpStoreInterface
    class(HashMap), pointer :: j_outputMappingHashMap
    class(Replace), pointer :: j_replace
    character(len=:), allocatable :: j_tempOutput
    class(AbPathData), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(InputOutputTypeData), pointer :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(StdUtil), pointer :: jtemp7
    class(TransformInfosData), pointer :: jtemp8
    class(TransformInfosData), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(StringUtil), pointer :: jtemp11
    class(HashMap), pointer :: jtemp12
    class(InputOutputTypeData), pointer :: jtemp13
    class(InputOutputTypeData), pointer :: jtemp14
    class(AbPathData), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreFileGenerator'
    this%f_output = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
        j_weblisketSession => WeblisketSession_jnew_2(j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_weblisketSession%jm_getStoreName_0())
        jtemp1 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%f_SEPARATOR)
        jtemp2 => StringUtil_jm_getInstance_0()
        j_abPath => AbPath_jnew_2(j_stringBuffer%jm_toString_0(), jtemp2%f_EMPTY_STRING)
        jtemp4 => InputOutputTypeData_jm_getInstance_0()
        jtemp3 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
        j_fileName = JR_toString(jtemp3%jm_get_1(jtemp4%f_FILE))
        j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
        if (j_stringValidationUtil%jm_isEmpty_1(j_fileName)) then
            j_transformInfoHttpStoreInterface => TransformInfoHttpStoreInterface_jcast(j_transformInfoInterface)
            jtemp6 = j_transformInfoHttpStoreInterface%jm_getStoreName_0()
            jtemp5 = j_transformInfoInterface%jm_getName_0()
            j_fileName = JR_substring(jtemp5, (len(jtemp6) + 1))
            jtemp7 => StdUtil_jm_getInstance_0()
            j_outputMappingHashMap => jtemp7%jm_createHashMap_0()
            jtemp8 => TransformInfosData_jm_getInstance_0()
            jdiscardRef => j_outputMappingHashMap%jm_put_2(jtemp8%f_PREVIEW, 'Preview')
            jtemp9 => TransformInfosData_jm_getInstance_0()
            jdiscardRef => j_outputMappingHashMap%jm_put_2(jtemp9%f_SMALL_PREVIEW, 'SmallPreview')
            jtemp10 => CommonSeps_jm_getInstance_0()
            jtemp11 => StringUtil_jm_getInstance_0()
            jdiscardRef => j_outputMappingHashMap%jm_put_2(jtemp10%f_SPACE, jtemp11%f_EMPTY_STRING)
            j_replace => Replace_jnew_1(j_outputMappingHashMap)
            j_fileName = j_replace%jm_all_1(j_fileName)
        end if
        if (j_stringValidationUtil%jm_isEmpty_1(j_fileName)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jtemp13 => InputOutputTypeData_jm_getInstance_0()
        jtemp12 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
        j_tempOutput = JR_toString(jtemp12%jm_get_1(jtemp13%f_NAME))
        if (j_stringValidationUtil%jm_isEmpty_1(j_tempOutput)) then
            jtemp14 => InputOutputTypeData_jm_getInstance_0()
            j_tempOutput = jtemp14%f_DEFAULT
        end if
        this%f_output = j_tempOutput
        if (j_stringValidationUtil%jm_isEmpty_1(this%f_output)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        jtemp15 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp15%f_EXTENSION_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_output)
        j_abPath => AbPath_jnew_2(j_abPath%jm_toString_0(), j_stringBuffer%jm_toString_0())
        this%f_fileAbPath => j_abPath
        this%f_file => AbFile_jm_createAbFileFromAbPath_1(this%f_fileAbPath)
        associate (jstatic_N75874 => LogConfigTypes_jstatic_LOGGING())
        jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75874%jm_contains_1(jtemp16%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('File: ' // this%f_fileAbPath%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function StoreFileGenerator_jm_process_1(this, j_input) result(jresult)
    class(StoreFileGenerator), target :: this
    character(len=*), intent(in) :: j_input
    character(len=:), allocatable :: jresult
    class(InputStream), pointer :: j_inputStream
    class(LogConfigTypeFactory), pointer :: jtemp17
    class(FileUtil), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(StringUtil), pointer :: jtemp20
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N76065 => LogConfigTypes_jstatic_LOGGING())
        jtemp17 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76065%jm_contains_1(jtemp17%f_VIEW)) then
            call this%f_logUtil%jm_putF_3('Processing', this, this%f_commonStrings%f_PROCESS)
        end if
        end associate
        if ((.not. this%f_file%jm_exists_0())) then
            jdiscardBoolean = this%f_file%jm_createNewFile_0()
        end if
        if (this%f_file%jm_exists_0()) then
            j_inputStream => ByteArrayInputStream_jnew_1(JR_getBytes(j_input))
            jtemp18 => FileUtil_jm_getInstance_0()
            call jtemp18%jm_write_2(j_inputStream, this%f_file)
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        associate (jstatic_N76429 => LogConfigTypes_jstatic_LOGGING())
        jtemp19 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N76429%jm_contains_1(jtemp19%f_VIEW)) then
            call this%f_logUtil%jm_putF_3('Processed', this, this%f_commonStrings%f_PROCESS)
        end if
        end associate
        jtemp20 => StringUtil_jm_getInstance_0()
        jresult = jtemp20%f_EMPTY_STRING
        return
  end function
end module StoreFileGenerator_m

