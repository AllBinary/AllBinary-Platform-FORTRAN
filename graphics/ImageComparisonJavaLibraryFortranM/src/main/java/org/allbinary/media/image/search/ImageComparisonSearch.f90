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
! package org.allbinary.media.image.search
module ImageComparisonSearch_m
  use JR_m
  use BufferedImage_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use ImageUtil_m
  use PixelDelta_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ImageComparisonSearch
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    logical :: f_isSameHeight = .false.
    logical :: f_isSameWidth = .false.
    integer(4) :: f_pixelsThatMatch = 0
    integer(4) :: f_pixelsIgnored = 0
    integer(4) :: f_imageHeight = 0
    integer(4) :: f_imageWidth = 0
    integer(4) :: f_tolerance = 0
    class(BasicArrayList), pointer :: f_nonMatchingPixelVector => null()
    type(JRef), allocatable :: f_bufferedImages(:)
    real(4) :: f_matchingPercent = 0.0
  contains
    procedure :: jm_getMatchingPercent_0 => ImageComparisonSearch_jm_getMatchingPercent_0
    procedure :: jm_add_1 => ImageComparisonSearch_jm_add_1
    procedure :: jm_getNonMatchingPixelVector_0 => ImageComparisonSearch_jm_getNonMatchingPixelVector_0
    procedure :: jm_toString_0 => ImageComparisonSearch_jm_toString_0
    procedure :: jm_getBufferedImages_0 => ImageComparisonSearch_jm_getBufferedImages_0
    procedure :: jm_setBufferedImages_1 => ImageComparisonSearch_jm_setBufferedImages_1
    procedure :: jm_getTolerance_0 => ImageComparisonSearch_jm_getTolerance_0
    procedure :: jm_setTolerance_1 => ImageComparisonSearch_jm_setTolerance_1
  end type


contains

  function ImageComparisonSearch_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonSearch), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonSearch)
      jresult => object
    end select
  end function

  recursive function ImageComparisonSearch_jnew_3(j_bufferedImage, j_bufferedImage2, j_tolerance) result(this)
    class(BufferedImage), target, optional :: j_bufferedImage
    class(BufferedImage), target, optional :: j_bufferedImage2
    integer(4), value :: j_tolerance
    class(ImageComparisonSearch), pointer :: this
    class(ImageUtil), pointer :: j_imageUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageComparisonSearch'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    this%f_matchingPercent = real((-1), 4)
        this%f_nonMatchingPixelVector => BasicArrayListD_jnew_0()
        call this%jm_setBufferedImages_1(JR_newRefArray(2))
        associate (jstaticref1 => this%jm_getBufferedImages_0())
        jstaticref1((0) + 1) = j_bufferedImage
        end associate
        associate (jstaticref2 => this%jm_getBufferedImages_0())
        jstaticref2((1) + 1) = j_bufferedImage2
        end associate
        this%f_imageHeight = j_bufferedImage%jm_getHeight_0()
        this%f_imageWidth = j_bufferedImage%jm_getWidth_0()
        if ((j_bufferedImage%jm_getHeight_0() /= j_bufferedImage2%jm_getHeight_0())) then
            this%f_isSameHeight = .false.
            if ((this%f_imageHeight > j_bufferedImage2%jm_getHeight_0())) then
                this%f_imageHeight = j_bufferedImage2%jm_getHeight_0()
            end if
        else
            this%f_isSameHeight = .true.
        end if
        if ((j_bufferedImage%jm_getWidth_0() /= j_bufferedImage2%jm_getWidth_0())) then
            this%f_isSameWidth = .false.
            if ((this%f_imageWidth > j_bufferedImage2%jm_getWidth_0())) then
                this%f_imageWidth = j_bufferedImage2%jm_getWidth_0()
            end if
        else
            this%f_isSameWidth = .true.
        end if
        if (((.not. this%f_isSameWidth) .or. (.not. this%f_isSameHeight))) then
            j_imageUtil => ImageUtil_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3('Images were not the same size? Most likely a resolution change.', this, this%f_commonStrings%f_CONSTRUCTOR)
            call this%f_logUtil%jm_putF_3(('1: ' // j_imageUtil%jm_toString_1(j_bufferedImage)), this, this%f_commonStrings%f_CONSTRUCTOR)
            call this%f_logUtil%jm_putF_3(('2: ' // j_imageUtil%jm_toString_1(j_bufferedImage2)), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
  end function

  recursive function ImageComparisonSearch_jm_getMatchingPercent_0(this) result(jresult)
    class(ImageComparisonSearch), target :: this
    real(4) :: jresult
        if ((this%f_matchingPercent == real((-1), 4))) then
            this%f_matchingPercent = (real(this%f_pixelsThatMatch, 4) / real(((this%f_imageWidth * this%f_imageHeight)), 4))
        end if
        jresult = this%f_matchingPercent
        return
  end function

  recursive subroutine ImageComparisonSearch_jm_add_1(this, j_pixel)
    class(ImageComparisonSearch), target :: this
    class(PixelDelta), target, optional :: j_pixel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_nonMatchingPixelVector%jm_add_1(j_pixel)
  end subroutine

  recursive function ImageComparisonSearch_jm_getNonMatchingPixelVector_0(this) result(jresult)
    class(ImageComparisonSearch), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_nonMatchingPixelVector
        return
  end function

  recursive function ImageComparisonSearch_jm_toString_0(this) result(jresult)
    class(ImageComparisonSearch), target :: this
    character(len=:), allocatable :: jresult
    class(BasicArrayList), pointer :: jtemp1
        jtemp1 => this%jm_getNonMatchingPixelVector_0()
        jresult = (((((((('ImageComparisonInfo: ' // ' Number Of Matching Pixels: ') // JR_intString(this%f_pixelsThatMatch)) // JR_unescape('\nNumber Of Non-Matching Pixels: ')) // JR_intString(jtemp1%jm_size_0())) // JR_unescape('\nNumber Of Pixels Ignored: ')) // JR_intString(this%f_pixelsIgnored)) // JR_unescape('\nMatching Percentage: ')) // JR_floatString(this%jm_getMatchingPercent_0()))
        return
  end function

  recursive function ImageComparisonSearch_jm_getBufferedImages_0(this) result(jresult)
    class(ImageComparisonSearch), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_bufferedImages
        return
  end function

  recursive subroutine ImageComparisonSearch_jm_setBufferedImages_1(this, j_bufferedImages)
    class(ImageComparisonSearch), target :: this
    type(JRef) :: j_bufferedImages(:)
        this%f_bufferedImages = j_bufferedImages
  end subroutine

  recursive function ImageComparisonSearch_jm_getTolerance_0(this) result(jresult)
    class(ImageComparisonSearch), target :: this
    integer(4) :: jresult
        jresult = this%f_tolerance
        return
  end function

  recursive subroutine ImageComparisonSearch_jm_setTolerance_1(this, j_tolerance)
    class(ImageComparisonSearch), target :: this
    integer(4), value :: j_tolerance
        this%f_tolerance = j_tolerance
  end subroutine
end module ImageComparisonSearch_m

