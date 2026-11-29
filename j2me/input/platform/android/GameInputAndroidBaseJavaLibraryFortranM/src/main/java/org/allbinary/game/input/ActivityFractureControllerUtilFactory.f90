! Generated Code Do Not Modify
! package org.allbinary.game.input
module ActivityFractureControllerUtilFactory_m
  use JR_m
  use AndroidInfoFactory_m
  use AndroidAPI12KeyFactory_m
  use AndroidAPI9KeyFactory_m
  use AndroidAPI1KeyFactory_m
  use AndroidKeyFactory_m
  implicit none

  type, extends(JObject) :: ActivityFractureControllerUtilFactory
  end type


contains

  function ActivityFractureControllerUtilFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureControllerUtilFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureControllerUtilFactory)
      jresult => object
    end select
  end function

  function ActivityFractureControllerUtilFactory_jnew_0() result(this)
    class(ActivityFractureControllerUtilFactory), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureControllerUtilFactory'
  end function

  recursive function ActivityFractureControllerUtilFactory_jm_getInstance_0() result(jresult)
    class(AndroidKeyFactory), pointer :: jresult
    integer(4) :: j_SDK_VERSION
    class(AndroidInfoFactory), pointer :: jtemp1
        jtemp1 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp1%jm_getVersion_0()
        if ((j_SDK_VERSION <= 8)) then
            jresult => AndroidAPI1KeyFactory_jm_getInstance_0()
            return
        else if ((j_SDK_VERSION <= 11)) then
            jresult => AndroidAPI9KeyFactory_jm_getInstance_0()
            return
        else
            jresult => AndroidAPI12KeyFactory_jm_getAPI12Instance_0()
            return
        end if
  end function
end module ActivityFractureControllerUtilFactory_m

