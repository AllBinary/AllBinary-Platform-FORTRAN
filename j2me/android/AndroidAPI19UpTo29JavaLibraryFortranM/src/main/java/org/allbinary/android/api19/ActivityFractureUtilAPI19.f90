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
! package org.allbinary.android.api19
module ActivityFractureUtilAPI19_m
  use JR_m
  use Activity_m
  use View_m
  use ActivityFractureUtilAPI5_m
  implicit none

  type, extends(ActivityFractureUtilAPI5) :: ActivityFractureUtilAPI19
  contains
    procedure :: jm_setFullScreen_1 => ActivityFractureUtilAPI19_jm_setFullScreen_1
  end type

  class(ActivityFractureUtilAPI19), pointer, save :: ActivityFractureUtilAPI19_jcell_instance19 => null()
  logical, save :: ActivityFractureUtilAPI19_jset_instance19 = .false.

contains

  function ActivityFractureUtilAPI19_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtilAPI19), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtilAPI19)
      jresult => object
    end select
  end function

  function ActivityFractureUtilAPI19_jstatic_instance19() result(jresult)
    class(ActivityFractureUtilAPI19), pointer :: jresult
    if (.not. ActivityFractureUtilAPI19_jset_instance19) then
      ActivityFractureUtilAPI19_jset_instance19 = .true.
      ActivityFractureUtilAPI19_jcell_instance19 => ActivityFractureUtilAPI19_jnew_0()
    end if
    jresult => ActivityFractureUtilAPI19_jcell_instance19
  end function

  subroutine ActivityFractureUtilAPI19_jsetstatic_instance19(jvalue)
    class(ActivityFractureUtilAPI19), target, optional :: jvalue
    ActivityFractureUtilAPI19_jset_instance19 = .true.
    if (present(jvalue)) then
      ActivityFractureUtilAPI19_jcell_instance19 => jvalue
    else
      ActivityFractureUtilAPI19_jcell_instance19 => null()
    end if
  end subroutine

  function ActivityFractureUtilAPI19_jnew_0() result(this)
    class(ActivityFractureUtilAPI19), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtilAPI19'
  end function

  recursive function ActivityFractureUtilAPI19_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtilAPI19), pointer :: jresult
        jresult => ActivityFractureUtilAPI19_jstatic_instance19()
        return
  end function

  recursive subroutine ActivityFractureUtilAPI19_jm_setFullScreen_1(this, j_activity)
    class(ActivityFractureUtilAPI19), target :: this
    class(Activity), target, optional :: j_activity
    class(View), pointer :: j_decorView
    integer(4) :: j_visibility
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => j_activity%jm_getWindow_0()
        j_decorView => jtemp1%jm_getDecorView_0()
        j_visibility = ior(ior(View_jstatic_SYSTEM_UI_FLAG_IMMERSIVE_STICKY(), View_jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION()), View_jstatic_SYSTEM_UI_FLAG_FULLSCREEN())
        call j_decorView%jm_setSystemUiVisibility_1(j_visibility)
  end subroutine
end module ActivityFractureUtilAPI19_m

function ActivityFractureUtilAPI19_jnew_0_jext() result(this)
  use ActivityFractureUtilAPI19_m, only: JObject, ActivityFractureUtilAPI19_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActivityFractureUtilAPI19_jnew_0()
end function

