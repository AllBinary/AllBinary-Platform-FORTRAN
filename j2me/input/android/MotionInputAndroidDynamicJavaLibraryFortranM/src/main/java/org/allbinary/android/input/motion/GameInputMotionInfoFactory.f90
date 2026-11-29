!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion
module GameInputMotionInfoFactory_m
  use JR_m
  use AndroidInfoFactory_m
  use GameInputMotionInfoAPI1_m
  use GameInputMotionInfoAPI5_m
  use GameInputMotionInfo_m
  implicit none

  type, extends(JObject) :: GameInputMotionInfoFactory
  end type


contains

  function GameInputMotionInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GameInputMotionInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GameInputMotionInfoFactory)
      jresult => object
    end select
  end function

  function GameInputMotionInfoFactory_jnew_0() result(this)
    class(GameInputMotionInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'GameInputMotionInfoFactory'
  end function

  recursive function GameInputMotionInfoFactory_jm_getInstance_0() result(jresult)
    class(GameInputMotionInfo), pointer :: jresult
    integer(4) :: j_SDK_VERSION
    class(AndroidInfoFactory), pointer :: jtemp1
        jtemp1 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp1%jm_getVersion_0()
        if ((j_SDK_VERSION <= 4)) then
            jresult => GameInputMotionInfoAPI1_jm_getInstance_0()
            return
        else
            jresult => GameInputMotionInfoAPI5_jm_getInstance_0()
            return
        end if
  end function
end module GameInputMotionInfoFactory_m

