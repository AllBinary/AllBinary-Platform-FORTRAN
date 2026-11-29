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
module AllBinaryFlickerAndroidImageRotationAnimationFactory_m
  use JR_m
  use Image_m
  use NullImage_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use AnimationInterfaceFactoryInterface_m
  use ImageCopyUtil_m
  use AngleFactory_m
  use AngleInfo_m
  use ScaleProperties_m
  use AllBinaryFlickerAndroidImageRotationAnimation_m
  implicit none

  type, extends(AnimationInterfaceFactoryInterface) :: AllBinaryFlickerAndroidImageRotationAnimationFactory
    class(Image), pointer :: f_image => null()
    integer(4) :: f_angleIncrement = 0
    class(AnimationBehaviorFactory), pointer :: f_animationBehaviorFactory => null()
  contains
    procedure :: jm_getInstance_1 => AllBinaryFlickerAndroidImageRotationAnimationFactory_j_ccf12b7a
    procedure :: jm_getAngleIncrement_0 => AllBinaryFlickerAndroidImageRotationAnimationFactory_j_8365eec0
    procedure :: jm_setImage_1 => AllBinaryFlickerAndroidImageRotationAnimationFactory_j_047d482e
    procedure :: jm_getImage_0 => AllBinaryFlickerAndroidImageRotationAnimationFactory_j_910bfab9
    procedure :: jm_setInitialScale_1 => AllBinaryFlickerAndroidImageRotationAnimationFactory_j_df578997
  end type


contains

  function AllBinaryFlickerAndroidImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryFlickerAndroidImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryFlickerAndroidImageRotationAnimationFactory_jnew_5(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory) result(this)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllBinaryFlickerAndroidImageRotationAnimationFactory'
    this%f_image => NullImage_jstatic_NULL_IMAGE()
    
    
        call this%jm_setImage_1(j_image)
        this%f_angleIncrement = j_angleIncrement
        this%f_animationBehaviorFactory => j_animationBehaviorFactory
  end function

  recursive function AllBinaryFlickerAndroidImageRotationAnimationFactory_j_ccf12b7a(this, j_instanceId) result(jresult)
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
    class(Image), pointer :: j_image
    class(ImageCopyUtil), pointer :: jtemp1
    class(AngleFactory), pointer :: jtemp2
        jtemp1 => ImageCopyUtil_jm_getInstance_0()
        j_image => jtemp1%jm_createImage_1(this%jm_getImage_0())
        jtemp2 => AngleFactory_jm_getInstance_0()
        jresult => AllBinaryFlickerAndroidImageRotationAnimation_jnew_5(this%jm_getImage_0(), j_image, AngleInfo_jm_getInstance_1(this%f_angleIncrement), jtemp2%f_TOTAL_ANGLE, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
        return
  end function

  recursive function AllBinaryFlickerAndroidImageRotationAnimationFactory_j_8365eec0(this) result(jresult)
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_angleIncrement
        return
  end function

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimationFactory_j_047d482e(this, j_image)
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), target :: this
    class(Image), target, optional :: j_image
        this%f_image => j_image
  end subroutine

  recursive function AllBinaryFlickerAndroidImageRotationAnimationFactory_j_910bfab9(this) result(jresult)
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), target :: this
    class(Image), pointer :: jresult
        jresult => this%f_image
        return
  end function

  recursive subroutine AllBinaryFlickerAndroidImageRotationAnimationFactory_j_df578997(this, j_scaleProperties)
    class(AllBinaryFlickerAndroidImageRotationAnimationFactory), target :: this
    class(ScaleProperties), target, optional :: j_scaleProperties
    continue
  end subroutine
end module AllBinaryFlickerAndroidImageRotationAnimationFactory_m

