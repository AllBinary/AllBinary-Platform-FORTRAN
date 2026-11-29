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
module ImageComparisonResult_m
  use JR_m
  use BufferedImage_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LogUtil_m
  use StringMaker_m
  use ImageUtil_m
  use PixelDelta_m
  use CommonStrings_m
  use Long_m
  implicit none

  type, extends(JObject) :: ImageComparisonResult
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    type(JRef), allocatable :: f_bufferedImages(:)
    character(len=:), allocatable :: f_name
    logical :: f_isSameHeight = .false.
    logical :: f_isSameWidth = .false.
    integer(4) :: f_imageHeight = 0
    integer(4) :: f_imageWidth = 0
    class(BasicArrayList), pointer :: f_nonMatchingPixelVector => null()
    integer(8) :: f_frameOne = 0_8
    integer(8) :: f_frameTwo = 0_8
    integer(4) :: f_pixelsThatMatch = 0
    integer(4) :: f_pixelsIgnored = 0
    integer(4) :: f_tolerance = 0
    real(4) :: f_matchingPercent = 0.0
  contains
    procedure :: jm_getMatchingPercent_0 => ImageComparisonResult_jm_getMatchingPercent_0
    procedure :: jm_add_1 => ImageComparisonResult_jm_add_1
    procedure :: jm_getNonMatchingPixelVector_0 => ImageComparisonResult_jm_getNonMatchingPixelVector_0
    procedure :: jm_toString_0 => ImageComparisonResult_jm_toString_0
    procedure :: jm_getBufferedImages_0 => ImageComparisonResult_jm_getBufferedImages_0
    procedure :: jm_getTolerance_0 => ImageComparisonResult_jm_getTolerance_0
    procedure :: jm_setTolerance_1 => ImageComparisonResult_jm_setTolerance_1
    procedure :: jm_getFrameOne_0 => ImageComparisonResult_jm_getFrameOne_0
    procedure :: jm_getFrameTwo_0 => ImageComparisonResult_jm_getFrameTwo_0
  end type


contains

  function ImageComparisonResult_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparisonResult), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparisonResult)
      jresult => object
    end select
  end function

  recursive function ImageComparisonResult_jnew_6(j_name, j_bufferedImage, j_bufferedImage2, j_frameOne, j_frameTwo, j_tolerance) result(this)
    character(len=*), intent(in) :: j_name
    class(BufferedImage), target, optional :: j_bufferedImage
    class(BufferedImage), target, optional :: j_bufferedImage2
    integer(8), value :: j_frameOne
    integer(8), value :: j_frameTwo
    integer(4), value :: j_tolerance
    class(ImageComparisonResult), pointer :: this
    integer(4) :: j_imageHeight
    integer(4) :: j_imageWidth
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
    this%jclass = 'ImageComparisonResult'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_bufferedImages = JR_newRefArray(2)
    
    
    
    
    
    
    
    
    
    
    
    this%f_matchingPercent = real((-1), 4)
        this%f_name = j_name
        this%f_nonMatchingPixelVector => BasicArrayListD_jnew_0()
        this%f_bufferedImages((0) + 1)%v => j_bufferedImage
        this%f_bufferedImages((1) + 1)%v => j_bufferedImage2
        this%f_frameOne = j_frameOne
        this%f_frameTwo = j_frameTwo
        call this%jm_setTolerance_1(0)
        j_imageHeight = j_bufferedImage%jm_getHeight_0()
        j_imageWidth = j_bufferedImage%jm_getWidth_0()
        if ((j_bufferedImage%jm_getHeight_0() /= j_bufferedImage2%jm_getHeight_0())) then
            this%f_isSameHeight = .false.
            if ((j_imageHeight > j_bufferedImage2%jm_getHeight_0())) then
                j_imageHeight = j_bufferedImage2%jm_getHeight_0()
            end if
        else
            this%f_isSameHeight = .true.
        end if
        if ((j_bufferedImage%jm_getWidth_0() /= j_bufferedImage2%jm_getWidth_0())) then
            this%f_isSameWidth = .false.
            if ((j_imageWidth > j_bufferedImage2%jm_getWidth_0())) then
                j_imageWidth = j_bufferedImage2%jm_getWidth_0()
            end if
        else
            this%f_isSameWidth = .true.
        end if
        this%f_imageWidth = j_imageWidth
        this%f_imageHeight = j_imageHeight
        if (((.not. this%f_isSameWidth) .or. (.not. this%f_isSameHeight))) then
            j_imageUtil => ImageUtil_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3('Images were not the same size? Most likely a resolution change.', this, this%f_commonStrings%f_CONSTRUCTOR)
            call this%f_logUtil%jm_putF_3(('1: ' // j_imageUtil%jm_toString_1(j_bufferedImage)), this, this%f_commonStrings%f_CONSTRUCTOR)
            call this%f_logUtil%jm_putF_3(('2: ' // j_imageUtil%jm_toString_1(j_bufferedImage2)), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
  end function

  recursive function ImageComparisonResult_jm_getMatchingPercent_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    real(4) :: jresult
        if ((this%f_matchingPercent == real((-1), 4))) then
            this%f_matchingPercent = (real(this%f_pixelsThatMatch, 4) / real(((this%f_imageWidth * this%f_imageHeight)), 4))
        end if
        jresult = this%f_matchingPercent
        return
  end function

  recursive subroutine ImageComparisonResult_jm_add_1(this, j_pixel)
    class(ImageComparisonResult), target :: this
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

  recursive function ImageComparisonResult_jm_getNonMatchingPixelVector_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_nonMatchingPixelVector
        return
  end function

  recursive function ImageComparisonResult_jm_toString_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(BasicArrayList), pointer :: jtemp12
        jtemp11 => StringMaker_jnew_0()
        jtemp10 => jtemp11%jm_append_1('ImageComparisonInfo: ')
        jtemp9 => jtemp10%jm_append_1(this%f_name)
        jtemp8 => jtemp9%jm_append_1(' Number Of Matching Pixels: ')
        jtemp12 => this%jm_getNonMatchingPixelVector_0()
        jtemp7 => jtemp8%jm_appendint_1(this%f_pixelsThatMatch)
        jtemp6 => jtemp7%jm_append_1(JR_unescape('\nNumber Of Non-Matching Pixels: '))
        jtemp5 => jtemp6%jm_appendint_1(jtemp12%jm_size_0())
        jtemp4 => jtemp5%jm_append_1(JR_unescape('\nNumber Of Pixels Ignored: '))
        jtemp3 => jtemp4%jm_appendint_1(this%f_pixelsIgnored)
        jtemp2 => jtemp3%jm_append_1(JR_unescape('\nMatching Percentage: '))
        jtemp1 => jtemp2%jm_appendfloat_1(this%jm_getMatchingPercent_0())
        jresult = jtemp1%jm_toString_0()
        return
  end function

  recursive function ImageComparisonResult_jm_getBufferedImages_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_bufferedImages
        return
  end function

  recursive function ImageComparisonResult_jm_getTolerance_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    integer(4) :: jresult
        jresult = this%f_tolerance
        return
  end function

  recursive subroutine ImageComparisonResult_jm_setTolerance_1(this, j_tolerance)
    class(ImageComparisonResult), target :: this
    integer(4), value :: j_tolerance
        this%f_tolerance = j_tolerance
  end subroutine

  recursive function ImageComparisonResult_jm_getFrameOne_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    integer(8) :: jresult
        jresult = this%f_frameOne
        return
  end function

  recursive function ImageComparisonResult_jm_getFrameTwo_0(this) result(jresult)
    class(ImageComparisonResult), target :: this
    integer(8) :: jresult
        jresult = this%f_frameTwo
        return
  end function
end module ImageComparisonResult_m

