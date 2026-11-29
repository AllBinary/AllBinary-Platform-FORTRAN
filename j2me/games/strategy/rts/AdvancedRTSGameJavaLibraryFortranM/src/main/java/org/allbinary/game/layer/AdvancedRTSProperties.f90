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
! package org.allbinary.game.layer
module AdvancedRTSProperties_m
  use JR_m
  use NoShakeAnimationListener_m
  use ShakeAnimationListener_m
  use ShakeAnimationListenerFactory_m
  use GameConfigurationCentral_m
  use TickableInterface_m
  use AllBinaryNoVibration_m
  use AllBinaryVibration_m
  use AllBinaryVibrationME_m
  use WaypointBehaviorBase_m
  implicit none

  type, extends(JObject) :: AdvancedRTSProperties
    class(ShakeAnimationListener), pointer :: f_shakeListener => null()
    class(AllBinaryVibrationME), pointer :: f_vibration => null()
    integer(4) :: f_duration = 0
    class(TickableInterface), pointer :: f_waypointBehaviorBase => null()
  end type


contains

  function AdvancedRTSProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSProperties)
      jresult => object
    end select
  end function

  recursive function AdvancedRTSProperties_jnew_4(j_shakeListener, j_vibration, j_duration, j_waypointBehaviorBase) result(this)
    class(ShakeAnimationListener), target, optional :: j_shakeListener
    class(AllBinaryVibrationME), target, optional :: j_vibration
    integer(4), value :: j_duration
    class(TickableInterface), target, optional :: j_waypointBehaviorBase
    class(AdvancedRTSProperties), pointer :: this
    allocate(this)
    this%jclass = 'AdvancedRTSProperties'
    
    
    
    
        this%f_shakeListener => j_shakeListener
        this%f_vibration => j_vibration
        this%f_duration = j_duration
        this%f_waypointBehaviorBase => j_waypointBehaviorBase
  end function

  recursive function AdvancedRTSProperties_jm_createPropertiesSimulated_0() result(jresult)
    class(AdvancedRTSProperties), pointer :: jresult
        jresult => AdvancedRTSProperties_jnew_4(NoShakeAnimationListener_jstatic_NO_SHAKE_ANIMATION_LISTENER(), AllBinaryNoVibration_jstatic_NO_VIBRATION(), 0, WaypointBehaviorBase_jnew_0())
        return
  end function

  recursive function AdvancedRTSProperties_jm_createProperties_0() result(jresult)
    class(AdvancedRTSProperties), pointer :: jresult
    integer(4) :: jtemp1
    class(GameConfigurationCentral), pointer :: jtemp2
        jtemp2 => GameConfigurationCentral_jm_getInstance_0()
        jtemp1 = jtemp2%f_VIBRATION%jm_getValue_0()
        jresult => AdvancedRTSProperties_jnew_4(ShakeAnimationListenerFactory_jm_getInstance_0(), AllBinaryVibration_jm_getInstance_0(), (int(jtemp1, 4) * 100), WaypointBehaviorBase_jnew_0())
        return
  end function
end module AdvancedRTSProperties_m

