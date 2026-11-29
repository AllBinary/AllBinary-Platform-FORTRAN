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
! package org.allbinary.android.api30
module ActivityFractureUtilAPI30_m
  use JR_m
  use Activity_m
  use Window_m
  use WindowCompat_m
  use WindowInsetsCompat_m
  use WindowInsetsControllerCompat_m
  use ActivityFractureUtilAPI5_m
  implicit none

  type, extends(ActivityFractureUtilAPI5) :: ActivityFractureUtilAPI30
  contains
    procedure :: jm_setFullScreen_1 => ActivityFractureUtilAPI30_jm_setFullScreen_1
  end type

  class(ActivityFractureUtilAPI30), pointer, save :: ActivityFractureUtilAPI30_jcell_instance30 => null()
  logical, save :: ActivityFractureUtilAPI30_jset_instance30 = .false.

contains

  function ActivityFractureUtilAPI30_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtilAPI30), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtilAPI30)
      jresult => object
    end select
  end function

  function ActivityFractureUtilAPI30_jstatic_instance30() result(jresult)
    class(ActivityFractureUtilAPI30), pointer :: jresult
    if (.not. ActivityFractureUtilAPI30_jset_instance30) then
      ActivityFractureUtilAPI30_jset_instance30 = .true.
      ActivityFractureUtilAPI30_jcell_instance30 => ActivityFractureUtilAPI30_jnew_0()
    end if
    jresult => ActivityFractureUtilAPI30_jcell_instance30
  end function

  subroutine ActivityFractureUtilAPI30_jsetstatic_instance30(jvalue)
    class(ActivityFractureUtilAPI30), target, optional :: jvalue
    ActivityFractureUtilAPI30_jset_instance30 = .true.
    if (present(jvalue)) then
      ActivityFractureUtilAPI30_jcell_instance30 => jvalue
    else
      ActivityFractureUtilAPI30_jcell_instance30 => null()
    end if
  end subroutine

  function ActivityFractureUtilAPI30_jnew_0() result(this)
    class(ActivityFractureUtilAPI30), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtilAPI30'
  end function

  recursive function ActivityFractureUtilAPI30_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtilAPI30), pointer :: jresult
        jresult => ActivityFractureUtilAPI30_jstatic_instance30()
        return
  end function

  recursive subroutine ActivityFractureUtilAPI30_jm_setFullScreen_1(this, j_activity)
    class(ActivityFractureUtilAPI30), target :: this
    class(Activity), target, optional :: j_activity
    class(Window), pointer :: j_window
    class(WindowInsetsControllerCompat), pointer :: j_windowInsetsController
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_window => j_activity%jm_getWindow_0()
        j_windowInsetsController => WindowCompat_jm_getInsetsController_2(j_window, j_window%jm_getDecorView_0())
        associate (jstatic_N66731 => WindowInsetsCompat_jstatic_Type())
        call j_windowInsetsController%jm_hide_1(jstatic_N66731%jm_systemBars_0())
        end associate
        call j_windowInsetsController%jm_setSystemBarsBehavior_1(WindowInsetsControllerCompat_jstatic_BEHAVIOR_SHOW_TRA_d48b7325())
  end subroutine
end module ActivityFractureUtilAPI30_m

function ActivityFractureUtilAPI30_jnew_0_jext() result(this)
  use ActivityFractureUtilAPI30_m, only: JObject, ActivityFractureUtilAPI30_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActivityFractureUtilAPI30_jnew_0()
end function

