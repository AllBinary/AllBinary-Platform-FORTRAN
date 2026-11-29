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
! package org.allbinary.game.health
module HealthBarAnimationInterfaceFactory_m
  use JR_m
  use Animation_m
  use AnimationInterfaceFactoryInterface_m
  use ProceduralAnimationInterfaceFactoryInterface_m
  use AllBinaryLayer_m
  use ScaleProperties_m
  use HealthBarThreedAnimation_m
  use HealthBarAnimation_m
  implicit none

  type, extends(AnimationInterfaceFactoryInterface) :: HealthBarAnimationInterfaceFactory
  contains
    procedure :: jm_getInstanceByLocation_2 => HealthBarAnimationInterfaceFactory_jm_getInstanceByLocation_2
    procedure :: jm_getInstance_1 => HealthBarAnimationInterfaceFactory_jm_getInstance_1
    procedure :: jm_getInstanceAnimation_1 => HealthBarAnimationInterfaceFactory_jm_getInstanceAnimation_1
    procedure :: jm_setInitialScale_1 => HealthBarAnimationInterfaceFactory_jm_setInitialScale_1
  end type

  ! HealthBarAnimationInterfaceFactory used as a ProceduralAnimationInterfaceFactoryInterface
  type, extends(ProceduralAnimationInterfaceFactoryInterface) :: HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_f8fd0a65
    class(HealthBarAnimationInterfaceFactory), pointer :: jtarget => null()
  contains
    procedure :: jm_getInstanceAnimation_1 => HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_322d9c4d
  end type


contains

  function HealthBarAnimationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HealthBarAnimationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HealthBarAnimationInterfaceFactory)
      jresult => object
    class is (HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_f8fd0a65)
      jresult => object%jtarget
    end select
  end function

  function HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_df5f3e90(object) result(jresult)
    class(HealthBarAnimationInterfaceFactory), target :: object
    class(HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_f8fd0a65), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HealthBarAnimationInterfaceFactory'
    jresult%jtarget => object
  end function

  recursive function HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_322d9c4d(this, j_animationInterface) result(jresult)
    class(HealthBarAnimationInterfaceFactory_jas_ProceduralAnima_f8fd0a65), target :: this
    class(Animation), target, optional :: j_animationInterface
    class(Animation), pointer :: jresult
    jresult => this%jtarget%jm_getInstanceAnimation_1(j_animationInterface)
  end function

  recursive function HealthBarAnimationInterfaceFactory_jnew_0() result(this)
    class(HealthBarAnimationInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'HealthBarAnimationInterfaceFactory'
        continue
  end function

  recursive function HealthBarAnimationInterfaceFactory_jm_getInstanceByLocation_2(this, j_layerInterface, j_location) result(jresult)
    class(HealthBarAnimationInterfaceFactory), target :: this
    class(AllBinaryLayer), target, optional :: j_layerInterface
    integer(4), value :: j_location
    class(HealthBarAnimation), pointer :: jresult
        jresult => HealthBarThreedAnimation_jnew_2(j_layerInterface, j_location)
        return
  end function

  recursive function HealthBarAnimationInterfaceFactory_jm_getInstance_1(this, j_instanceId) result(jresult)
    class(HealthBarAnimationInterfaceFactory), target :: this
    integer(4), value :: j_instanceId
    class(Animation), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function HealthBarAnimationInterfaceFactory_jm_getInstanceAnimation_1(this, j_animationInterface) result(jresult)
    class(HealthBarAnimationInterfaceFactory), target :: this
    class(Animation), target, optional :: j_animationInterface
    class(Animation), pointer :: jresult
        jresult => null()
        return
  end function

  recursive subroutine HealthBarAnimationInterfaceFactory_jm_setInitialScale_1(this, j_scaleProperties)
    class(HealthBarAnimationInterfaceFactory), target :: this
    class(ScaleProperties), target, optional :: j_scaleProperties
    continue
  end subroutine
end module HealthBarAnimationInterfaceFactory_m

