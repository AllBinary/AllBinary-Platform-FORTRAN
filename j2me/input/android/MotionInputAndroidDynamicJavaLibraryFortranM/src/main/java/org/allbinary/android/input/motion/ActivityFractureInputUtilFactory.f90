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
module ActivityFractureInputUtilFactory_m
  use JR_m
  use ActivityFractureUtil_m
  use AndroidInfoFactory_m
  use ActivityFractureUtilAPI1_m
  use ActivityFractureUtilAPI16_m
  use ActivityFractureUtilAPI19_m
  use ActivityFractureUtilAPI5_m
  implicit none

  type, extends(JObject) :: ActivityFractureInputUtilFactory
  end type


contains

  function ActivityFractureInputUtilFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureInputUtilFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureInputUtilFactory)
      jresult => object
    end select
  end function

  function ActivityFractureInputUtilFactory_jnew_0() result(this)
    class(ActivityFractureInputUtilFactory), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureInputUtilFactory'
  end function

  recursive function ActivityFractureInputUtilFactory_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtil), pointer :: jresult
    integer(4) :: j_SDK_VERSION
    class(AndroidInfoFactory), pointer :: jtemp1
        jtemp1 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp1%jm_getVersion_0()
        if ((j_SDK_VERSION <= 4)) then
            jresult => ActivityFractureUtilAPI1_jm_getInstance_0()
            return
        else if ((j_SDK_VERSION <= 15)) then
            jresult => ActivityFractureUtilAPI5_jm_getInstance_0()
            return
        else if ((j_SDK_VERSION <= 16)) then
            jresult => ActivityFractureUtilAPI16_jm_getInstance_0()
            return
        else
            jresult => ActivityFractureUtilAPI19_jm_getInstance_0()
            return
        end if
  end function
end module ActivityFractureInputUtilFactory_m

