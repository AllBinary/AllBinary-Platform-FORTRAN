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
module HealthBarFactory_m
  use JR_m
  use OpenGLFeatureUtil_m
  use FeaturedAnimationInterfaceFactoryInterfaceFactory_m
  use AllBinaryLayer_m
  use HealthBar_m
  use HealthBarTwodAnimation_m
  use Health_m
  use HealthBarAnimationInterfaceFactory_m
  implicit none

  type, extends(JObject) :: HealthBarFactory
  contains
    procedure :: jm_getInstance_4 => HealthBarFactory_jm_getInstance_4
  end type


contains

  function HealthBarFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HealthBarFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HealthBarFactory)
      jresult => object
    end select
  end function

  function HealthBarFactory_jnew_0() result(this)
    class(HealthBarFactory), pointer :: this
    allocate(this)
    this%jclass = 'HealthBarFactory'
  end function

  recursive function HealthBarFactory_jm_getInstance_4(this, j_layerInterface, j_healthInterface, j_location, j_direction) result(jresult)
    class(HealthBarFactory), target :: this
    class(AllBinaryLayer), target, optional :: j_layerInterface
    class(Health), target, optional :: j_healthInterface
    integer(4), value :: j_location
    integer(4), value :: j_direction
    class(HealthBar), pointer :: jresult
    class(FeaturedAnimationInterfaceFactoryInterfaceFactory), pointer :: j_featuredAnimationInterfaceFactoryInterfaceFactory
    class(HealthBarAnimationInterfaceFactory), pointer :: j_healthBarAnimationInterfaceFactory
    class(OpenGLFeatureUtil), pointer :: jtemp1
        jtemp1 => OpenGLFeatureUtil_jm_getInstance_0()
        if (jtemp1%jm_isAnyThreed_0()) then
            j_featuredAnimationInterfaceFactoryInterfaceFactory => FeaturedAnimationInterfaceFactoryInterfaceFactory_jm_g_3effc227()
            j_healthBarAnimationInterfaceFactory => HealthBarAnimationInterfaceFactory_jcast(j_featuredAnimationInterfaceFactoryInterfaceFactory%jm_get_1(Health_jstatic_NAME()))
            jresult => HealthBar_jnew_4(j_layerInterface, j_healthInterface, j_healthBarAnimationInterfaceFactory%jm_getInstanceByLocation_2(j_layerInterface, j_location), j_direction)
            return
        else
            jresult => HealthBar_jnew_4(j_layerInterface, j_healthInterface, HealthBarTwodAnimation_jnew_2(j_layerInterface, j_location), j_direction)
            return
        end if
  end function
end module HealthBarFactory_m

