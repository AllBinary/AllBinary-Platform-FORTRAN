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
! package org.allbinary.animation.image
module AllBinaryJ2SEImageRotationAnimation_m
  use JR_m
  use Graphics_m
  use Image_m
  use NullImage_m
  use DisposalUtil_m
  use AnimationBehavior_m
  use BasicColor_m
  use AngleInfo_m
  use ImageCopyUtil_m
  use ImageModifierUtil_m
  use ImageRotationUtil_m
  use ImageBaseRotationAnimation_m
  use ModifierBaseProcessor_m
  use ScaleProcessor_m
  use ScaleBaseProcessor_m
  use SetColorProcessor_m
  use ChangeColorProcessor_m
  use AlphaProcessor_m
  implicit none

  type, extends(ImageBaseRotationAnimation) :: AllBinaryJ2SEImageRotationAnimation
    class(ImageRotationUtil), pointer :: f_imageRotationUtil => null()
    class(ImageModifierUtil), pointer :: f_imageModifierUtil => null()
    class(Image), pointer :: f_realOriginalImage => null()
    type(JRef), allocatable :: f_originalImageArray(:)
    type(JRef), allocatable :: f_twoImages(:)
    class(Image), pointer :: f_imageToShow => null()
    integer(4) :: f_bufferedImageIndex = 0
    real(4) :: f_lastScaleX = 0.0
    real(4) :: f_lastScaleY = 0.0
    real(4) :: f_scaleX = 0.0
    real(4) :: f_scaleY = 0.0
    real(4) :: f_maxScaleX = 0.0
    real(4) :: f_maxScaleY = 0.0
    class(ModifierBaseProcessor), pointer :: f_alphaProcessor => null()
    class(ModifierBaseProcessor), pointer :: f_setColorProcessor => null()
    class(ModifierBaseProcessor), pointer :: f_changeColorProcessor => null()
    class(ScaleBaseProcessor), pointer :: f_scaleProcessor => null()
  contains
    procedure :: jm_setBasicColorP_1 => AllBinaryJ2SEImageRotationAnimation_jm_setBasicColorP_1
    procedure :: jm_changeBasicColor_1 => AllBinaryJ2SEImageRotationAnimation_jm_changeBasicColor_1
    procedure :: jm_setAlpha_1 => AllBinaryJ2SEImageRotationAnimation_jm_setAlpha_1
    procedure :: jm_setScale_2 => AllBinaryJ2SEImageRotationAnimation_jm_setScale_2
    procedure :: jm_setMaxScale_2 => AllBinaryJ2SEImageRotationAnimation_jm_setMaxScale_2
    procedure :: jm_nextRotation_0 => AllBinaryJ2SEImageRotationAnimation_jm_nextRotation_0
    procedure :: jm_previousRotation_0 => AllBinaryJ2SEImageRotationAnimation_jm_previousRotation_0
    procedure :: jm_updateImage_0 => AllBinaryJ2SEImageRotationAnimation_jm_updateImage_0
    procedure :: jm_setFrame_1 => AllBinaryJ2SEImageRotationAnimation_jm_setFrame_1
    procedure :: jm_swap_0 => AllBinaryJ2SEImageRotationAnimation_jm_swap_0
    procedure :: jm_paintXY_3 => AllBinaryJ2SEImageRotationAnimation_jm_paintXY_3
    procedure :: jm_close_0 => AllBinaryJ2SEImageRotationAnimation_jm_close_0
    procedure :: jm_finalize_0 => AllBinaryJ2SEImageRotationAnimation_jm_finalize_0
  end type


contains

  function AllBinaryJ2SEImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryJ2SEImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryJ2SEImageRotationAnimation)
      jresult => object
    end select
  end function

  recursive function AllBinaryJ2SEImageRotationAnimation_jnew_5(j_originalImage, j_image, j_angleInfo, j_totalAngle, j_animationBehavior) result(this)
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_totalAngle
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AllBinaryJ2SEImageRotationAnimation), pointer :: this
    class(ImageCopyUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AllBinaryJ2SEImageRotationAnimation'
    this%f_imageRotationUtil => ImageRotationUtil_jm_getInstance_0()
    this%f_imageModifierUtil => ImageModifierUtil_jm_getInstanceOrCreate_0()
    
    this%f_originalImageArray = JR_newRefArray(1)
    this%f_twoImages = JR_newRefArray(2)
    
    
    this%f_lastScaleX = 1.0
    this%f_lastScaleY = 1.0
    this%f_scaleX = 1.0
    this%f_scaleY = 1.0
    
    
    this%f_alphaProcessor => ModifierBaseProcessor_jm_getInstance_0()
    this%f_setColorProcessor => ModifierBaseProcessor_jm_getInstance_0()
    this%f_changeColorProcessor => ModifierBaseProcessor_jm_getInstance_0()
    this%f_scaleProcessor => ScaleProcessor_jm_getInstance_0()
        continue ! super()
        this%f_realOriginalImage => j_originalImage
        this%f_originalImageArray((0) + 1)%v => j_originalImage
        this%f_imageToShow => j_image
        this%f_twoImages((0) + 1)%v => j_image
        jtemp1 => ImageCopyUtil_jm_getInstance_0()
        this%f_twoImages((1) + 1)%v => jtemp1%jm_createImageForRotation_1(j_image)
  end function

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_setBasicColorP_1(this, j_basicColor)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    logical :: j_changed
    class(BasicColor), pointer :: jtemp2
    logical :: jsc_N75349
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        jsc_N75349 = (.not. associated(this%jm_getBasicColorP_0()))
        if (.not. jsc_N75349) then
            jtemp2 => this%jm_getBasicColorP_0()
            jsc_N75349 = (jtemp2%jm_intValue_0() /= j_basicColor%jm_intValue_0())
        end if
        if (jsc_N75349) then
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setBasicColorP_1(j_basicColor)
        if (j_changed) then
            this%f_setColorProcessor => SetColorProcessor_jm_getInstance_0()
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_changeBasicColor_1(this, j_basicColor)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    logical :: j_changed
    class(BasicColor), pointer :: jtemp3
    logical :: jsc_N75631
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        jsc_N75631 = (.not. associated(this%jm_getChangeBasicColor_0()))
        if (.not. jsc_N75631) then
            jtemp3 => this%jm_getChangeBasicColor_0()
            jsc_N75631 = (jtemp3%jm_intValue_0() /= j_basicColor%jm_intValue_0())
        end if
        if (jsc_N75631) then
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_changeBasicColor_1(j_basicColor)
        if (j_changed) then
            this%f_changeColorProcessor => ChangeColorProcessor_jm_getInstance_0()
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_setAlpha_1(this, j_alpha)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    integer(4), value :: j_alpha
    logical :: j_changed
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        if ((this%f_alphaP /= j_alpha)) then
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setAlpha_1(j_alpha)
        if (j_changed) then
            this%f_alphaProcessor => AlphaProcessor_jm_getInstance_0()
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_setScale_2(this, j_scaleX, j_scaleY)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_scaleX = j_scaleX
        this%f_scaleY = j_scaleY
        if (((this%f_scaleX /= this%f_lastScaleX) .or. (this%f_scaleY /= this%f_lastScaleY))) then
            call this%f_scaleProcessor%jm_update_8(this%f_realOriginalImage, this%f_originalImageArray, this%f_twoImages, this%f_bufferedImageIndex, this%f_scaleX, this%f_scaleY, this%f_maxScaleX, this%f_maxScaleY)
            call this%jm_updateImage_0()
        end if
        this%f_lastScaleX = this%f_scaleX
        this%f_lastScaleY = this%f_scaleY
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_setMaxScale_2(this, j_maxScaleX, j_maxScaleY)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_maxScaleX = j_maxScaleX
        this%f_maxScaleY = j_maxScaleY
        call this%f_scaleProcessor%jm_update_8(this%f_realOriginalImage, this%f_originalImageArray, this%f_twoImages, this%f_bufferedImageIndex, this%f_scaleX, this%f_scaleY, this%f_maxScaleX, this%f_maxScaleY)
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_nextRotation_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_nextRotation_0()
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_previousRotation_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_previousRotation_0()
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_updateImage_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_imageRotationUtil%jm_rotateImage_3(Image_jcast(this%f_originalImageArray((0) + 1)%v), Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), (this%f_angleInfo%jm_getAngle_0() + 90))
        call this%f_alphaProcessor%jm_updateAlpha_5(this%f_imageModifierUtil, NullImage_jstatic_NULL_IMAGE(), Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), 0, this%f_alphaP)
        call this%f_setColorProcessor%jm_updateColor_5(this%f_imageModifierUtil, NullImage_jstatic_NULL_IMAGE(), Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), 0, this%f_basicColor)
        call this%f_changeColorProcessor%jm_updateColor_5(this%f_imageModifierUtil, NullImage_jstatic_NULL_IMAGE(), Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), 0, this%f_changeBasicColorP)
        call this%jm_swap_0()
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_setFrame_1(this, j_index)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_setFrame_1(j_index)
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_swap_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
        this%f_imageToShow => Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v)
        if ((this%f_bufferedImageIndex == 0)) then
            this%f_bufferedImageIndex = 1
        else
            this%f_bufferedImageIndex = 0
        end if
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawImage_4(this%f_imageToShow, j_x, j_y, this%f_anchor)
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_close_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(DisposalUtil), pointer :: j_disposalUtil
    integer(4) :: j_size2
    integer(4) :: j_index
    integer(4) :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_close_0()
        j_disposalUtil => DisposalUtil_jm_getInstance_0()
        j_size2 = size(this%f_twoImages, 1)
        j_index = 0
        do while ((j_index < j_size2))
            call j_disposalUtil%jm_disposeImage_1(Image_jcast(this%f_twoImages((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        j_size = size(this%f_originalImageArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            call j_disposalUtil%jm_disposeImage_1(Image_jcast(this%f_originalImageArray((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        call j_disposalUtil%jm_disposeImage_1(this%f_realOriginalImage)
        call j_disposalUtil%jm_disposeImage_1(this%f_imageToShow)
  end subroutine

  recursive subroutine AllBinaryJ2SEImageRotationAnimation_jm_finalize_0(this)
    class(AllBinaryJ2SEImageRotationAnimation), target :: this
    class(DisposalUtil), pointer :: j_disposalUtil
    integer(4) :: j_size2
    integer(4) :: j_index
    integer(4) :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_finalize_0()
        j_disposalUtil => DisposalUtil_jm_getInstance_0()
        j_size2 = size(this%f_twoImages, 1)
        j_index = 0
        do while ((j_index < j_size2))
            call j_disposalUtil%jm_disposeImage_1(Image_jcast(this%f_twoImages((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        j_size = size(this%f_originalImageArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            call j_disposalUtil%jm_disposeImage_1(Image_jcast(this%f_originalImageArray((j_index) + 1)%v))
            j_index = j_index + 1
        end do
        call j_disposalUtil%jm_disposeImage_1(this%f_realOriginalImage)
        call j_disposalUtil%jm_disposeImage_1(this%f_imageToShow)
  end subroutine
end module AllBinaryJ2SEImageRotationAnimation_m

