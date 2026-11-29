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
module AllBinaryScreenRelationalImageAnimationInterfaceFactory_m
  use JR_m
  use Image_m
  use NullImage_m
  use GameFeatureImageCacheFactory_m
  use Animation_m
  use AnimationBehaviorFactory_m
  use ScreenRelationalUtil_m
  use PrimitiveIntUtil_m
  use ImageScaleUtil_m
  use AndroidImageInterface_m
  use BaseImageAnimationFactory_m
  use ImageAnimation_m
  implicit none

  type, extends(BaseImageAnimationFactory) :: AllBinaryScreenRelationalImageAnimationInterfaceFactory
    class(Image), pointer :: f_lastImage => null()
  contains
    procedure :: jm_getInstance_1 => AllBinaryScreenRelationalImageAnimationInterfaceFactor_4e661411
  end type


contains

  function AllBinaryScreenRelationalImageAnimationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryScreenRelationalImageAnimationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryScreenRelationalImageAnimationInterfaceFactory)
      jresult => object
    end select
  end function

  recursive function AllBinaryScreenRelationalImageAnimationInterfaceFactory_jnew_2(j_image, j_animationBehaviorFactory) result(this)
    class(Image), target, optional :: j_image
    class(AnimationBehaviorFactory), target, optional :: j_animationBehaviorFactory
    class(AllBinaryScreenRelationalImageAnimationInterfaceFactory), pointer :: this
    class(AndroidImageInterface), pointer :: j_androidImageInterface
    real(4) :: j_scale
    class(Bitmap), pointer :: jtemp1
    class(ScreenRelationalUtil), pointer :: jtemp2
    class(ImageScaleUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllBinaryScreenRelationalImageAnimationInterfaceFactory'
    this%f_lastImage => NullImage_jstatic_NULL_IMAGE()
        continue ! super()
        if ((.not. JR_same(this%f_lastImage, NullImage_jstatic_NULL_IMAGE()))) then
            j_androidImageInterface => AndroidImageInterface_jcast(this%f_lastImage)
            jtemp1 => j_androidImageInterface%jm_getBitmap_0()
            call jtemp1%jm_recycle_0()
        end if
        jtemp2 => ScreenRelationalUtil_jm_getInstance_0()
        j_scale = jtemp2%jm_getScaleImage_1(j_image)
        jtemp3 => ImageScaleUtil_jm_getInstance_0()
        this%f_lastImage => jtemp3%jm_createImage_5(GameFeatureImageCacheFactory_jm_getInstance_0(), this%jm_getImage_0(), j_scale, j_scale, .false.)
  end function

  recursive function AllBinaryScreenRelationalImageAnimationInterfaceFactor_4e661411(this, j_instanceId) result(jresult)
    class(AllBinaryScreenRelationalImageAnimationInterfaceFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
        jresult => ImageAnimation_jnew_2(this%f_lastImage, this%f_animationBehaviorFactory%jm_getOrCreateInstance_0())
        return
  end function
end module AllBinaryScreenRelationalImageAnimationInterfaceFactory_m

