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
! package org.allbinary.input.media.image.capture
module CapturedImageInputOutput_m
  use JR_m
  use BufferedImage_m
  use ImageOutputData_m
  use LogUtil_m
  use LongUtil_m
  use StringMaker_m
  use AutomaticCacheInterface_m
  use MediaDataFactory_m
  use ImagePersistanceUtil_m
  use ImageUtil_m
  use BufferedImageFrameCacheable_m
  use ImageIOInterface_m
  use CommonStrings_m
  use Long_m
  use CapturedBufferedImagesCacheSingleton_m
  implicit none

  type, extends(ImageIOInterface) :: CapturedImageInputOutput
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_save_1 => CapturedImageInputOutput_jm_save_1
    procedure :: jm_save_2 => CapturedImageInputOutput_jm_save_2
  end type


contains

  function CapturedImageInputOutput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapturedImageInputOutput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapturedImageInputOutput)
      jresult => object
    end select
  end function

  function CapturedImageInputOutput_jnew_0() result(this)
    class(CapturedImageInputOutput), pointer :: this
    allocate(this)
    this%jclass = 'CapturedImageInputOutput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive subroutine CapturedImageInputOutput_jm_save_1(this, j_frame)
    class(CapturedImageInputOutput), target :: this
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(BufferedImageFrameCacheable), pointer :: j_capturedBufferedImageCacheable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        associate (jstatic_N69965 => AutomaticCacheInterface_jcast(CapturedBufferedImagesCacheSingleton_jm_getInstance_0()))
        j_capturedBufferedImageCacheable => BufferedImageFrameCacheable_jcast(jstatic_N69965%jm_get_1(j_frame))
        end associate
        call this%f_logUtil%jm_putF_3((('Saving: ' // j_capturedBufferedImageCacheable%jm_toString_0())), this, j_commonStrings%f_SAVE)
        call this%jm_save_2(j_capturedBufferedImageCacheable%jm_getBufferedImage_0(), j_frame)
  end subroutine

  recursive subroutine CapturedImageInputOutput_jm_save_2(this, j_bufferedImage, j_frame)
    class(CapturedImageInputOutput), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    integer(8), value :: j_frame
    class(CommonStrings), pointer :: j_commonStrings
    class(ImageUtil), pointer :: j_imageUtil
    class(StringMaker), pointer :: j_filePathStringBuffer
    character(len=:), allocatable :: j_filePath
    class(ImagePersistanceUtil), pointer :: j_imagePersistanceUtil
    class(MediaDataFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_imageUtil => ImageUtil_jm_getInstance_0()
        j_filePathStringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_filePathStringBuffer%jm_append_1(ImageOutputData_jstatic_SAVE_PATH())
        jdiscardRef => j_filePathStringBuffer%jm_append_1(LongUtil_jm_fillIn_1(JR_toString(j_frame)))
        jtemp1 => MediaDataFactory_jm_getInstance_0()
        jdiscardRef => j_filePathStringBuffer%jm_append_1(jtemp1%f_JPG%jm_getExtension_0())
        j_filePath = j_filePathStringBuffer%jm_toString_0()
        call this%f_logUtil%jm_putF_3(((('Image File Path: ' // j_filePath) // j_imageUtil%jm_toString_1(j_bufferedImage))), this, j_commonStrings%f_SAVE)
        j_imagePersistanceUtil => ImagePersistanceUtil_jm_getInstance_0()
        call j_imagePersistanceUtil%jm_saveWithImageIO_2(j_filePath, j_bufferedImage)
  end subroutine
end module CapturedImageInputOutput_m

