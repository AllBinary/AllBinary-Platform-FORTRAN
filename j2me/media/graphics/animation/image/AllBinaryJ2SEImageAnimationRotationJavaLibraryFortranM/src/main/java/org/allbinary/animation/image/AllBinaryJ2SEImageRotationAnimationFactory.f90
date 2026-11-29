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
module AllBinaryJ2SEImageRotationAnimationFactory_m
  use JR_m
  use Image_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use Features_m
  use OpenGLFeatureFactory_m
  use OpenGLUtil_m
  use PrimitiveIntUtil_m
  use AngleFactory_m
  use AngleInfo_m
  use ImageCopyUtil_m
  use BaseImageAnimationFactory_m
  use AllBinaryJ2SEImageRotationAnimation_m
  use AllBinaryAdjustedJ2SEImageRotationAnimation_m
  implicit none

  type, extends(BaseImageAnimationFactory) :: AllBinaryJ2SEImageRotationAnimationFactory
    integer(4) :: f_angleIncrementP = 0
    logical :: f_resizeCanvasForRotation = .false.
  contains
    procedure :: jm_getCanvasImage_0 => AllBinaryJ2SEImageRotationAnimationFactory_jm_getCanvasImage_0
    procedure :: jm_getInstance_1 => AllBinaryJ2SEImageRotationAnimationFactory_jm_getInstance_1
    procedure :: jm_getAngleIncrement_0 => AllBinaryJ2SEImageRotationAnimationFactory_jm_getAngle_1be36dc3
  end type


contains

  function AllBinaryJ2SEImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryJ2SEImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryJ2SEImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryJ2SEImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation) result(this)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    logical, value :: j_resizeCanvasForRotation
    class(AllBinaryJ2SEImageRotationAnimationFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryJ2SEImageRotationAnimationFactory'
    
    
        continue ! super()
        this%f_angleIncrementP = j_angleIncrement
        this%f_resizeCanvasForRotation = j_resizeCanvasForRotation
  end function

  recursive function AllBinaryJ2SEImageRotationAnimationFactory_jm_createDXY_8(j_image, j_width, j_height, j_dx, j_dy, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    logical, value :: j_resizeCanvasForRotation
    class(AllBinaryJ2SEImageRotationAnimationFactory), pointer :: jresult
    class(AllBinaryJ2SEImageRotationAnimationFactory), pointer :: j_imageRotationAnimationFactory
        j_imageRotationAnimationFactory => AllBinaryJ2SEImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation)
        j_imageRotationAnimationFactory%f_animationFactoryInitializationVisitor%f_dx = j_dx
        j_imageRotationAnimationFactory%f_animationFactoryInitializationVisitor%f_dy = j_dy
        j_imageRotationAnimationFactory%f_animationFactoryInitializationVisitor%f_originalDx = j_dx
        j_imageRotationAnimationFactory%f_animationFactoryInitializationVisitor%f_originalDy = j_dy
        jresult => j_imageRotationAnimationFactory
        return
  end function

  recursive function AllBinaryJ2SEImageRotationAnimationFactory_jm_getCanvasImage_0(this) result(jresult)
    class(AllBinaryJ2SEImageRotationAnimationFactory), target :: this
    class(Image), pointer :: jresult
    class(Features), pointer :: j_features
    class(OpenGLFeatureFactory), pointer :: jtemp1
    class(ImageCopyUtil), pointer :: jtemp2
    logical :: jsc_N75301
        j_features => Features_jm_getInstance_0()
        jsc_N75301 = this%f_resizeCanvasForRotation
        if (jsc_N75301) then
            jtemp1 => OpenGLFeatureFactory_jm_getInstance_0()
            jsc_N75301 = (.not. j_features%jm_isDefault_1(jtemp1%f_OPENGL))
        end if
        if (jsc_N75301) then
            jtemp2 => ImageCopyUtil_jm_getInstance_0()
            jresult => jtemp2%jm_createImageScale_3(this%jm_getImage_0(), 1.44, .false.)
            return
        else
            jresult => this%jm_getImage_0()
            return
        end if
  end function

  recursive function AllBinaryJ2SEImageRotationAnimationFactory_jm_getInstance_1(this, j_instanceId) result(jresult)
    class(AllBinaryJ2SEImageRotationAnimationFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
    class(ImageCopyUtil), pointer :: j_imageCopyUtil
    class(Image), pointer :: j_canvasImage
    class(Image), pointer :: j_scaledImage
    class(OpenGLUtil), pointer :: j_openGLUtil
    class(Image), pointer :: j_copyOfScaledImage
    class(AngleFactory), pointer :: jtemp3
    class(AngleFactory), pointer :: jtemp4
    logical :: jsc_N75876
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageCopyUtil => ImageCopyUtil_jm_getInstance_0()
        j_canvasImage => this%jm_getCanvasImage_0()
        j_scaledImage => this%f_animationFactoryImageScaleUtil%jm_createImage_5(j_canvasImage, this%f_animationFactoryInitializationVisitor%f_width, this%f_animationFactoryInitializationVisitor%f_height, this%f_scaleProperties%f_scaleWidth, this%f_scaleProperties%f_scaleHeight)
        j_openGLUtil => OpenGLUtil_jm_getInstance_0()
        j_scaledImage => j_openGLUtil%jm_addImage_1(j_scaledImage)
        j_copyOfScaledImage => j_imageCopyUtil%jm_createImageForRotation_1(j_scaledImage)
        jsc_N75876 = (this%f_animationFactoryInitializationVisitor%f_dx /= 0)
        if (.not. jsc_N75876) then
            jsc_N75876 = (this%f_animationFactoryInitializationVisitor%f_dy /= 0)
        end if
        if (jsc_N75876) then
            call this%f_animationFactoryImageScaleUtil%jm_processAdjust_1(this)
            jtemp4 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryAdjustedJ2SEImageRotationAnimation_jnew_7(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%f_angleIncrementP), jtemp4%f_TOTAL_ANGLE, this%f_animationFactoryInitializationVisitor%f_dx, this%f_animationFactoryInitializationVisitor%f_dy, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        else
            jtemp3 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryJ2SEImageRotationAnimation_jnew_5(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%f_angleIncrementP), jtemp3%f_TOTAL_ANGLE, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        end if
  end function

  recursive function AllBinaryJ2SEImageRotationAnimationFactory_jm_getAngle_1be36dc3(this) result(jresult)
    class(AllBinaryJ2SEImageRotationAnimationFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_angleIncrementP
        return
  end function
end module AllBinaryJ2SEImageRotationAnimationFactory_m

