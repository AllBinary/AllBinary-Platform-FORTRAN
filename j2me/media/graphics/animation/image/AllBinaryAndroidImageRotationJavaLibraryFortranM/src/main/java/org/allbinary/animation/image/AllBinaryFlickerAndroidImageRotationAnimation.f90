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
module AllBinaryFlickerAndroidImageRotationAnimation_m
  use JR_m
  use Matrix_m
  use Image_m
  use AnimationBehavior_m
  use BasicColor_m
  use AngleInfo_m
  use AndroidImageUtil_m
  use ImageModifierUtil_m
  use ImageBaseRotationAnimation_m
  use AngleIncrementInfo_m
  implicit none

  type, extends(ImageBaseRotationAnimation) :: AllBinaryFlickerAndroidImageRotationAnimation
    class(ImageModifierUtil), pointer :: f_imageModifierUtil => null()
    class(AndroidImageUtil), pointer :: f_androidImageUtil => null()
    class(Matrix), pointer :: f_matrix => null()
    integer(4) :: f_halfWidth = 0
    integer(4) :: f_halfHeight = 0
    integer(4) :: f_increment = 0
    class(Image), pointer :: f_originalImage => null()
  contains
    procedure :: jm_setBasicColorP_1 => AllBinaryFlickerAndroidImageRotationAnimation_jm_setBa_709b954c
    procedure :: jm_changeBasicColor_1 => AllBinaryFlickerAndroidImageRotationAnimation_jm_chang_911ea458
    procedure :: jm_setAlpha_1 => AllBinaryFlickerAndroidImageRotationAnimation_jm_setAlpha_1
    procedure :: jm_nextRotation_0 => AllBinaryFlickerAndroidImageRotationAnimation_jm_nextRotation_0
    procedure :: jm_previousRotation_0 => AllBinaryFlickerAndroidImageRotationAnimation_jm_previ_3b0ec447
    procedure :: jm_updateImage_0 => AllBinaryFlickerAndroidImageRotationAnimation_jm_updateImage_0
    procedure :: jm_setFrame_1 => AllBinaryFlickerAndroidImageRotationAnimation_jm_setFrame_1
  end type


contains

  function AllBinaryFlickerAndroidImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryFlickerAndroidImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryFlickerAndroidImageRotationAnimation)
      jresult => object
    end select
  end function

  recursive function AllBinaryFlickerAndroidImageRotationAnimation_jnew_5(j_originalImage, j_image, j_angleInfo, j_totalAngle, j_animationBehavior) result(this)
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_totalAngle
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AllBinaryFlickerAndroidImageRotationAnimation), pointer :: this
    class(AngleIncrementInfo), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AllBinaryFlickerAndroidImageRotationAnimation'
    this%f_imageModifierUtil => ImageModifierUtil_jm_getInstanceOrCreate_0()
    this%f_androidImageUtil => AndroidImageUtil_jm_getInstance_0()
    this%f_matrix => Matrix_jnew_0()
    
    
    
    
        continue ! super()
        this%f_originalImage => j_originalImage
        this%f_halfWidth = (shifta(j_image%jm_getWidth_0(), iand(1, 31)))
        this%f_halfHeight = (shifta(j_image%jm_getHeight_0(), iand(1, 31)))
        jtemp1 => this%f_angleInfo%jm_getAngleIncrementInfo_0()
        this%f_increment = jtemp1%jm_getAngleIncrement_0()
  end function

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_setBa_709b954c(this, j_basicColor)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    logical :: j_changed
    class(BasicColor), pointer :: jtemp2
    logical :: jsc_N73367
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        jsc_N73367 = (.not. associated(this%jm_getBasicColorP_0()))
        if (.not. jsc_N73367) then
            jtemp2 => this%jm_getBasicColorP_0()
            jsc_N73367 = (jtemp2%jm_intValue_0() /= j_basicColor%jm_intValue_0())
        end if
        if (jsc_N73367) then
            call this%f_imageModifierUtil%jm_setColor_4(this%f_originalImage, this%jm_getImage_0(), 0, j_basicColor)
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setBasicColorP_1(j_basicColor)
        if (j_changed) then
            call this%f_matrix%jm_setRotate_3(0.0, real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_chang_911ea458(this, j_basicColor)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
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

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_setAlpha_1(this, j_alpha)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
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
        call this%f_imageModifierUtil%jm_setAlpha_4(this%f_originalImage, this%jm_getImage_0(), 0, this%f_alphaP)
        if (j_changed) then
            call this%f_matrix%jm_setRotate_3(0.0, real(this%f_halfWidth, 4), real(this%f_halfHeight, 4))
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_nextRotation_0(this)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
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

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_previ_3b0ec447(this)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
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

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_updateImage_0(this)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_androidImageUtil%jm_rotate_4(this%jm_getImage_0(), this%f_originalImage, this%f_matrix, this%f_imageModifierUtil%f_paint)
  end subroutine

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimation_jm_setFrame_1(this, j_index)
    class(AllBinaryFlickerAndroidImageRotationAnimation), target :: this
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
end module AllBinaryFlickerAndroidImageRotationAnimation_m

