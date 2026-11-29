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
module AllBinaryNoFlickerAndroidImageRotationAnimation_m
  use JR_m
  use Matrix_m
  use Image_m
  use Graphics_m
  use AngleInfo_m
  use AnimationBehavior_m
  use BasicColor_m
  use AndroidImageUtil_m
  use ImageCopyUtil_m
  use ImageModifierUtil_m
  use ImageBaseRotationAnimation_m
  use AngleIncrementInfo_m
  implicit none

  type, extends(ImageBaseRotationAnimation) :: AllBinaryNoFlickerAndroidImageRotationAnimation
    class(ImageModifierUtil), pointer :: f_imageModifierUtil => null()
    class(AndroidImageUtil), pointer :: f_androidImageUtil => null()
    class(Matrix), pointer :: f_matrix => null()
    integer(4) :: f_halfWidth = 0
    integer(4) :: f_halfHeight = 0
    integer(4) :: f_increment = 0
    class(Image), pointer :: f_originalImage => null()
    type(JRef), allocatable :: f_twoImages(:)
    class(Image), pointer :: f_imageToShow => null()
    integer(4) :: f_bufferedImageIndex = 0
  contains
    procedure :: jm_setBasicColorP_1 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_set_886257ad
    procedure :: jm_changeBasicColor_1 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_cha_d23e5279
    procedure :: jm_setAlpha_1 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_setAlpha_1
    procedure :: jm_nextRotation_0 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_nex_1fd2f864
    procedure :: jm_previousRotation_0 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_pre_7c2e7268
    procedure :: jm_updateImage_0 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_upd_1c857fa1
    procedure :: jm_setFrame_1 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_setFrame_1
    procedure :: jm_swap_0 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_swap_0
    procedure :: jm_paintXY_3 => AllBinaryNoFlickerAndroidImageRotationAnimation_jm_paintXY_3
  end type


contains

  function AllBinaryNoFlickerAndroidImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryNoFlickerAndroidImageRotationAnimation)
      jresult => object
    end select
  end function

  recursive function AllBinaryNoFlickerAndroidImageRotationAnimation_jnew_5(j_originalImage, j_image, j_angleInfo, j_totalAngle, j_animationBehavior) result(this)
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_totalAngle
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), pointer :: this
    class(AngleIncrementInfo), pointer :: jtemp1
    class(ImageCopyUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AllBinaryNoFlickerAndroidImageRotationAnimation'
    this%f_imageModifierUtil => ImageModifierUtil_jm_getInstanceOrCreate_0()
    this%f_androidImageUtil => AndroidImageUtil_jm_getInstance_0()
    this%f_matrix => Matrix_jnew_0()
    
    
    
    
    this%f_twoImages = JR_newRefArray(2)
    
    
        continue ! super()
        this%f_originalImage => j_originalImage
        this%f_halfWidth = (shifta(j_image%jm_getWidth_0(), iand(1, 31)))
        this%f_halfHeight = (shifta(j_image%jm_getHeight_0(), iand(1, 31)))
        jtemp1 => this%f_angleInfo%jm_getAngleIncrementInfo_0()
        this%f_increment = jtemp1%jm_getAngleIncrement_0()
        this%f_imageToShow => j_image
        this%f_twoImages((0) + 1)%v => j_image
        jtemp2 => ImageCopyUtil_jm_getInstance_0()
        this%f_twoImages((1) + 1)%v => jtemp2%jm_createImage_1(j_image)
  end function

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_set_886257ad(this, j_basicColor)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    logical :: j_changed
    class(BasicColor), pointer :: jtemp3
    logical :: jsc_N74461
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        jsc_N74461 = (.not. associated(this%jm_getBasicColorP_0()))
        if (.not. jsc_N74461) then
            jtemp3 => this%jm_getBasicColorP_0()
            jsc_N74461 = (jtemp3%jm_intValue_0() /= j_basicColor%jm_intValue_0())
        end if
        if (jsc_N74461) then
            call this%f_imageModifierUtil%jm_setColor_4(this%f_originalImage, this%f_imageToShow, 0, j_basicColor)
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setBasicColorP_1(j_basicColor)
        if (j_changed) then
            call this%f_matrix%jm_setRotate_3(0.0, real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_cha_d23e5279(this, j_basicColor)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setBasicColorP_1(j_basicColor)
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_setAlpha_1(this, j_alpha)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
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
        call this%f_imageModifierUtil%jm_setAlpha_4(this%f_originalImage, this%f_imageToShow, 0, this%f_alphaP)
        if (j_changed) then
            call this%f_matrix%jm_setRotate_3(0.0, real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_nex_1fd2f864(this)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_nextRotation_0()
        call this%f_matrix%jm_setRotate_3(real(this%f_increment, 4), real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_pre_7c2e7268(this)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_previousRotation_0()
        call this%f_matrix%jm_setRotate_3(real((-this%f_increment), 4), real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_upd_1c857fa1(this)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_androidImageUtil%jm_rotate_4(Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), this%f_originalImage, this%f_matrix, this%f_imageModifierUtil%f_paint)
        call this%jm_swap_0()
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_setFrame_1(this, j_index)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
    integer(4), value :: j_index
    integer(4) :: j_currentFrame
    integer(4) :: j_newFrame
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_currentFrame = this%f_circularIndexUtil%jm_getIndex_0()
        call this%f_circularIndexUtil%jm_setIndex_1(j_index)
        j_newFrame = this%f_circularIndexUtil%jm_getIndex_0()
        call this%f_angleInfo%jm_adjustAngle_1(j_newFrame)
        call this%f_matrix%jm_setRotate_3((real(((j_newFrame - j_currentFrame)), 4) * real(this%f_increment, 4)), real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_swap_0(this)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
        this%f_imageToShow => Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v)
        if ((this%f_bufferedImageIndex == 0)) then
            this%f_bufferedImageIndex = 1
        else
            this%f_bufferedImageIndex = 0
        end if
  end subroutine

  recursive subroutine AllBinaryNoFlickerAndroidImageRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(AllBinaryNoFlickerAndroidImageRotationAnimation), target :: this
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
end module AllBinaryNoFlickerAndroidImageRotationAnimation_m

