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
! package org.allbinary.media.image.comparison
module ComparisonImageInputOutput_m
  use JR_m
  use BufferedImage_m
  use ImageOutputData_m
  use LogUtil_m
  use LongUtil_m
  use StringMaker_m
  use AutomaticCacheInterface_m
  use MediaDataFactory_m
  use ImagePersistanceUtil_m
  use BufferedImageCacheable_m
  use ImageIOInterface_m
  use CommonStrings_m
  use Long_m
  use ImageComparisonResultCacheSingleton_m
  use ImageComparisonResultFrameCacheable_m
  use ImageComparisonResult_m
  use ChangedPixelsUtil_m
  implicit none

  type, extends(ImageIOInterface) :: ComparisonImageInputOutput
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_save_1 => ComparisonImageInputOutput_jm_save_1
    procedure :: jm_save_2 => ComparisonImageInputOutput_jm_save_2
  end type

  character(len=:), allocatable, save :: ComparisonImageInputOutput_jcell_ROOT_NAME
  logical, save :: ComparisonImageInputOutput_jset_ROOT_NAME = .false.

contains

  function ComparisonImageInputOutput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ComparisonImageInputOutput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ComparisonImageInputOutput)
      jresult => object
    end select
  end function

  function ComparisonImageInputOutput_jstatic_ROOT_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ComparisonImageInputOutput_jset_ROOT_NAME) then
      ComparisonImageInputOutput_jset_ROOT_NAME = .true.
      ComparisonImageInputOutput_jcell_ROOT_NAME = '_Changed_'
    end if
    jresult = ComparisonImageInputOutput_jcell_ROOT_NAME
  end function

  subroutine ComparisonImageInputOutput_jsetstatic_ROOT_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ComparisonImageInputOutput_jset_ROOT_NAME = .true.
    ComparisonImageInputOutput_jcell_ROOT_NAME = jvalue
  end subroutine

  recursive function ComparisonImageInputOutput_jnew_0() result(this)
    class(ComparisonImageInputOutput), pointer :: this
    allocate(this)
    this%jclass = 'ComparisonImageInputOutput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine ComparisonImageInputOutput_jm_save_1(this, j_frame)
    class(ComparisonImageInputOutput), target :: this
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(ImageComparisonResultFrameCacheable), pointer :: j_imageComparisonResultFrameCacheable
    class(ImageComparisonResult), pointer :: j_imageComparisonResult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        if ((j_frame > 0)) then
            associate (jstatic_N68884 => AutomaticCacheInterface_jcast(ImageComparisonResultCacheSingleton_jm_getInstance_0()))
            j_imageComparisonResultFrameCacheable => ImageComparisonResultFrameCacheable_jcast(jstatic_N68884%jm_get_1(j_frame))
            end associate
            if (associated(j_imageComparisonResultFrameCacheable)) then
                j_imageComparisonResult => j_imageComparisonResultFrameCacheable%jm_getImageComparisonResult_0()
                call this%jm_save_2(j_imageComparisonResult, j_imageComparisonResultFrameCacheable%jm_getFrame_0())
            else
                call this%f_logUtil%jm_putF_3(('Comparison Results Not Available for Output: ' // JR_toString(j_frame)), this, j_commonStrings%f_SAVE)
            end if
        else
            call this%f_logUtil%jm_putF_3(('No Comparison Results: for first frame: ' // JR_toString(j_frame)), this, j_commonStrings%f_SAVE)
        end if
  end subroutine

  recursive subroutine ComparisonImageInputOutput_jm_save_2(this, j_imageComparisonResult, j_frame)
    class(ComparisonImageInputOutput), target :: this
    class(ImageComparisonResult), target, optional :: j_imageComparisonResult
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(StringMaker), pointer :: j_filePathStringBuffer
    class(StringMaker), pointer :: j_filePathStringBuffer1
    character(len=:), allocatable :: j_filePath1
    class(StringMaker), pointer :: j_filePathStringBuffer2
    character(len=:), allocatable :: j_filePath2
    type(JRef), allocatable :: j_bufferedImageCacheables(:)
    type(JRef), allocatable :: j_bufferedImageArray(:)
    class(ImagePersistanceUtil), pointer :: j_imagePersistanceUtil
    class(MediaDataFactory), pointer :: jtemp1
    class(MediaDataFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_filePathStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer%jm_append_1(ImageOutputData_jstatic_SAVE_PATH())
        jdiscardRef => j_filePathStringBuffer%jm_append_1(LongUtil_jm_fillIn_1(JR_toString(j_frame)))
        jdiscardRef => j_filePathStringBuffer%jm_append_1(ComparisonImageInputOutput_jstatic_ROOT_NAME())
        j_filePathStringBuffer1 => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer1%jm_append_1(j_filePathStringBuffer%jm_toString_0())
        jdiscardRef => j_filePathStringBuffer1%jm_append_1('_1')
        jtemp1 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer1%jm_append_1(jtemp1%f_JPG%jm_getExtension_0())
        j_filePath1 = j_filePathStringBuffer1%jm_toString_0()
        j_filePathStringBuffer2 => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer2%jm_append_1(j_filePathStringBuffer%jm_toString_0())
        jdiscardRef => j_filePathStringBuffer2%jm_append_1('_2')
        jtemp2 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer2%jm_append_1(jtemp2%f_JPG%jm_getExtension_0())
        j_filePath2 = j_filePathStringBuffer2%jm_toString_0()
        j_bufferedImageCacheables = ChangedPixelsUtil_jm_generateBufferedImageChacheables_1(j_imageComparisonResult)
        call this%f_logUtil%jm_putF_3(('Comparison Image File Path 1: ' // j_filePath1), this, j_commonStrings%f_SAVE)
        call this%f_logUtil%jm_putF_3(('Comparison Image File Path 2: ' // j_filePath2), this, j_commonStrings%f_SAVE)
        j_bufferedImageArray = JR_newRefArray(2)
        associate (jstaticref1 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((0) + 1)%v))
        j_bufferedImageArray((0) + 1)%v => jstaticref1%jm_getBufferedImage_0()
        end associate
        associate (jstaticref2 => BufferedImageCacheable_jcast(j_bufferedImageCacheables((1) + 1)%v))
        j_bufferedImageArray((1) + 1)%v => jstaticref2%jm_getBufferedImage_0()
        end associate
        j_imagePersistanceUtil => ImagePersistanceUtil_jm_getInstance_0()
        call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePath1, BufferedImage_jcast(j_bufferedImageArray((0) + 1)%v))
        call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePath2, BufferedImage_jcast(j_bufferedImageArray((1) + 1)%v))
  end subroutine
end module ComparisonImageInputOutput_m

