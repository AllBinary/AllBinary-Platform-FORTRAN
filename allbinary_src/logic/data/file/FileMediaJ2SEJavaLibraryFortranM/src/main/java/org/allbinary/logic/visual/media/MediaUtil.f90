! Generated Code Do Not Modify
! package org.allbinary.logic.visual.media
module MediaUtil_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use HashMap_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFile_m
  use StringMaker_m
  use ImageUtil_m
  use CommonLabels_m
  use ImageIOUtil_m
  use MediaData_m
  implicit none

  type, extends(JObject) :: MediaUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_saveImageFile_6 => MediaUtil_jm_saveImageFile_6
  end type

  class(MediaUtil), pointer, save :: MediaUtil_jcell_instance => null()
  logical, save :: MediaUtil_jset_instance = .false.

contains

  function MediaUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MediaUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MediaUtil)
      jresult => object
    end select
  end function

  function MediaUtil_jstatic_instance() result(jresult)
    class(MediaUtil), pointer :: jresult
    if (.not. MediaUtil_jset_instance) then
      MediaUtil_jset_instance = .true.
      MediaUtil_jcell_instance => MediaUtil_jnew_0()
    end if
    jresult => MediaUtil_jcell_instance
  end function

  subroutine MediaUtil_jsetstatic_instance(jvalue)
    class(MediaUtil), target, optional :: jvalue
    MediaUtil_jset_instance = .true.
    if (present(jvalue)) then
      MediaUtil_jcell_instance => jvalue
    else
      MediaUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function MediaUtil_jnew_0() result(this)
    class(MediaUtil), pointer :: this
    allocate(this)
    this%jclass = 'MediaUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function MediaUtil_jm_getInstance_0() result(jresult)
    class(MediaUtil), pointer :: jresult
        jresult => MediaUtil_jstatic_instance()
        return
  end function

  recursive subroutine MediaUtil_jm_saveImageFile_6(this, j_originalImageFile, j_newImageFileName, j_category, j_mediaData, j_newWidth, j_newHeight)
    class(MediaUtil), target :: this
    class(AbFile), target, optional :: j_originalImageFile
    character(len=*), intent(in) :: j_newImageFileName
    character(len=*), intent(in) :: j_category
    class(MediaData), target, optional :: j_mediaData
    integer(4), value :: j_newWidth
    integer(4), value :: j_newHeight
    class(BufferedImage), pointer :: j_bufferedImage
    class(HashMap), pointer :: j_hashMap
    class(AbFile), pointer :: j_imageFile
    class(ImageUtil), pointer :: j_imageUtil
    class(BufferedImage), pointer :: j_newBufferedImage
    logical :: j_isWritten
    class(CommonLabels), pointer :: j_commonLabels
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    logical :: jsc_N72052
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jsc_N72052 = (.not. present(j_originalImageFile))
        if (.not. jsc_N72052) then
            jsc_N72052 = (.not. j_originalImageFile%jm_isFile_0())
        end if
        if (jsc_N72052) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_bufferedImage => ImageIOUtil_jm_read_1(j_originalImageFile)
        if ((.not. associated(j_bufferedImage))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        associate (jstatic_N72239 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72239%jm_contains_1(jtemp1%f_VIEW)) then
            j_hashMap => this%jm_getImageBufferPropertyHashMap_1(j_bufferedImage)
            call this%f_logUtil%jm_putF_3(('Image Properties: ' // j_hashMap%jm_toString_0()), this, 'saveImageFile()')
        end if
        end associate
        j_imageFile => AbFile_jm_createAbFile_1((j_category // j_newImageFileName))
        jdiscardBoolean = j_imageFile%jm_createNewFile_0()
        j_imageUtil => ImageUtil_jm_getInstance_0()
        j_newBufferedImage => j_imageUtil%jm_createBufferedImageForSave_3(j_bufferedImage, j_newWidth, j_newHeight)
        j_isWritten = ImageIOUtil_jm_write_3(RenderedImage_jcast(j_newBufferedImage), j_mediaData%jm_getName_0(), j_imageFile)
        if ((.not. j_isWritten)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        associate (jstatic_N72755 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72755%jm_contains_1(jtemp2%f_VIEW)) then
            j_commonLabels => CommonLabels_jm_getInstance_0()
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Get Path: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_originalImageFile%jm_getPath_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nNewImageFileName: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_newImageFileName)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nCategory: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_category)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nSave File Type: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_mediaData%jm_getName_0())
            jtemp3 => j_stringBuffer%jm_append_1(JR_unescape('\nNew'))
            jdiscardRef => jtemp3%jm_append_1(j_commonLabels%f_WIDTH_LABEL)
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_newWidth)
            jtemp4 => j_stringBuffer%jm_append_1(JR_unescape('\nNew'))
            jdiscardRef => jtemp4%jm_append_1(j_commonLabels%f_HEIGHT_LABEL)
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_newHeight)
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nFile Length: '))
            jdiscardRef => j_stringBuffer%jm_appendlong_1(int(j_originalImageFile%jm_length_0(), 8))
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nNew File Length: '))
            jdiscardRef => j_stringBuffer%jm_appendlong_1(int(j_imageFile%jm_length_0(), 8))
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'saveImageFile()')
        end if
        end associate
  end subroutine

  recursive function MediaUtil_jm_getImageBufferPropertyHashMap_1(j_bufferedImage) result(jresult)
    class(BufferedImage), target, optional :: j_bufferedImage
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    type(JString), allocatable :: j_propertyStringArray(:)
    class(JObject), pointer :: j_propertyObject
    integer(4) :: j_index
    class(StdUtil), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp5%jm_createHashMap_0()
        j_propertyStringArray = j_bufferedImage%jm_getPropertyNames_0()
        if (allocated(j_propertyStringArray)) then
            j_index = 0
            do while ((j_index < size(j_propertyStringArray, 1)))
                j_propertyObject => j_bufferedImage%jm_getProperty_1(j_propertyStringArray((j_index) + 1)%v)
                jdiscardRef => j_hashMap%jm_put_2(j_propertyStringArray((j_index) + 1)%v, JR_toString(j_propertyObject))
                j_index = j_index + 1
            end do
        end if
        jresult => j_hashMap
        return
  end function
end module MediaUtil_m

