! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.unit
module DecalAnimationInterfaceFactory_m
  use JR_m
  use BasicGameResources_m
  use AnimationInterfaceFactoryInterface_m
  use FeaturedAnimationInterfaceFactoryInterfaceFactory_m
  use NullRotationAnimationFactory_m
  use BasicColor_m
  use BasicColorFactory_m
  implicit none

  type, extends(JObject) :: DecalAnimationInterfaceFactory
  contains
    procedure :: jm_getAnimationFactory_2 => DecalAnimationInterfaceFactory_jm_getAnimationFactory_2
  end type

  class(DecalAnimationInterfaceFactory), pointer, save :: DecalAnimationInterfaceFactory_jcell_instance => null()
  logical, save :: DecalAnimationInterfaceFactory_jset_instance = .false.

contains

  function DecalAnimationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DecalAnimationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DecalAnimationInterfaceFactory)
      jresult => object
    end select
  end function

  function DecalAnimationInterfaceFactory_jstatic_instance() result(jresult)
    class(DecalAnimationInterfaceFactory), pointer :: jresult
    if (.not. DecalAnimationInterfaceFactory_jset_instance) then
      DecalAnimationInterfaceFactory_jset_instance = .true.
      DecalAnimationInterfaceFactory_jcell_instance => DecalAnimationInterfaceFactory_jnew_0()
    end if
    jresult => DecalAnimationInterfaceFactory_jcell_instance
  end function

  subroutine DecalAnimationInterfaceFactory_jsetstatic_instance(jvalue)
    class(DecalAnimationInterfaceFactory), target, optional :: jvalue
    DecalAnimationInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      DecalAnimationInterfaceFactory_jcell_instance => jvalue
    else
      DecalAnimationInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  function DecalAnimationInterfaceFactory_jnew_0() result(this)
    class(DecalAnimationInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'DecalAnimationInterfaceFactory'
  end function

  recursive function DecalAnimationInterfaceFactory_jm_getInstance_0() result(jresult)
    class(DecalAnimationInterfaceFactory), pointer :: jresult
        jresult => DecalAnimationInterfaceFactory_jstatic_instance()
        return
  end function

  recursive function DecalAnimationInterfaceFactory_jm_getAnimationFactory_2(this, j_basicGameResources, j_basicColor) result(jresult)
    class(DecalAnimationInterfaceFactory), target :: this
    class(BasicGameResources), target, optional :: j_basicGameResources
    class(BasicColor), target, optional :: j_basicColor
    class(AnimationInterfaceFactoryInterface), pointer :: jresult
    class(AnimationInterfaceFactoryInterface), pointer :: j_animationInterfaceFactoryInterface
    class(BasicColorFactory), pointer :: jtemp1
    class(FeaturedAnimationInterfaceFactoryInterfaceFactory), pointer :: jtemp2
        continue
        jtemp1 => BasicColorFactory_jm_getInstance_0()
        if (JR_same(j_basicColor, jtemp1%f_RED)) then
            jtemp2 => FeaturedAnimationInterfaceFactoryInterfaceFactory_jm_g_3effc227()
            j_animationInterfaceFactoryInterface => jtemp2%jm_get_1(j_basicGameResources%f_RESOURCE)
        else
            j_animationInterfaceFactoryInterface => NullRotationAnimationFactory_jm_getFactoryInstance_0()
        end if
        jresult => j_animationInterfaceFactoryInterface
        return
  end function
end module DecalAnimationInterfaceFactory_m

