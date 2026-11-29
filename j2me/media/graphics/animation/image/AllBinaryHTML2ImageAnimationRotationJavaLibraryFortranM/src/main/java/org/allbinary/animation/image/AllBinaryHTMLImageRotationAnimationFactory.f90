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
module AllBinaryHTMLImageRotationAnimationFactory_m
  use JR_m
  use Image_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use PrimitiveIntUtil_m
  use ImageCopyUtil_m
  use AngleFactory_m
  use AngleInfo_m
  use BaseImageAnimationFactory_m
  use AllBinaryHTMLImageRotationAnimation_m
  use AllBinaryAdjustedHTMLImageRotationAnimation_m
  implicit none

  type, extends(BaseImageAnimationFactory) :: AllBinaryHTMLImageRotationAnimationFactory
    integer(4) :: f_angleIncrement = 0
  contains
    procedure :: jm_init_2 => AllBinaryHTMLImageRotationAnimationFactory_jm_init_2
    procedure :: jm_getInstance_1 => AllBinaryHTMLImageRotationAnimationFactory_jm_getInstance_1
    procedure :: jm_getAngleIncrement_0 => AllBinaryHTMLImageRotationAnimationFactory_jm_getAngle_d69ffd74
  end type


contains

  function AllBinaryHTMLImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryHTMLImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryHTMLImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryHTMLImageRotationAnimationFactory_jnew_5(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory) result(this)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryHTMLImageRotationAnimationFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryHTMLImageRotationAnimationFactory'
    
        continue ! super()
        this%f_angleIncrement = j_angleIncrement
  end function

  recursive function AllBinaryHTMLImageRotationAnimationFactory_jm_createFa_860a047b(j_image, j_width, j_height, j_dx, j_dy, j_angleIncrement, j_animationBehaviorFactory) result(jresult)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryHTMLImageRotationAnimationFactory), pointer :: jresult
    class(AllBinaryHTMLImageRotationAnimationFactory), pointer :: j_htmlImageRotationAnimationFactory
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_htmlImageRotationAnimationFactory => AllBinaryHTMLImageRotationAnimationFactory_jnew_5(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory)
        call j_htmlImageRotationAnimationFactory%jm_init_2(j_dx, j_dy)
        jresult => j_htmlImageRotationAnimationFactory
        return
  end function

  recursive subroutine AllBinaryHTMLImageRotationAnimationFactory_jm_init_2(this, j_dx, j_dy)
    class(AllBinaryHTMLImageRotationAnimationFactory), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
        this%f_animationFactoryInitializationVisitor%f_dx = j_dx
        this%f_animationFactoryInitializationVisitor%f_dy = j_dy
        this%f_animationFactoryInitializationVisitor%f_originalDx = j_dx
        this%f_animationFactoryInitializationVisitor%f_originalDy = j_dy
  end subroutine

  recursive function AllBinaryHTMLImageRotationAnimationFactory_jm_getInstance_1(this, j_instanceId) result(jresult)
    class(AllBinaryHTMLImageRotationAnimationFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
    class(Image), pointer :: j_scaledImage
    class(Image), pointer :: j_copyOfScaledImage
    class(ImageCopyUtil), pointer :: jtemp1
    class(AngleFactory), pointer :: jtemp2
    class(AngleFactory), pointer :: jtemp3
    logical :: jsc_N74859
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_scaledImage => this%f_animationFactoryImageScaleUtil%jm_createImage_5(this%jm_getImage_0(), this%f_animationFactoryInitializationVisitor%f_width, this%f_animationFactoryInitializationVisitor%f_height, this%f_scaleProperties%f_scaleWidth, this%f_scaleProperties%f_scaleHeight)
        jtemp1 => ImageCopyUtil_jm_getInstance_0()
        j_copyOfScaledImage => jtemp1%jm_createImage_1(j_scaledImage)
        jsc_N74859 = (this%f_animationFactoryInitializationVisitor%f_dx /= 0)
        if (.not. jsc_N74859) then
            jsc_N74859 = (this%f_animationFactoryInitializationVisitor%f_dy /= 0)
        end if
        if (jsc_N74859) then
            call this%f_animationFactoryImageScaleUtil%jm_processAdjust_1(this)
            jtemp3 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryAdjustedHTMLImageRotationAnimation_jnew_7(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%jm_getAngleIncrement_0()), jtemp3%f_TOTAL_ANGLE, this%f_animationFactoryInitializationVisitor%f_dx, this%f_animationFactoryInitializationVisitor%f_dy, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        else
            jtemp2 => AngleFactory_jm_getInstance_0()
            jresult => AllBinaryHTMLImageRotationAnimation_jnew_5(j_scaledImage, j_copyOfScaledImage, AngleInfo_jm_getInstance_1(this%f_angleIncrement), jtemp2%f_TOTAL_ANGLE, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        end if
  end function

  recursive function AllBinaryHTMLImageRotationAnimationFactory_jm_getAngle_d69ffd74(this) result(jresult)
    class(AllBinaryHTMLImageRotationAnimationFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_angleIncrement
        return
  end function
end module AllBinaryHTMLImageRotationAnimationFactory_m

