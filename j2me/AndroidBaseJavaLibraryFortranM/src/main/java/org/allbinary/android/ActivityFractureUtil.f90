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
! package org.allbinary.android
module ActivityFractureUtil_m
  use JR_m
  use Activity_m
  implicit none

  type, extends(JObject) :: ActivityFractureUtil
  contains
    procedure :: jm_process_1 => ActivityFractureUtil_jm_process_1
    procedure :: jm_setFullScreen_1 => ActivityFractureUtil_jm_setFullScreen_1
  end type


contains

  function ActivityFractureUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtil)
      jresult => object
    end select
  end function

  function ActivityFractureUtil_jnew_0() result(this)
    class(ActivityFractureUtil), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtil'
  end function

  recursive subroutine ActivityFractureUtil_jm_process_1(this, j_activity)
    class(ActivityFractureUtil), target :: this
    class(Activity), target, optional :: j_activity
    continue
  end subroutine

  recursive subroutine ActivityFractureUtil_jm_setFullScreen_1(this, j_activity)
    class(ActivityFractureUtil), target :: this
    class(Activity), target, optional :: j_activity
    continue
  end subroutine
end module ActivityFractureUtil_m

