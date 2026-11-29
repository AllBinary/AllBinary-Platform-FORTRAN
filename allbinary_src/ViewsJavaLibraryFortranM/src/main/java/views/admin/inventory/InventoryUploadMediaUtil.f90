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
! package views.admin.inventory
module InventoryUploadMediaUtil_m
  use JR_m
  use ByteArrayInputStream_m
  use StoreFrontInterface_m
  use ItemInterface_m
  use URLGLOBALS_m
  use UploadMediaSingleton_m
  use LogUtil_m
  use AbFile_m
  use FileUtil_m
  use AbPathData_m
  use StringMaker_m
  use StringValidationUtil_m
  use MediaData_m
  use MediaTypeData_m
  use MediaUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: InventoryUploadMediaUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(MediaUtil), pointer :: f_mediaUtil => null()
    integer(4) :: f_LARGEWIDTH = 0
    integer(4) :: f_LARGEHEIGHT = 0
    integer(4) :: f_MEDIUMWIDTH = 0
    integer(4) :: f_MEDIUMHEIGHT = 0
    integer(4) :: f_SMALLWIDTH = 0
    integer(4) :: f_SMALLHEIGHT = 0
    character(len=:), allocatable :: f_SMALL
    character(len=:), allocatable :: f_MEDIUM
    character(len=:), allocatable :: f_LARGE
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
    class(ItemInterface), pointer :: f_itemInterface => null()
  contains
    procedure :: jm_saveFiles_3 => InventoryUploadMediaUtil_jm_saveFiles_3
    procedure :: jm_setFileNames_1 => InventoryUploadMediaUtil_jm_setFileNames_1
  end type


contains

  function InventoryUploadMediaUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryUploadMediaUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryUploadMediaUtil)
      jresult => object
    end select
  end function

  recursive function InventoryUploadMediaUtil_jnew_2(j_storeFrontInterface, j_itemInterface) result(this)
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(ItemInterface), target, optional :: j_itemInterface
    class(InventoryUploadMediaUtil), pointer :: this
    allocate(this)
    this%jclass = 'InventoryUploadMediaUtil'
    this%f_SMALL = ''
    this%f_MEDIUM = ''
    this%f_LARGE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_mediaUtil => MediaUtil_jm_getInstance_0()
    this%f_LARGEWIDTH = 1024
    this%f_LARGEHEIGHT = 1024
    this%f_MEDIUMWIDTH = 256
    this%f_MEDIUMHEIGHT = 256
    this%f_SMALLWIDTH = 128
    this%f_SMALLHEIGHT = 128
    this%f_SMALL = 'Small'
    this%f_MEDIUM = 'Medium'
    this%f_LARGE = 'Large'
    
    
        this%f_storeFrontInterface => j_storeFrontInterface
        this%f_itemInterface => j_itemInterface
  end function

  recursive function InventoryUploadMediaUtil_jm_saveFiles_3(this, j_byteArray, j_fileName, j_mediaData) result(jresult)
    class(InventoryUploadMediaUtil), target :: this
    integer(4) :: j_byteArray(:)
    character(len=*), intent(in) :: j_fileName
    class(MediaData), target, optional :: j_mediaData
    class(ItemInterface), pointer :: jresult
    class(FileUtil), pointer :: j_fileUtil
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_fullPath
    class(AbFile), pointer :: j_imageDirectoryFile
    class(AbFile), pointer :: j_originalImageFile
    class(UploadMediaSingleton), pointer :: j_uploadMedia
    logical :: j_isMediaSupported
    class(MediaData), pointer :: j_defaultMediaData
    logical :: j_isMediaResizable
    logical :: j_isConvertable
    class(AbFile), pointer :: j_smallImageFile
    class(AbFile), pointer :: j_mediumImageFile
    class(AbFile), pointer :: j_largeImageFile
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(MediaTypeData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    logical :: jsc_N74817
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73788 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73788%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(('Start FileName: ' // j_fileName), this, 'saveFiles()')
        end if
        end associate
        jtemp2 => StringValidationUtil_jm_getInstance_0()
        if (jtemp2%jm_isEmpty_1(j_fileName)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_fileUtil => FileUtil_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_storeFrontInterface%jm_getCurrentHostNamePath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getCategory_0())
        j_fullPath = j_stringBuffer%jm_toString_0()
        j_imageDirectoryFile => AbFile_jm_createAbFile_1(j_fullPath)
        if ((.not. j_imageDirectoryFile%jm_isDirectory_0())) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_fullPath)
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        jtemp3 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_EXTENSION_SEP)
        jdiscardRef => j_stringBuffer%jm_append_1(j_mediaData%jm_getName_0())
        j_originalImageFile => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
        associate (jstatic_N74583 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74583%jm_contains_1(jtemp4%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(('Saving Original Image: ' // JR_toString(j_originalImageFile)), this, 'saveFiles()')
        end if
        end associate
        jdiscardBoolean = j_originalImageFile%jm_createNewFile_0()
        call j_fileUtil%jm_write_2(ByteArrayInputStream_jnew_1(j_byteArray), j_originalImageFile)
        j_uploadMedia => UploadMediaSingleton_jm_getInstance_0()
        jsc_N74817 = j_uploadMedia%jm_isWriterSupported_1(j_mediaData%jm_getName_0())
        if (.not. jsc_N74817) then
            jsc_N74817 = j_uploadMedia%jm_isReaderSupported_1(j_mediaData%jm_getName_0())
        end if
        j_isMediaSupported = jsc_N74817
        associate (jstatic_N74914 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74914%jm_contains_1(jtemp5%f_CATEGORY)) then
            jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
            jdiscardRef => j_stringBuffer%jm_append_1('Is Image Type: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_mediaData%jm_getName_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' supported: ')
            jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_isMediaSupported)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'saveFiles()')
        end if
        end associate
        j_defaultMediaData => MediaData_jm_getDefault_0()
        call this%jm_setFileNames_1(j_fileName)
        if (j_isMediaSupported) then
            jtemp6 => MediaTypeData_jm_getInstance_0()
            j_isMediaResizable = j_uploadMedia%jm_isWriterMedia_2(j_mediaData%jm_getName_0(), jtemp6%f_RESIZABLE_MEDIA)
            associate (jstatic_N75359 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75359%jm_contains_1(jtemp7%f_CATEGORY)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1('Is ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_mediaData%jm_toString_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' Image Resize Supported:')
                jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_uploadMedia%jm_isSupported_1(j_mediaData%jm_getName_0()))
                jdiscardRef => j_stringBuffer%jm_append_1(' WriterMedia: ')
                jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_isMediaResizable)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'saveFiles()')
            end if
            end associate
            if (j_isMediaResizable) then
                associate (jstatic_N76994 => LogConfigTypes_jstatic_LOGGING())
                jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76994%jm_contains_1(jtemp10%f_CATEGORY)) then
                    call this%f_logUtil%jm_putF_3(('Saving Small Image: ' // this%f_itemInterface%jm_getSmallImage_0()), this, 'saveFiles()')
                end if
                end associate
                call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getSmallImage_0(), j_fullPath, j_mediaData, this%f_SMALLWIDTH, this%f_SMALLHEIGHT)
                call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getMediumImage_0(), j_fullPath, j_mediaData, this%f_MEDIUMWIDTH, this%f_MEDIUMHEIGHT)
                call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getLargeImage_0(), j_fullPath, j_mediaData, this%f_LARGEWIDTH, this%f_LARGEHEIGHT)
            else
                j_isConvertable = j_mediaData%jm_isConvertableTo_1(j_defaultMediaData)
                associate (jstatic_N75792 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75792%jm_contains_1(jtemp8%f_CATEGORY)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1('Converting: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_defaultMediaData%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' into ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_mediaData%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' if Convertable is it: ')
                    jdiscardRef => j_stringBuffer%jm_appendboolean_1(j_isConvertable)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'saveFiles()')
                end if
                end associate
                if (j_isConvertable) then
                    associate (jstatic_N76588 => LogConfigTypes_jstatic_LOGGING())
                    jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N76588%jm_contains_1(jtemp9%f_CATEGORY)) then
                        call this%f_logUtil%jm_putF_3(('Saving Small Image: ' // this%f_itemInterface%jm_getSmallImage_0()), this, 'saveFiles()')
                    end if
                    end associate
                    call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getSmallImage_0(), j_fullPath, j_defaultMediaData, this%f_SMALLWIDTH, this%f_SMALLHEIGHT)
                    call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getMediumImage_0(), j_fullPath, j_defaultMediaData, this%f_MEDIUMWIDTH, this%f_MEDIUMHEIGHT)
                    call this%f_mediaUtil%jm_saveImageFile_6(j_originalImageFile, this%f_itemInterface%jm_getLargeImage_0(), j_fullPath, j_defaultMediaData, this%f_LARGEWIDTH, this%f_LARGEHEIGHT)
                else
                    j_smallImageFile => AbFile_jm_createAbFile_1(this%f_itemInterface%jm_getSmallImage_0())
                    jdiscardBoolean = j_smallImageFile%jm_createNewFile_0()
                    call j_fileUtil%jm_write_2(ByteArrayInputStream_jnew_1(j_byteArray), j_smallImageFile)
                    j_mediumImageFile => AbFile_jm_createAbFile_1(this%f_itemInterface%jm_getMediumImage_0())
                    jdiscardBoolean = j_smallImageFile%jm_createNewFile_0()
                    call j_fileUtil%jm_write_2(ByteArrayInputStream_jnew_1(j_byteArray), j_mediumImageFile)
                    j_largeImageFile => AbFile_jm_createAbFile_1(this%f_itemInterface%jm_getSmallImage_0())
                    jdiscardBoolean = j_largeImageFile%jm_createNewFile_0()
                    call j_fileUtil%jm_write_2(ByteArrayInputStream_jnew_1(j_byteArray), j_largeImageFile)
                end if
            end if
        end if
        associate (jstatic_N77400 => LogConfigTypes_jstatic_LOGGING())
        jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77400%jm_contains_1(jtemp11%f_CATEGORY)) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_END, this, 'saveFiles()')
        end if
        end associate
        jresult => this%f_itemInterface
        return
  end function

  recursive subroutine InventoryUploadMediaUtil_jm_setFileNames_1(this, j_fileName)
    class(InventoryUploadMediaUtil), target :: this
    character(len=*), intent(in) :: j_fileName
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_END
    character(len=:), allocatable :: j_newImageFileName
    class(AbPathData), pointer :: jtemp12
    class(MediaData), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getId_0())
        jtemp12 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%f_EXTENSION_SEP)
        jtemp13 => MediaData_jm_getDefault_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp13%jm_getName_0())
        j_END = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_SMALL)
        jdiscardRef => j_stringBuffer%jm_append_1(j_END)
        j_newImageFileName = j_stringBuffer%jm_toString_0()
        call this%f_itemInterface%jm_setSmallImage_1(j_newImageFileName)
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_MEDIUM)
        jdiscardRef => j_stringBuffer%jm_append_1(j_END)
        j_newImageFileName = j_stringBuffer%jm_toString_0()
        call this%f_itemInterface%jm_setMediumImage_1(j_newImageFileName)
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_LARGE)
        jdiscardRef => j_stringBuffer%jm_append_1(j_END)
        j_newImageFileName = j_stringBuffer%jm_toString_0()
        call this%f_itemInterface%jm_setLargeImage_1(j_newImageFileName)
  end subroutine
end module InventoryUploadMediaUtil_m

