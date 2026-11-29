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
! package org.allbinary.android.api16
module ActivityFractureUtilAPI16_m
  use JR_m
  use Activity_m
  use View_m
  use ActivityFractureUtilAPI5_m
  implicit none

  type, extends(ActivityFractureUtilAPI5) :: ActivityFractureUtilAPI16
  contains
    procedure :: jm_setFullScreen_1 => ActivityFractureUtilAPI16_jm_setFullScreen_1
  end type

  class(ActivityFractureUtilAPI16), pointer, save :: ActivityFractureUtilAPI16_jcell_instance16 => null()
  logical, save :: ActivityFractureUtilAPI16_jset_instance16 = .false.

contains

  function ActivityFractureUtilAPI16_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtilAPI16), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtilAPI16)
      jresult => object
    end select
  end function

  function ActivityFractureUtilAPI16_jstatic_instance16() result(jresult)
    class(ActivityFractureUtilAPI16), pointer :: jresult
    if (.not. ActivityFractureUtilAPI16_jset_instance16) then
      ActivityFractureUtilAPI16_jset_instance16 = .true.
      ActivityFractureUtilAPI16_jcell_instance16 => ActivityFractureUtilAPI16_jnew_0()
    end if
    jresult => ActivityFractureUtilAPI16_jcell_instance16
  end function

  subroutine ActivityFractureUtilAPI16_jsetstatic_instance16(jvalue)
    class(ActivityFractureUtilAPI16), target, optional :: jvalue
    ActivityFractureUtilAPI16_jset_instance16 = .true.
    if (present(jvalue)) then
      ActivityFractureUtilAPI16_jcell_instance16 => jvalue
    else
      ActivityFractureUtilAPI16_jcell_instance16 => null()
    end if
  end subroutine

  function ActivityFractureUtilAPI16_jnew_0() result(this)
    class(ActivityFractureUtilAPI16), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtilAPI16'
  end function

  recursive function ActivityFractureUtilAPI16_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtilAPI16), pointer :: jresult
        jresult => ActivityFractureUtilAPI16_jstatic_instance16()
        return
  end function

  recursive subroutine ActivityFractureUtilAPI16_jm_setFullScreen_1(this, j_activity)
    class(ActivityFractureUtilAPI16), target :: this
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
        j_visibility = ior(View_jstatic_SYSTEM_UI_FLAG_HIDE_NAVIGATION(), View_jstatic_SYSTEM_UI_FLAG_FULLSCREEN())
        call j_decorView%jm_setSystemUiVisibility_1(j_visibility)
  end subroutine
end module ActivityFractureUtilAPI16_m

function ActivityFractureUtilAPI16_jnew_0_jext() result(this)
  use ActivityFractureUtilAPI16_m, only: JObject, ActivityFractureUtilAPI16_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActivityFractureUtilAPI16_jnew_0()
end function

