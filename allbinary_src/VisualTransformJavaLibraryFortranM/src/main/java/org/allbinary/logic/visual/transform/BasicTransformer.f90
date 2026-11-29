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
! package org.allbinary.logic.visual.transform
module BasicTransformer_m
  use JR_m
  use ByteArrayInputStream_m
  use ByteArrayOutputStream_m
  use InputStream_m
  use BasicUriResolver_m
  use LogUtil_m
  use AbCrypt_m
  use KeySpecFactory_m
  use AbFileInputStream_m
  use StreamUtil_m
  use AbFile_m
  use AbPathData_m
  use PathUtil_m
  use StringMaker_m
  use AbKeys_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use TransformInfoTemplateData_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbTransformer_m
  use String_m
  implicit none

  type, extends(AbTransformer) :: BasicTransformer
    class(StreamUtil), pointer :: f_streamUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
  contains
    procedure :: jm_setEncryptedTemplateFileAsInputStream_1 => BasicTransformer_jm_setEncryptedTemplateFileAsInputStream_1
    procedure :: jm_setEncryptedTemplateAsInputStream_0 => BasicTransformer_jm_setEncryptedTemplateAsInputStream_0
    procedure :: jm_setTemplateAsInputStream_0 => BasicTransformer_jm_setTemplateAsInputStream_0
  end type


contains

  function BasicTransformer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTransformer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTransformer)
      jresult => object
    end select
  end function

  recursive function BasicTransformer_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicTransformer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicTransformer'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_streamUtil => StreamUtil_jm_getInstance_0()
    
        continue ! super()
        this%f_abeClientInformation => j_abeClientInformation
        call this%jm_setTemplateAsInputStream_0()
  end function

  recursive subroutine BasicTransformer_jm_setEncryptedTemplateFileAsInputStream_1(this, j_file)
    class(BasicTransformer), target :: this
    class(AbFile), target, optional :: j_file
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(AbFileInputStream), pointer :: j_inputStream
    class(AbCrypt), pointer :: j_abCrypt
    integer(4), allocatable :: j_decrypted(:)
    class(StringMaker), pointer :: j_stringBuffer
    class(AbKeys), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(TransformInfoTemplateData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_outputStream => null()
        j_inputStream => null()
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            j_inputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
            j_outputStream => ByteArrayOutputStream_jcast(this%f_streamUtil%jm_get_3(j_inputStream, j_outputStream, JR_newIntArray(16384)))
            jtemp1 => AbKeys_jm_getInstance_0()
            j_abCrypt => AbCrypt_jnew_2(KeySpecFactory_jstatic_DESEDE(), jtemp1%jm_getKey_2(this%f_abeClientInformation, j_file%jm_getAbsolutePath_0()))
            j_decrypted = j_abCrypt%jm_decrypt_1(j_outputStream%jm_toByteArray_0())
            associate (jstatic_N73890 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N73890%jm_contains_1(jtemp2%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3((JR_unescape('Decrypted Template: \n') // JR_fromBytes(j_decrypted)), this, 'setEncryptedTemplateFileAsInputStream(file)')
            end if
            end associate
            call this%jm_setInputStream_1(InputStream_jcast(ByteArrayInputStream_jnew_1(j_decrypted)))
            jtemp3 => TransformInfoTemplateData_jm_getInstance_0()
            call this%jm_setURIResolver_1(URIResolver_jcast(BasicUriResolver_jnew_1(jtemp3%f_ENCRYPTED_EXTENSION)))
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_outputStream)
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_inputStream)
  end subroutine

  recursive subroutine BasicTransformer_jm_setEncryptedTemplateAsInputStream_0(this)
    class(BasicTransformer), target :: this
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(ByteArrayInputStream), pointer :: j_inputStream
    class(AbCrypt), pointer :: j_abCrypt
    integer(4), allocatable :: j_decrypted(:)
    character(len=:), allocatable :: jtemp5
    class(TransformInfoInterface), pointer :: jtemp6
    class(AbKeys), pointer :: jtemp7
    class(TransformInfoInterface), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(TransformInfoTemplateData), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(TransformInfoInterface), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_outputStream => null()
        j_inputStream => null()
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            jtemp6 => this%jm_getTransformInfoInterface_0()
            jtemp5 = jtemp6%jm_getTemplate_0()
            j_inputStream => ByteArrayInputStream_jnew_1(JR_getBytes(jtemp5))
            j_outputStream => ByteArrayOutputStream_jcast(this%f_streamUtil%jm_get_3(j_inputStream, j_outputStream, JR_newIntArray(16384)))
            jtemp8 => this%jm_getTransformInfoInterface_0()
            jtemp7 => AbKeys_jm_getInstance_0()
            j_abCrypt => AbCrypt_jnew_2(KeySpecFactory_jstatic_DESEDE(), jtemp7%jm_getKey_2(this%f_abeClientInformation, jtemp8%jm_getName_0()))
            j_decrypted = j_abCrypt%jm_decrypt_1(j_outputStream%jm_toByteArray_0())
            associate (jstatic_N75051 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75051%jm_contains_1(jtemp9%f_TAGHELPERFACTORY)) then
                call this%f_logUtil%jm_putF_3((JR_unescape('Decrypted Template: \n') // j_decrypted%jm_toString_0()), this, 'setEncryptedTemplateAsInputStream()')
            end if
            end associate
            call this%jm_setInputStream_1(InputStream_jcast(ByteArrayInputStream_jnew_1(j_decrypted)))
            jtemp10 => TransformInfoTemplateData_jm_getInstance_0()
            call this%jm_setURIResolver_1(URIResolver_jcast(BasicUriResolver_jnew_1(jtemp10%f_ENCRYPTED_EXTENSION)))
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_outputStream)
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_inputStream)
  end subroutine

  recursive subroutine BasicTransformer_jm_setTemplateAsInputStream_0(this)
    class(BasicTransformer), target :: this
    class(AbFileInputStream), pointer :: j_inputStream
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(TransformInfoTemplateData), pointer :: j_transformInfoTemplateData
    class(PathUtil), pointer :: j_pathUtil
    character(len=:), allocatable :: j_extension
    character(len=:), allocatable :: j_filePath
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: j_file
    class(AbFile), pointer :: j_encFile
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(TransformInfoInterface), pointer :: jtemp14
    class(TransformInfoInterface), pointer :: jtemp15
    class(TransformInfoInterface), pointer :: jtemp16
    class(TransformInfoInterface), pointer :: jtemp17
    class(LogConfigTypeFactory), pointer :: jtemp18
    class(TransformInfoInterface), pointer :: jtemp19
    class(TransformInfoInterface), pointer :: jtemp20
    class(AbPathData), pointer :: jtemp21
    class(AbPathData), pointer :: jtemp22
    class(LogConfigTypeFactory), pointer :: jtemp23
    class(TransformInfoInterface), pointer :: jtemp24
    class(LogConfigTypeFactory), pointer :: jtemp25
    class(TransformInfoInterface), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(TransformInfoInterface), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
    class(LogConfigTypeFactory), pointer :: jtemp30
    class(LogConfigTypeFactory), pointer :: jtemp31
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => null()
        j_outputStream => null()
        continue ! try
            associate (jstatic_N75649 => LogConfigTypes_jstatic_LOGGING())
            jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75649%jm_contains_1(jtemp13%f_TAGHELPERFACTORY)) then
                jtemp14 => this%jm_getTransformInfoInterface_0()
                call this%f_logUtil%jm_putF_3(jtemp14%jm_log_0(), this, 'setTemplateAsInputStream()')
            end if
            end associate
            j_transformInfoTemplateData => TransformInfoTemplateData_jm_getInstance_0()
            j_pathUtil => PathUtil_jm_getInstance_0()
            jtemp15 => this%jm_getTransformInfoInterface_0()
            if (associated(jtemp15%jm_getTemplateFilePath_0())) then
                jtemp16 => this%jm_getTransformInfoInterface_0()
                j_extension = j_pathUtil%jm_getExtensionWithAbPath_1(jtemp16%jm_getTemplateFilePath_0())
                jtemp17 => this%jm_getTransformInfoInterface_0()
                j_filePath = j_pathUtil%jm_getWithoutExtensionWithAbPath_1(jtemp17%jm_getTemplateFilePath_0())
                associate (jstatic_N76064 => LogConfigTypes_jstatic_LOGGING())
                jtemp18 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76064%jm_contains_1(jtemp18%f_TAGHELPERFACTORY)) then
                    jtemp19 => this%jm_getTransformInfoInterface_0()
                    call this%f_logUtil%jm_putF_3(jtemp19%jm_log_0(), this, 'setTemplateAsInputStream()')
                end if
                end associate
                if ((JR_compareTo(j_extension, j_transformInfoTemplateData%f_UNCRYPTED_EXTENSION) == 0)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(j_filePath)
                    jtemp22 => AbPathData_jm_getInstance_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp22%f_EXTENSION_SEP)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoTemplateData%f_ENCRYPTED_EXTENSION)
                    j_encFile => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
                    associate (jstatic_N76853 => LogConfigTypes_jstatic_LOGGING())
                    jtemp23 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N76853%jm_contains_1(jtemp23%f_TAGHELPERFACTORY)) then
                        jtemp24 => this%jm_getTransformInfoInterface_0()
                        call this%f_logUtil%jm_putF_3(jtemp24%jm_log_0(), this, 'setTemplateAsInputStream()')
                    end if
                    end associate
                    associate (jstatic_N76967 => LogConfigTypes_jstatic_LOGGING())
                    jtemp25 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N76967%jm_contains_1(jtemp25%f_TAGHELPERFACTORY)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('Encrypted Template File isFile=')
                        jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_encFile%jm_isFile_0())
                        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nEncTemplateFilePath: '))
                        jdiscardRef => j_stringBuffer%jm_append_1(j_encFile%jm_getPath_0())
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'setTemplateAsInputStream()')
                    end if
                    end associate
                    if (j_encFile%jm_isFile_0()) then
                        call this%jm_setEncryptedTemplateFileAsInputStream_1(j_encFile)
                        return
                    else
                        jtemp26 => this%jm_getTransformInfoInterface_0()
                        j_file => AbFile_jm_createAbFileFromAbPath_1(jtemp26%jm_getTemplateFilePath_0())
                        associate (jstatic_N77339 => LogConfigTypes_jstatic_LOGGING())
                        jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77339%jm_contains_1(jtemp27%f_TAGHELPERFACTORY)) then
                            jtemp28 => this%jm_getTransformInfoInterface_0()
                            call this%f_logUtil%jm_putF_3(jtemp28%jm_log_0(), this, 'setTemplateAsInputStream()')
                        end if
                        end associate
                        associate (jstatic_N77453 => LogConfigTypes_jstatic_LOGGING())
                        jtemp29 => LogConfigTypeFactory_jm_getInstance_0()
                        if (jstatic_N77453%jm_contains_1(jtemp29%f_TAGHELPERFACTORY)) then
                            call this%f_logUtil%jm_putF_3(('Template File isFile=' // JR_boolString(j_file%jm_isFile_0())), this, 'setTemplateAsInputStream()')
                        end if
                        end associate
                        if (j_file%jm_isFile_0()) then
                            j_inputStream => AbFileInputStream_jm_createFromAbFile_1(j_file)
                            j_outputStream => ByteArrayOutputStream_jnew_0()
                            j_outputStream => ByteArrayOutputStream_jcast(this%f_streamUtil%jm_get_3(j_inputStream, j_outputStream, JR_newIntArray(16384)))
                            associate (jstatic_N77756 => LogConfigTypes_jstatic_LOGGING())
                            jtemp30 => LogConfigTypeFactory_jm_getInstance_0()
                            if (jstatic_N77756%jm_contains_1(jtemp30%f_TAGHELPERFACTORY)) then
                                call this%f_logUtil%jm_putF_3(('Template: ' // j_outputStream%jm_toString_0()), this, 'getTemplateAsInputStream()')
                            end if
                            end associate
                            call this%jm_setInputStream_1(InputStream_jcast(ByteArrayInputStream_jnew_1(j_outputStream%jm_toByteArray_0())))
                            call this%jm_setURIResolver_1(URIResolver_jcast(BasicUriResolver_jnew_1(j_transformInfoTemplateData%f_UNCRYPTED_EXTENSION)))
                            return
                        end if
                    end if
                else if ((JR_compareTo(j_extension, j_transformInfoTemplateData%f_ENCRYPTED_EXTENSION) == 0)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(j_filePath)
                    jtemp21 => AbPathData_jm_getInstance_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp21%f_EXTENSION_SEP)
                    jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoTemplateData%f_ENCRYPTED_EXTENSION)
                    j_file => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
                    if (j_file%jm_isFile_0()) then
                        call this%jm_setEncryptedTemplateFileAsInputStream_1(j_file)
                    end if
                else
                    jtemp20 => this%jm_getTransformInfoInterface_0()
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            else
                call this%jm_setEncryptedTemplateAsInputStream_0()
            end if
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_outputStream)
            jdiscardBoolean = this%f_streamUtil%jm_close_1(j_inputStream)
        error stop JR_toString(JR_newJObject('Exception'))
  end subroutine
end module BasicTransformer_m

