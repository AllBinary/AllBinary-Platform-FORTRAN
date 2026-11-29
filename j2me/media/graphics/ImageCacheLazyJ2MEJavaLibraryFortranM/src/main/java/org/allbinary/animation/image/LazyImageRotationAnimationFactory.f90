! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module LazyImageRotationAnimationFactory_m
  use JR_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use AnimationInterfaceFactoryInterface_m
  use ImageCacheFactory_m
  use ForcedLogUtil_m
  use ScaleProperties_m
  use BaseImageAnimationFactory_m
  use LazyImageRotationAnimation_m
  use ImageCache_m
  use Image_m
  implicit none

  type, extends(AnimationInterfaceFactoryInterface) :: LazyImageRotationAnimationFactory
    integer(4) :: f_layoutIndex = 0
    class(BaseImageAnimationFactory), pointer :: f_animationInterfaceFactoryInterface => null()
    class(ScaleProperties), pointer :: f_scaleProperties => null()
  contains
    procedure :: jm_getInstance_1 => LazyImageRotationAnimationFactory_jm_getInstance_1
    procedure :: jm_setInitialScale_1 => LazyImageRotationAnimationFactory_jm_setInitialScale_1
  end type


contains

  function LazyImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LazyImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LazyImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function LazyImageRotationAnimationFactory_jnew_3(j_layoutIndex, j_associatedLazyAnimationId, j_animationInterfaceFactoryInterface) result(this)
    integer(4), value :: j_layoutIndex
    integer(4), value :: j_associatedLazyAnimationId
    class(BaseImageAnimationFactory), target, optional :: j_animationInterfaceFactoryInterface
    class(LazyImageRotationAnimationFactory), pointer :: this
    class(ImageCache), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LazyImageRotationAnimationFactory'
    
    
    this%f_scaleProperties => ScaleProperties_jstatic_instance()
        this%f_layoutIndex = j_layoutIndex
        this%f_animationInterfaceFactoryInterface => j_animationInterfaceFactoryInterface
        jtemp1 => ImageCacheFactory_jm_getInstance_0()
        jtemp1%f_hasAnyLazyAnimationFactories = .true.
        if ((this%f_animationInterfaceFactoryInterface%f_animationBehaviorFactory == AnimationBehaviorFactory_jm_getInstance_0())) then
            call ForcedLogUtil_jm_log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', this)
        end if
  end function

  recursive function LazyImageRotationAnimationFactory_jm_getInstance_1(this, j_instanceId) result(jresult)
    class(LazyImageRotationAnimationFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
    class(Image), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%f_animationInterfaceFactoryInterface%jm_getImage_0()
        if (jtemp2%jm_isReady_0()) then
            call this%f_animationInterfaceFactoryInterface%jm_setInitialScale_1(this%f_scaleProperties)
            jresult => this%f_animationInterfaceFactoryInterface%jm_getInstance_1(j_instanceId)
            return
        else
            jresult => LazyImageRotationAnimation_jnew_5(this%f_layoutIndex, j_instanceId, this%f_scaleProperties, this%f_animationInterfaceFactoryInterface, this%f_animationInterfaceFactoryInterface%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
            return
        end if
  end function

  recursive subroutine LazyImageRotationAnimationFactory_jm_setInitialScale_1(this, j_scaleProperties)
    class(LazyImageRotationAnimationFactory), target :: this
    class(ScaleProperties), target, optional :: j_scaleProperties
        this%f_scaleProperties => j_scaleProperties
  end subroutine
end module LazyImageRotationAnimationFactory_m

