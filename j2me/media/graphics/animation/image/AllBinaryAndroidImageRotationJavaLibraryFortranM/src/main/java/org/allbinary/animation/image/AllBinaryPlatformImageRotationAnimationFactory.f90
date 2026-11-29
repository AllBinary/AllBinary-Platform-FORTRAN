! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
module AllBinaryPlatformImageRotationAnimationFactory_m
  use JR_m
  use Image_m
  use AnimationBehaviorFactory_m
  use AllBinaryAndroidImageRotationAnimationFactory_m
  implicit none

  type, extends(AllBinaryAndroidImageRotationAnimationFactory) :: AllBinaryPlatformImageRotationAnimationFactory
  end type


contains

  function AllBinaryPlatformImageRotationAnimationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryPlatformImageRotationAnimationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryPlatformImageRotationAnimationFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryPlatformImageRotationAnimationFactory_jnew_6(j_image, j_width, j_height, j_angleIncrement, j_animationBehaviorFactory, j_resizeCanvasForRotation) result(this)
    class(Image), target, optional :: j_image
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_angleIncrement
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    logical, value :: j_resizeCanvasForRotation
    class(AllBinaryPlatformImageRotationAnimationFactory), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryPlatformImageRotationAnimationFactory'
        continue ! super()
  end function
end module AllBinaryPlatformImageRotationAnimationFactory_m

