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
! package org.allbinary.media.image
module ImageCopyUtil_m
  use JR_m
  use Image_m
  use Features_m
  use GameFeatureFactory_m
  use DisplayInfoSingleton_m
  use OpenGLFeatureFactory_m
  use OpenGLUtil_m
  use OpenGLESDeviceImageTranslate_m
  use OpenGLESImage_m
  use OpenGLESImageExclusionUtil_m
  use OpenGLESImageProperties_m
  use LogUtil_m
  use CommonStrings_m
  use ImageData_m
  use SwtDeviceComponent_m
  use PostLoadSwtImmutableImageProcessor_m
  use PostLoadSwtMutableImageProcessor_m
  use SwtImmutableImage_m
  use SwtMutableImage_m
  use SwtOpenGLESImageBridge_m
  use String_m
  implicit none

  type, extends(JObject) :: ImageCopyUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GameFeatureFactory), pointer :: f_gameFeatureFactory => null()
    class(Features), pointer :: f_features => null()
    class(OpenGLFeatureFactory), pointer :: f_openGLFeatureFactory => null()
    class(OpenGLUtil), pointer :: f_openGLUtil => null()
    class(OpenGLESImageExclusionUtil), pointer :: f_openGLESImageExclusionUtil => null()
    character(len=:), allocatable :: f_NO_COPY
    character(len=:), allocatable :: f_UNABLE
    character(len=:), allocatable :: f_INFORMATION
    character(len=:), allocatable :: f_LEADERBOARD
  contains
    procedure :: jm_createImageForRotation_1 => ImageCopyUtil_jm_createImageForRotation_1
    procedure :: jm_createImage_1 => ImageCopyUtil_jm_createImage_1
    procedure :: jm_createImageWH_4 => ImageCopyUtil_jm_createImageWH_4
    procedure :: jm_createImage2_4 => ImageCopyUtil_jm_createImage2_4
    procedure :: jm_createImageScale_3 => ImageCopyUtil_jm_createImageScale_3
  end type

  class(ImageCopyUtil), pointer, save :: ImageCopyUtil_jcell_instance => null()
  logical, save :: ImageCopyUtil_jset_instance = .false.

contains

  function ImageCopyUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageCopyUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageCopyUtil)
      jresult => object
    end select
  end function

  function ImageCopyUtil_jstatic_instance() result(jresult)
    class(ImageCopyUtil), pointer :: jresult
    if (.not. ImageCopyUtil_jset_instance) then
      ImageCopyUtil_jset_instance = .true.
      ImageCopyUtil_jcell_instance => ImageCopyUtil_jnew_0()
    end if
    jresult => ImageCopyUtil_jcell_instance
  end function

  subroutine ImageCopyUtil_jsetstatic_instance(jvalue)
    class(ImageCopyUtil), target, optional :: jvalue
    ImageCopyUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageCopyUtil_jcell_instance => jvalue
    else
      ImageCopyUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageCopyUtil_jnew_0() result(this)
    class(ImageCopyUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageCopyUtil'
    this%f_NO_COPY = ''
    this%f_UNABLE = ''
    this%f_INFORMATION = ''
    this%f_LEADERBOARD = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_gameFeatureFactory => GameFeatureFactory_jm_getInstance_0()
    this%f_features => Features_jm_getInstance_0()
    this%f_openGLFeatureFactory => OpenGLFeatureFactory_jm_getInstance_0()
    this%f_openGLUtil => OpenGLUtil_jm_getInstance_0()
    this%f_openGLESImageExclusionUtil => OpenGLESImageExclusionUtil_jm_getInstance_0()
    this%f_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
    this%f_UNABLE = 'Unable to scale image without dimensions'
    this%f_INFORMATION = 'about_'
    this%f_LEADERBOARD = 'leaderboard'
        continue
  end function

  recursive function ImageCopyUtil_jm_getInstance_0() result(jresult)
    class(ImageCopyUtil), pointer :: jresult
        jresult => ImageCopyUtil_jstatic_instance()
        return
  end function

  recursive function ImageCopyUtil_jm_createImageForRotation_1(this, j_originalImage) result(jresult)
    class(ImageCopyUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), pointer :: jresult
    class(Image), pointer :: j_image
        if (this%f_features%jm_isFeature_1(this%f_openGLFeatureFactory%f_OPENGL)) then
            j_image => j_originalImage
            j_image => SwtOpenGLESImageBridge_jm_addImage_2(this%f_openGLUtil, j_image)
            jresult => j_image
            return
        else
            jresult => this%jm_createImage_1(j_originalImage)
            return
        end if
  end function

  recursive function ImageCopyUtil_jm_createImage_1(this, j_originalImage) result(jresult)
    class(ImageCopyUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), pointer :: jresult
    class(Image), pointer :: j_originalImage2
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(Image), pointer :: j_image
    class(SwtImmutableImage), pointer :: j_originalImmutableImage
    class(SwtMutableImage), pointer :: j_originalMutableImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_originalImage
            return
        end if
        j_originalImage2 => j_originalImage
        if (this%f_features%jm_isFeature_1(this%f_openGLFeatureFactory%f_OPENGL)) then
            if ((j_originalImage%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_originalImage)
                j_originalImage2 => SwtOpenGLESImageBridge_jm_getBitmapImage_1(j_openGLESImage)
            end if
        end if
        j_image => null()
        if (j_originalImage2%jm_isMutable_0()) then
            j_originalMutableImage => SwtMutableImage_jcast(j_originalImage2)
            j_image => SwtMutableImage_jnew_1(SwtDeviceComponent_jm_createImage_1(j_originalMutableImage%f_image%jm_getImageData_0()))
        else
            j_originalImmutableImage => SwtImmutableImage_jcast(j_originalImage2)
            j_image => SwtMutableImage_jnew_1(SwtDeviceComponent_jm_createImage_1(j_originalImmutableImage%f_image%jm_getImageData_0()))
        end if
        j_image => SwtOpenGLESImageBridge_jm_addImage_2(this%f_openGLUtil, j_image)
        jresult => j_image
        return
  end function

  recursive function ImageCopyUtil_jm_createImageWH_4(this, j_originalImage, j_width, j_height, j_mutable) result(jresult)
    class(ImageCopyUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_width
    integer(4), value :: j_height
    logical, value :: j_mutable
    class(Image), pointer :: jresult
    class(Image), pointer :: j_originalImage2
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(Image), pointer :: j_image
    class(SwtImmutableImage), pointer :: j_originalImmutableImage
    class(ImageData), pointer :: j_imageData2
    class(ImageData), pointer :: j_imageData
    class(SwtMutableImage), pointer :: j_originalMutableImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalImage2 => j_originalImage
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_originalImage
            return
        end if
        if (this%f_features%jm_isFeature_1(this%f_openGLFeatureFactory%f_OPENGL)) then
            if (SwtOpenGLESImageBridge_jm_isCustomScaling_2(this%f_openGLESImageExclusionUtil, j_originalImage)) then
                jresult => this%jm_createImage2_4(j_originalImage, j_width, j_height, j_mutable)
                return
            end if
            if ((j_originalImage%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_originalImage)
                j_originalImage2 => SwtOpenGLESImageBridge_jm_getBitmapImage_1(j_openGLESImage)
            end if
        end if
        j_image => null()
        if ((j_originalImage2%jm_isMutable_0() .and. j_mutable)) then
            j_originalMutableImage => SwtMutableImage_jcast(j_originalImage2)
            if (associated(j_originalMutableImage%jm_getImage_0())) then
                j_imageData2 => j_originalMutableImage%f_image%jm_getImageData_0()
                j_imageData => j_imageData2%jm_scaledTo_2(j_width, j_height)
                j_image => SwtMutableImage_jnew_1(SwtDeviceComponent_jm_createImage_1(j_imageData))
            else
                j_image => SwtMutableImage_jnew_2(j_originalMutableImage%jm_getName_0(), PostLoadSwtMutableImageProcessor_jnew_1(j_originalMutableImage))
            end if
        else
            j_originalImmutableImage => SwtImmutableImage_jcast(j_originalImage2)
            if (associated(j_originalImmutableImage%jm_getImage_0())) then
                j_imageData2 => j_originalImmutableImage%f_image%jm_getImageData_0()
                if (((j_width > 0) .and. (j_height > 0))) then
                    j_imageData => j_imageData2%jm_scaledTo_2(j_width, j_height)
                    j_image => SwtImmutableImage_jnew_2(j_originalImage%jm_getName_0(), SwtDeviceComponent_jm_createImage_1(j_imageData))
                else
                    call this%f_logUtil%jm_putF_3(this%f_UNABLE, this, this%f_commonStrings%f_CONSTRUCTOR)
                    j_image => SwtImmutableImage_jnew_2(j_originalImmutableImage%jm_getName_0(), PostLoadSwtImmutableImageProcessor_jnew_1(j_originalImmutableImage))
                end if
            else
                j_image => SwtImmutableImage_jnew_2(j_originalImmutableImage%jm_getName_0(), PostLoadSwtImmutableImageProcessor_jnew_1(j_originalImmutableImage))
            end if
        end if
        j_image => SwtOpenGLESImageBridge_jm_addImage_2(this%f_openGLUtil, j_image)
        jresult => j_image
        return
  end function

  recursive function ImageCopyUtil_jm_createImage2_4(this, j_originalImage, j_width, j_height, j_mutable) result(jresult)
    class(ImageCopyUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_width
    integer(4), value :: j_height
    logical, value :: j_mutable
    class(Image), pointer :: jresult
    class(Image), pointer :: j_originalImage2
    class(Image), pointer :: j_image
    class(SwtImmutableImage), pointer :: j_originalImmutableImage
    class(ImageData), pointer :: j_imageData2
    class(ImageData), pointer :: j_imageData
    class(SwtMutableImage), pointer :: j_originalMutableImage
    class(DisplayInfoSingleton), pointer :: j_displayInfoSingleton
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(OpenGLESImageProperties), pointer :: j_openGLESImageProperties
    class(OpenGLESDeviceImageTranslate), pointer :: j_openGLESDeviceImageTranslate
    integer(4) :: j_openGLWidth
    integer(4) :: j_openGLHeight
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalImage2 => j_originalImage
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_originalImage
            return
        end if
        j_image => null()
        if (this%f_features%jm_isFeature_1(this%f_openGLFeatureFactory%f_OPENGL)) then
            j_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
            if ((j_originalImage%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_originalImage)
                j_openGLESImageProperties => j_openGLESImage%f_openGLESImageProperties
                j_openGLWidth = j_openGLESImage%f_openGLBitmap%jm_getWidth_0()
                j_openGLHeight = j_openGLESImage%f_openGLBitmap%jm_getHeight_0()
                j_openGLESImageProperties%f_scaleX2 = (((real(j_width, 4)) / real(j_openGLWidth, 4)))
                j_openGLESImageProperties%f_scaleX = j_openGLESImageProperties%f_scaleX2
                j_openGLESImageProperties%f_scaleY2 = (((real(j_height, 4)) / real(j_openGLHeight, 4)))
                j_openGLESImageProperties%f_scaleY = j_openGLESImageProperties%f_scaleY2
                j_openGLESImageProperties%f_scaleX = (j_openGLESImageProperties%f_scaleX * 0.75)
                j_openGLESImageProperties%f_scaleY = (j_openGLESImageProperties%f_scaleY * 0.75)
                if ((mod(j_originalImage%jm_getHeight_0(), 2) /= 0)) then
                    j_openGLESImageProperties%f_scaleX2 = (j_openGLESImageProperties%f_scaleX2 + (1.0 / real(j_openGLWidth, 4)))
                    j_openGLESImageProperties%f_scaleY2 = (j_openGLESImageProperties%f_scaleY2 + (1.0 / real(j_openGLHeight, 4)))
                end if
                j_image => SwtOpenGLESImageBridge_jm_asImage_1(j_openGLESImage)
            else
                j_image => j_originalImage
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(SwtOpenGLESImageBridge_jm_addImage_2(this%f_openGLUtil, j_image))
                j_openGLESImageProperties => j_openGLESImage%f_openGLESImageProperties
                j_openGLESImageProperties%f_scaleX2 = (((real(j_width, 4)) / real(j_openGLESImage%jm_getWidth_0(), 4)))
                j_openGLESImageProperties%f_scaleX = j_openGLESImageProperties%f_scaleX2
                j_openGLESImageProperties%f_scaleY2 = (((real(j_height, 4)) / real(j_openGLESImage%jm_getHeight_0(), 4)))
                j_openGLESImageProperties%f_scaleY = j_openGLESImageProperties%f_scaleY2
                jtemp1 = j_image%jm_getName_0()
                if (JR_startsWith(jtemp1, this%f_INFORMATION)) then
                    j_openGLESImage%f_openGLESImageTranslate => OpenGLESDeviceImageTranslate_jnew_0()
                    j_openGLESDeviceImageTranslate => OpenGLESDeviceImageTranslate_jcast(j_openGLESImage%f_openGLESImageTranslate)
                    j_openGLESDeviceImageTranslate%f_translateX = ((real(j_displayInfoSingleton%jm_getLastWidth_0(), 4) / 1.4) / j_openGLESImageProperties%f_scaleX)
                    j_openGLESDeviceImageTranslate%f_translateY = (real((j_displayInfoSingleton%jm_getLastHeight_0() / 4), 4) / j_openGLESImageProperties%f_scaleY)
                    j_openGLESImageProperties%f_scaleX = (j_openGLESImageProperties%f_scaleX * 0.25)
                    j_openGLESImageProperties%f_scaleY = (j_openGLESImageProperties%f_scaleY * 0.25)
                else
                    j_openGLESImageProperties%f_scaleX = (j_openGLESImageProperties%f_scaleX * 0.75)
                    j_openGLESImageProperties%f_scaleY = (j_openGLESImageProperties%f_scaleY * 0.75)
                    jtemp2 = j_image%jm_getName_0()
                    if (JR_startsWith(jtemp2, this%f_LEADERBOARD)) then
                        j_openGLESImage%f_openGLESImageTranslate => OpenGLESDeviceImageTranslate_jnew_0()
                        j_openGLESDeviceImageTranslate => OpenGLESDeviceImageTranslate_jcast(j_openGLESImage%f_openGLESImageTranslate)
                        j_openGLESDeviceImageTranslate%f_translateX = (real(((-j_displayInfoSingleton%jm_getLastWidth_0()) / 40), 4) / j_openGLESImageProperties%f_scaleX)
                    end if
                    jtemp3 = j_image%jm_getName_0()
                    if (JR_startsWith(jtemp3, this%f_LEADERBOARD)) then
                        continue
                    else
                        j_openGLESImageProperties%f_scaleX = 1.0
                        j_openGLESImageProperties%f_scaleY = 1.0
                    end if
                end if
                j_image => SwtOpenGLESImageBridge_jm_asImage_1(j_openGLESImage)
            end if
        else
            if ((j_originalImage2%jm_isMutable_0() .and. j_mutable)) then
                j_originalMutableImage => SwtMutableImage_jcast(j_originalImage2)
                if (associated(j_originalMutableImage%jm_getImage_0())) then
                    j_imageData2 => j_originalMutableImage%f_image%jm_getImageData_0()
                    j_imageData => j_imageData2%jm_scaledTo_2(j_width, j_height)
                    j_image => SwtMutableImage_jnew_1(SwtDeviceComponent_jm_createImage_1(j_imageData))
                else
                    j_image => SwtMutableImage_jnew_2(j_originalMutableImage%jm_getName_0(), PostLoadSwtMutableImageProcessor_jnew_1(j_originalMutableImage))
                end if
            else
                j_originalImmutableImage => SwtImmutableImage_jcast(j_originalImage2)
                if (associated(j_originalImmutableImage%jm_getImage_0())) then
                    j_imageData2 => j_originalImmutableImage%f_image%jm_getImageData_0()
                    j_imageData => j_imageData2%jm_scaledTo_2(j_width, j_height)
                    j_image => SwtImmutableImage_jnew_2(j_originalImage%jm_getName_0(), SwtDeviceComponent_jm_createImage_1(j_imageData))
                else
                    j_image => SwtImmutableImage_jnew_2(j_originalImmutableImage%jm_getName_0(), PostLoadSwtImmutableImageProcessor_jnew_1(j_originalImmutableImage))
                end if
            end if
            j_image => SwtOpenGLESImageBridge_jm_addImage_2(this%f_openGLUtil, j_image)
        end if
        jresult => j_image
        return
  end function

  recursive function ImageCopyUtil_jm_createImageScale_3(this, j_originalImage, j_canvasScale, j_resize) result(jresult)
    class(ImageCopyUtil), target :: this
    class(Image), target, optional :: j_originalImage
    real(4), value :: j_canvasScale
    logical, value :: j_resize
    class(Image), pointer :: jresult
    integer(4) :: j_newWidth
    integer(4) :: j_newHeight
    class(Image), pointer :: j_image
    class(SwtImmutableImage), pointer :: j_originalImmutableImage
    class(ImageData), pointer :: j_originalImageData
    integer(4) :: j_halfWidthDelta
    integer(4) :: j_halfHeightDelta
    integer(4), allocatable :: j_originalPixelArray(:)
    integer(4), allocatable :: j_newPixelArray(:)
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4) :: j_i
    integer(4) :: j_index2
    integer(4) :: j_index
    class(SwtMutableImage), pointer :: j_mutableImage2
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_features%jm_isFeature_1(this%f_gameFeatureFactory%f_POST_IMAGE_LOADING_MODIFICATION))) then
            call this%f_logUtil%jm_putF_3(this%f_NO_COPY, this, this%f_commonStrings%f_CONSTRUCTOR)
            jresult => j_originalImage
            return
        end if
        j_newWidth = JR_d2i(real(((real(j_originalImage%jm_getWidth_0(), 4) * j_canvasScale)), 8))
        j_newHeight = JR_d2i(real(((real(j_originalImage%jm_getHeight_0(), 4) * j_canvasScale)), 8))
        if (j_resize) then
            if ((j_newWidth < j_newHeight)) then
                j_newWidth = j_newHeight
            end if
            if ((j_newHeight < j_newWidth)) then
                j_newHeight = j_newWidth
            end if
        end if
        j_image => this%jm_createImageWH_4(j_originalImage, j_newWidth, j_newHeight, .true.)
        if (j_image%jm_isMutable_0()) then
            associate (jstatic_N90966 => Image_jcast(j_originalImage%jm_getImage_0()))
            j_originalImageData => jstatic_N90966%jm_getImageData_0()
            end associate
            j_mutableImage2 => SwtMutableImage_jcast(j_image)
            j_halfWidthDelta = (((j_newWidth - j_originalImage%jm_getWidth_0())) / 2)
            j_halfHeightDelta = (((j_newHeight - j_originalImage%jm_getHeight_0())) / 2)
            j_originalPixelArray = JR_newIntArray((j_originalImage%jm_getWidth_0() * j_originalImage%jm_getHeight_0()))
            j_newPixelArray = JR_newIntArray((j_image%jm_getWidth_0() * j_image%jm_getHeight_0()))
            j_width = j_originalImage%jm_getWidth_0()
            j_height = j_originalImage%jm_getHeight_0()
            j_i = 0
            do while ((j_i < j_height))
                call j_originalImageData%jm_getPixels_5(0, j_i, j_width, j_originalPixelArray, ((j_i * j_width)))
                j_i = j_i + 1
            end do
            j_index = j_halfWidthDelta
            do while ((j_index < j_width))
                j_index2 = j_halfHeightDelta
                do while ((j_index2 < j_height))
                    j_newPixelArray(((j_index + ((j_index2 * j_width)))) + 1) = j_originalPixelArray(((((j_index - j_halfWidthDelta)) + ((((j_index2 - j_halfHeightDelta)) * j_width)))) + 1)
                    j_index2 = j_index2 + 1
                end do
                j_index = j_index + 1
            end do
            associate (jstatic_N91977 => Image_jcast(j_mutableImage2%jm_getImage_0()))
            jtemp5 => jstatic_N91977%jm_getImageData_0()
            call jtemp5%jm_setPixels_5(0, 0, j_image%jm_getWidth_0(), j_newPixelArray, 0)
            end associate
            jresult => j_image
            return
        else
            j_originalImmutableImage => SwtImmutableImage_jcast(j_image)
            associate (jstatic_N89866 => Image_jcast(j_originalImage%jm_getImage_0()))
            j_originalImageData => jstatic_N89866%jm_getImageData_0()
            end associate
            j_halfWidthDelta = (((j_newWidth - j_originalImage%jm_getWidth_0())) / 2)
            j_halfHeightDelta = (((j_newHeight - j_originalImage%jm_getHeight_0())) / 2)
            j_originalPixelArray = JR_newIntArray((j_originalImage%jm_getWidth_0() * j_originalImage%jm_getHeight_0()))
            j_newPixelArray = JR_newIntArray((j_image%jm_getWidth_0() * j_image%jm_getHeight_0()))
            j_width = j_originalImage%jm_getWidth_0()
            j_height = j_originalImage%jm_getHeight_0()
            j_i = 0
            do while ((j_i < j_height))
                call j_originalImageData%jm_getPixels_5(0, j_i, j_width, j_originalPixelArray, ((j_i * j_width)))
                j_i = j_i + 1
            end do
            j_index = j_halfWidthDelta
            do while ((j_index < j_width))
                j_index2 = j_halfHeightDelta
                do while ((j_index2 < j_height))
                    j_newPixelArray(((j_index + ((j_index2 * j_width)))) + 1) = j_originalPixelArray(((((j_index - j_halfWidthDelta)) + ((((j_index2 - j_halfHeightDelta)) * j_width)))) + 1)
                    j_index2 = j_index2 + 1
                end do
                j_index = j_index + 1
            end do
            associate (jstatic_N90823 => Image_jcast(j_originalImmutableImage%jm_getImage_0()))
            jtemp4 => jstatic_N90823%jm_getImageData_0()
            call jtemp4%jm_setPixels_5(0, 0, j_image%jm_getWidth_0(), j_newPixelArray, 0)
            end associate
            jresult => j_image
            return
        end if
  end function
end module ImageCopyUtil_m

