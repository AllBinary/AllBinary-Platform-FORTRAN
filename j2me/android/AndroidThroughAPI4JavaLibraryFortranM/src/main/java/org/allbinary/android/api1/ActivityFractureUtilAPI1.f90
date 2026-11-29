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
! package org.allbinary.android.api1
module ActivityFractureUtilAPI1_m
  use JR_m
  use ActivityFractureUtil_m
  use Activity_m
  use WindowManager_m
  implicit none

  type, extends(ActivityFractureUtil) :: ActivityFractureUtilAPI1
  contains
    procedure :: jm_process_1 => ActivityFractureUtilAPI1_jm_process_1
    procedure :: jm_setFullScreen_1 => ActivityFractureUtilAPI1_jm_setFullScreen_1
  end type

  class(ActivityFractureUtilAPI1), pointer, save :: ActivityFractureUtilAPI1_jcell_instance => null()
  logical, save :: ActivityFractureUtilAPI1_jset_instance = .false.

contains

  function ActivityFractureUtilAPI1_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtilAPI1), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtilAPI1)
      jresult => object
    end select
  end function

  function ActivityFractureUtilAPI1_jstatic_instance() result(jresult)
    class(ActivityFractureUtilAPI1), pointer :: jresult
    if (.not. ActivityFractureUtilAPI1_jset_instance) then
      ActivityFractureUtilAPI1_jset_instance = .true.
      ActivityFractureUtilAPI1_jcell_instance => ActivityFractureUtilAPI1_jnew_0()
    end if
    jresult => ActivityFractureUtilAPI1_jcell_instance
  end function

  subroutine ActivityFractureUtilAPI1_jsetstatic_instance(jvalue)
    class(ActivityFractureUtilAPI1), target, optional :: jvalue
    ActivityFractureUtilAPI1_jset_instance = .true.
    if (present(jvalue)) then
      ActivityFractureUtilAPI1_jcell_instance => jvalue
    else
      ActivityFractureUtilAPI1_jcell_instance => null()
    end if
  end subroutine

  function ActivityFractureUtilAPI1_jnew_0() result(this)
    class(ActivityFractureUtilAPI1), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtilAPI1'
  end function

  recursive function ActivityFractureUtilAPI1_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtilAPI1), pointer :: jresult
        jresult => ActivityFractureUtilAPI1_jstatic_instance()
        return
  end function

  recursive subroutine ActivityFractureUtilAPI1_jm_process_1(this, j_activity)
    class(ActivityFractureUtilAPI1), target :: this
    class(Activity), target, optional :: j_activity
    continue
  end subroutine

  recursive subroutine ActivityFractureUtilAPI1_jm_setFullScreen_1(this, j_activity)
    class(ActivityFractureUtilAPI1), target :: this
    class(Activity), target, optional :: j_activity
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N66268 => WindowManager_jstatic_LayoutParams(), jstatic_N66292 => WindowManager_jstatic_LayoutParams())
        jtemp1 => j_activity%jm_getWindow_0()
        call jtemp1%jm_setFlags_2(jstatic_N66268%f_FLAG_FULLSCREEN, jstatic_N66292%f_FLAG_FULLSCREEN)
        end associate
  end subroutine
end module ActivityFractureUtilAPI1_m

function ActivityFractureUtilAPI1_jnew_0_jext() result(this)
  use ActivityFractureUtilAPI1_m, only: JObject, ActivityFractureUtilAPI1_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActivityFractureUtilAPI1_jnew_0()
end function

