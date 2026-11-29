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
module AllBinaryAndroidImageRotationAnimationFactory_m
  use JR_m
  use Image_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use GameConfigurationCentral_m
  use Features_m
  use OpenGLFeatureFactory_m
  use PrimitiveIntUtil_m
  use ImageCopyUtil_m
  use AngleFactory_m
  use AngleInfo_m
  use BaseImageAnimationFactory_m
  use AllBinaryFlickerAndroidImageRotationAnimation_m
  use AllBinaryAdjustedAndroidImageRotationAnimation_m
  implicit none

  type, extends(BaseImageAnimationFactory) :: AllBinaryAndroidImageRotationAnimationFactory
    integer(4) :: f_angleIncrement = 0
    logical :: f_resizeCanvasForRotation = .false.
  contains
    procedure :: jm_init_2 => AllBinaryAndroidImageRotationAnimationFactory_jm_init_2
    procedure :: jm_getCanvasImage_0 => AllBinaryAndroidImageRotationAnimationFactory_jm_getCa_6f5fe2ad
    procedure :: jm_getInstance_1 => AllBinaryAndroidImageRotationAnimationFactory_jm_getInstance_1
  end type


contains

  function AllBinaryAndroidImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryAndroidImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation) result(this)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    logical, value :: j_resizeCanvasForRotation
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryAndroidImageRotationAnimationFactory'
    
    
        continue ! super()
        this%f_angleIncrement = j_angleIncrement
        this%f_resizeCanvasForRotation = j_resizeCanvasForRotation
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_creat_74b54234(j_image, j_width, j_height, j_animationBehaviorFactory) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
    class(AngleFactory), pointer :: jtemp1
    class(GameConfigurationCentral), pointer :: jtemp2
        jtemp1 => AngleFactory_jm_getInstance_0()
        jtemp2 => GameConfigurationCentral_jm_getInstance_0()
        jresult => AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, JR_i16(((jtemp1%f_TOTAL_ANGLE / jtemp2%jm_getGameControlFidelity_0()))), j_animationBehaviorFactory, .false.)
        return
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_creat_21f29918(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
        jresult => AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, .false.)
        return
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_creat_21f2e429(j_image, j_animationBehaviorFactory) result(jresult)
    class(Image), target, optional :: j_image
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: j_androidImageRotationAnimationFactory
    class(AngleFactory), pointer :: jtemp3
    class(GameConfigurationCentral), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => AngleFactory_jm_getInstance_0()
        jtemp4 => GameConfigurationCentral_jm_getInstance_0()
        j_androidImageRotationAnimationFactory => AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_image%jm_getWidth_0(), j_image%jm_getHeight_0(), JR_i16(((jtemp3%f_TOTAL_ANGLE / jtemp4%jm_getGameControlFidelity_0()))), j_animationBehaviorFactory, .false.)
        call j_androidImageRotationAnimationFactory%jm_init_2((-(shifta(j_image%jm_getWidth_0(), iand(2, 31)))), (-(shifta(j_image%jm_getHeight_0(), iand(2, 31)))))
        jresult => j_androidImageRotationAnimationFactory
        return
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_creat_8b333d64(j_image, j_dx, j_dy, j_animationBehaviorFactory) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: j_androidImageRotationAnimationFactory
    class(AngleFactory), pointer :: jtemp5
    class(GameConfigurationCentral), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => AngleFactory_jm_getInstance_0()
        jtemp6 => GameConfigurationCentral_jm_getInstance_0()
        j_androidImageRotationAnimationFactory => AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_image%jm_getWidth_0(), j_image%jm_getHeight_0(), JR_i16(((jtemp5%f_TOTAL_ANGLE / jtemp6%jm_getGameControlFidelity_0()))), j_animationBehaviorFactory, .false.)
        call j_androidImageRotationAnimationFactory%jm_init_2(j_dx, j_dy)
        jresult => j_androidImageRotationAnimationFactory
        return
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_creat_84fa781c(j_image, j_width, j_height, j_dx, j_dy, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    logical, value :: j_resizeCanvasForRotation
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: jresult
    class(AllBinaryAndroidImageRotationAnimationFactory), pointer :: j_androidImageRotationAnimationFactory
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_androidImageRotationAnimationFactory => AllBinaryAndroidImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation)
        call j_androidImageRotationAnimationFactory%jm_init_2(j_dx, j_dy)
        jresult => j_androidImageRotationAnimationFactory
        return
  end function

  recursive subroutine AllBinaryAndroidImageRotationAnimationFactory_jm_init_2(this, j_dx, j_dy)
    class(AllBinaryAndroidImageRotationAnimationFactory), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
        this%f_animationFactoryInitializationVisitor%f_dx = j_dx
        this%f_animationFactoryInitializationVisitor%f_dy = j_dy
        this%f_animationFactoryInitializationVisitor%f_originalDx = j_dx
        this%f_animationFactoryInitializationVisitor%f_originalDy = j_dy
  end subroutine

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_getCa_6f5fe2ad(this) result(jresult)
    class(AllBinaryAndroidImageRotationAnimationFactory), target :: this
    class(Image), pointer :: jresult
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: jtemp7
    class(ImageCopyUtil), pointer :: jtemp8
    logical :: jsc_N76187
        j_features => Features_jm_getInstance_0()
        jsc_N76187 = this%f_resizeCanvasForRotation
        if (jsc_N76187) then
            jtemp7 => OpenGLFeatureFactory_jm_getInstance_0()
            jsc_N76187 = (.not. j_features%jm_isDefault_1(jtemp7%f_OPENGL))
        end if
        if (jsc_N76187) then
            jtemp8 => ImageCopyUtil_jm_getInstance_0()
            jresult => jtemp8%jm_createImageScale_3(this%jm_getImage_0(), 1.44, .false.)
            return
        else
            jresult => this%jm_getImage_0()
            return
        end if
  end function

  recursive function AllBinaryAndroidImageRotationAnimationFactory_jm_getInstance_1(this, j_instanceId) result(jresult)
    class(AllBinaryAndroidImageRotationAnimationFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
    class(Image), pointer :: j_canvasImage
    class(Image), pointer :: j_scaledImage
    class(Image), pointer :: j_copyOfScaledImage
    class(ImageCopyUtil), pointer :: jtemp9
    class(AngleFactory), pointer :: jtemp10
    class(AngleFactory), pointer :: jtemp11
    logical :: jsc_N76633
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasImage => this%jm_getCanvasImage_0()
        j_scaledImage => this%f_animationFactoryImageScaleUtil%jm_createImage_5(j_canvasImage, this%f_animationFactoryInitializationVisitor%f_width, this%f_animationFactoryInitializationVisitor%f_height, this%f_scaleProperties%f_scaleWidth, this%f_scaleProperties%f_scaleHeight)
        jtemp9 => ImageCopyUtil_jm_getInstance_0()
        j_copyOfScaledImage => jtemp9%jm_createImage_1(j_scaledImage)
        jsc_N76633 = (this%f_animationFactoryInitializationVisitor%f_dx /= 0)
        if (.not. jsc_N76633) then
            jsc_N76633 = (this%f_animationFactoryInitializationVisitor%f_dy /= 0)
        end if
        if (jsc_N76633) then
            call this%f_animationFactoryImageScaleUtil%jm_processAdjust_1(this)
            jtemp11 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryAdjustedAndroidImageRotationAnimation_jnew_7(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%f_angleIncrement), jtemp11%f_TOTAL_ANGLE, this%f_animationFactoryInitializationVisitor%f_dx, this%f_animationFactoryInitializationVisitor%f_dy, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        else
            jtemp10 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryFlickerAndroidImageRotationAnimation_jnew_5(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%f_angleIncrement), jtemp10%f_TOTAL_ANGLE, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        end if
  end function
end module AllBinaryAndroidImageRotationAnimationFactory_m

