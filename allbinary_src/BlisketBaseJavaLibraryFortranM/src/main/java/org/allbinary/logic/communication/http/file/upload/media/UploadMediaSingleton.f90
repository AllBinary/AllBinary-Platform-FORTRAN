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
! package org.allbinary.logic.communication.http.file.upload.media
module UploadMediaSingleton_m
  use JR_m
  use HashMap_m
  use Set_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use MediaData_m
  use MediaIOUtil_m
  use MediaTypeData_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: UploadMediaSingleton
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_readerFileTypesHashMap => null()
    class(HashMap), pointer :: f_writerFileTypesHashMap => null()
  contains
    procedure :: jm_isReaderSupported_1 => UploadMediaSingleton_jm_isReaderSupported_1
    procedure :: jm_isWriterSupported_1 => UploadMediaSingleton_jm_isWriterSupported_1
    procedure :: jm_isSupported_1 => UploadMediaSingleton_jm_isSupported_1
    procedure :: jm_isMedia_2 => UploadMediaSingleton_jm_isMedia_2
    procedure :: jm_isReaderMedia_2 => UploadMediaSingleton_jm_isReaderMedia_2
    procedure :: jm_isWriterMedia_2 => UploadMediaSingleton_jm_isWriterMedia_2
    procedure :: jm_isMedia_3 => UploadMediaSingleton_jm_isMedia_3
  end type

  class(UploadMediaSingleton), pointer, save :: UploadMediaSingleton_jcell_uploadMedia => null()
  logical, save :: UploadMediaSingleton_jset_uploadMedia = .false.

contains

  function UploadMediaSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UploadMediaSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UploadMediaSingleton)
      jresult => object
    end select
  end function

  function UploadMediaSingleton_jstatic_uploadMedia() result(jresult)
    class(UploadMediaSingleton), pointer :: jresult
    if (.not. UploadMediaSingleton_jset_uploadMedia) then
      UploadMediaSingleton_jset_uploadMedia = .true.
    end if
    jresult => UploadMediaSingleton_jcell_uploadMedia
  end function

  subroutine UploadMediaSingleton_jsetstatic_uploadMedia(jvalue)
    class(UploadMediaSingleton), target, optional :: jvalue
    UploadMediaSingleton_jset_uploadMedia = .true.
    if (present(jvalue)) then
      UploadMediaSingleton_jcell_uploadMedia => jvalue
    else
      UploadMediaSingleton_jcell_uploadMedia => null()
    end if
  end subroutine

  recursive function UploadMediaSingleton_jnew_0() result(this)
    class(UploadMediaSingleton), pointer :: this
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_mediaDataNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_mediaDataName
    class(MediaData), pointer :: j_mediaData
    integer(4) :: j_index
    class(MediaIOUtil), pointer :: j_mediaIOUtil
    character(len=:), allocatable :: j_RESIZABLE_MEDIA
    type(JString), allocatable :: j_readerFileTypes(:)
    type(JString), allocatable :: j_writerFileTypes(:)
    class(StringMaker), pointer :: j_stringBuffer
    class(StdUtil), pointer :: jtemp1
    class(StdUtil), pointer :: jtemp2
    class(MediaTypeData), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UploadMediaSingleton'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_readerFileTypesHashMap => jtemp1%jm_createHashMap_0()
        jtemp2 => StdUtil_jm_getInstance_0()
        this%f_writerFileTypesHashMap => jtemp2%jm_createHashMap_0()
        j_hashMap => MediaData_jm_toHashMap_0()
        j_set => j_hashMap%jm_keySet_0()
        j_mediaDataNameArray = j_set%jm_toArray_0()
        j_size = size(j_mediaDataNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_mediaDataName = JR_toString(j_mediaDataNameArray((j_index) + 1)%v)
            j_mediaData => MediaData_jcast(j_hashMap%jm_get_1(j_mediaDataName))
            jdiscardRef => this%f_readerFileTypesHashMap%jm_put_2(j_mediaData%jm_getName_0(), j_mediaData%jm_getType_0())
            j_index = j_index + 1
        end do
        j_mediaIOUtil => MediaIOUtil_jm_getInstance_0()
        jtemp3 => MediaTypeData_jm_getInstance_0()
        j_RESIZABLE_MEDIA = jtemp3%f_RESIZABLE_MEDIA
        j_readerFileTypes = j_mediaIOUtil%jm_getReaderFormatNames_0()
        j_index = 0
        do while ((j_index < size(j_readerFileTypes, 1)))
            jdiscardRef => this%f_readerFileTypesHashMap%jm_put_2(j_readerFileTypes((j_index) + 1)%v, j_RESIZABLE_MEDIA)
            j_index = j_index + 1
        end do
        j_writerFileTypes = j_mediaIOUtil%jm_getWriterFormatNames_0()
        j_index = 0
        do while ((j_index < size(j_writerFileTypes, 1)))
            jdiscardRef => this%f_writerFileTypesHashMap%jm_put_2(j_writerFileTypes((j_index) + 1)%v, j_RESIZABLE_MEDIA)
            j_index = j_index + 1
        end do
        associate (jstatic_N70782 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70782%jm_contains_1(jtemp4%f_HTTPREQUEST)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Supported Media Readers: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_readerFileTypesHashMap%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' Writers: ')
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_writerFileTypesHashMap%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive function UploadMediaSingleton_jm_getInstance_0() result(jresult)
    class(UploadMediaSingleton), pointer :: jresult
        if ((.not. associated(UploadMediaSingleton_jstatic_uploadMedia()))) then
            call UploadMediaSingleton_jsetstatic_uploadMedia(UploadMediaSingleton_jnew_0())
        end if
        jresult => UploadMediaSingleton_jstatic_uploadMedia()
        return
  end function

  recursive function UploadMediaSingleton_jm_isReaderSupported_1(this, j_mediaFileType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    logical :: jresult
        jresult = this%f_readerFileTypesHashMap%jm_containsKey_1(j_mediaFileType)
        return
  end function

  recursive function UploadMediaSingleton_jm_isWriterSupported_1(this, j_mediaFileType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    logical :: jresult
        jresult = this%f_readerFileTypesHashMap%jm_containsKey_1(j_mediaFileType)
        return
  end function

  recursive function UploadMediaSingleton_jm_isSupported_1(this, j_mediaFileType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    logical :: jresult
    logical :: jsc_N71390
        jsc_N71390 = this%jm_isReaderSupported_1(j_mediaFileType)
        if (jsc_N71390) then
            jsc_N71390 = this%jm_isWriterSupported_1(j_mediaFileType)
        end if
        jresult = jsc_N71390
        return
  end function

  recursive function UploadMediaSingleton_jm_isMedia_2(this, j_mediaFileType, j_aMediaType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    character(len=*), intent(in) :: j_aMediaType
    logical :: jresult
    logical :: jsc_N71489
        jsc_N71489 = this%jm_isReaderMedia_2(j_mediaFileType, j_aMediaType)
        if (jsc_N71489) then
            jsc_N71489 = this%jm_isWriterMedia_2(j_mediaFileType, j_aMediaType)
        end if
        jresult = jsc_N71489
        return
  end function

  recursive function UploadMediaSingleton_jm_isReaderMedia_2(this, j_mediaFileType, j_aMediaType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    character(len=*), intent(in) :: j_aMediaType
    logical :: jresult
        jresult = this%jm_isMedia_3(j_mediaFileType, j_aMediaType, this%f_readerFileTypesHashMap)
        return
  end function

  recursive function UploadMediaSingleton_jm_isWriterMedia_2(this, j_mediaFileType, j_aMediaType) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    character(len=*), intent(in) :: j_aMediaType
    logical :: jresult
        jresult = this%jm_isMedia_3(j_mediaFileType, j_aMediaType, this%f_writerFileTypesHashMap)
        return
  end function

  recursive function UploadMediaSingleton_jm_isMedia_3(this, j_mediaFileType, j_aMediaType, j_hashMap) result(jresult)
    class(UploadMediaSingleton), target :: this
    character(len=*), intent(in) :: j_mediaFileType
    character(len=*), intent(in) :: j_aMediaType
    class(HashMap), target, optional :: j_hashMap
    logical :: jresult
    character(len=:), allocatable :: j_mediaType
        if (j_hashMap%jm_containsKey_1(j_mediaFileType)) then
            j_mediaType = JR_toString(j_hashMap%jm_get_1(j_mediaFileType))
            if ((JR_compareTo(j_mediaType, j_aMediaType) == 0)) then
                jresult = .true.
                return
            else
                jresult = .false.
                return
            end if
        else
            jresult = .false.
            return
        end if
  end function
end module UploadMediaSingleton_m

