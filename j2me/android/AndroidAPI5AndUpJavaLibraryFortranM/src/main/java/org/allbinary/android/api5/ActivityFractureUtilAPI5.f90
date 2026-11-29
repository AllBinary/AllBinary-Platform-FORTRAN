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
! package org.allbinary.android.api5
module ActivityFractureUtilAPI5_m
  use JR_m
  use Activity_m
  use TouchScreenTypeFactory_m
  use CommonStrings_m
  use PreLogUtil_m
  use ActivityFractureUtilAPI1_m
  use TouchScreenFactory_m
  implicit none

  type, extends(ActivityFractureUtilAPI1) :: ActivityFractureUtilAPI5
    character(len=:), allocatable :: f_FEATURE_TOUCHSCREEN_MULTITOUCH
    character(len=:), allocatable :: f_FEATURE_TOUCHSCREEN
    character(len=:), allocatable :: f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT
  contains
    procedure :: jm_process_1 => ActivityFractureUtilAPI5_jm_process_1
    procedure :: jm_isTouch_1 => ActivityFractureUtilAPI5_jm_isTouch_1
    procedure :: jm_isMultiTouch_1 => ActivityFractureUtilAPI5_jm_isMultiTouch_1
    procedure :: jm_isMultiTouchDistinct_1 => ActivityFractureUtilAPI5_jm_isMultiTouchDistinct_1
    procedure :: jm_isFeature_2 => ActivityFractureUtilAPI5_jm_isFeature_2
  end type

  class(ActivityFractureUtilAPI5), pointer, save :: ActivityFractureUtilAPI5_jcell_instance5 => null()
  logical, save :: ActivityFractureUtilAPI5_jset_instance5 = .false.

contains

  function ActivityFractureUtilAPI5_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActivityFractureUtilAPI5), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActivityFractureUtilAPI5)
      jresult => object
    end select
  end function

  function ActivityFractureUtilAPI5_jstatic_instance5() result(jresult)
    class(ActivityFractureUtilAPI5), pointer :: jresult
    if (.not. ActivityFractureUtilAPI5_jset_instance5) then
      ActivityFractureUtilAPI5_jset_instance5 = .true.
      ActivityFractureUtilAPI5_jcell_instance5 => ActivityFractureUtilAPI5_jnew_0()
    end if
    jresult => ActivityFractureUtilAPI5_jcell_instance5
  end function

  subroutine ActivityFractureUtilAPI5_jsetstatic_instance5(jvalue)
    class(ActivityFractureUtilAPI5), target, optional :: jvalue
    ActivityFractureUtilAPI5_jset_instance5 = .true.
    if (present(jvalue)) then
      ActivityFractureUtilAPI5_jcell_instance5 => jvalue
    else
      ActivityFractureUtilAPI5_jcell_instance5 => null()
    end if
  end subroutine

  function ActivityFractureUtilAPI5_jnew_0() result(this)
    class(ActivityFractureUtilAPI5), pointer :: this
    allocate(this)
    this%jclass = 'ActivityFractureUtilAPI5'
    this%f_FEATURE_TOUCHSCREEN_MULTITOUCH = ''
    this%f_FEATURE_TOUCHSCREEN = ''
    this%f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = ''
    this%f_FEATURE_TOUCHSCREEN_MULTITOUCH = 'android.hardware.touchscreen.multitouch'
    this%f_FEATURE_TOUCHSCREEN = 'android.hardware.touchscreen'
    this%f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = 'android.hardware.touchscreen.multitouch.distinct'
  end function

  recursive function ActivityFractureUtilAPI5_jm_getInstance_0() result(jresult)
    class(ActivityFractureUtilAPI5), pointer :: jresult
        jresult => ActivityFractureUtilAPI5_jstatic_instance5()
        return
  end function

  recursive subroutine ActivityFractureUtilAPI5_jm_process_1(this, j_activity)
    class(ActivityFractureUtilAPI5), target :: this
    class(Activity), target, optional :: j_activity
    class(TouchScreenFactory), pointer :: j_touchScreenFactory
    class(TouchScreenTypeFactory), pointer :: j_touchScreenTypeFactory
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_touchScreenFactory => TouchScreenFactory_jm_getInstance_0()
        j_touchScreenTypeFactory => TouchScreenTypeFactory_jm_getInstance_0()
        call j_touchScreenFactory%jm_setTouch_1(this%jm_isTouch_1(j_activity))
        call j_touchScreenFactory%jm_setMultiTouch_1(this%jm_isMultiTouch_1(j_activity))
        call j_touchScreenFactory%jm_setMultiTouchDistinct_1(this%jm_isMultiTouchDistinct_1(j_activity))
        call j_touchScreenTypeFactory%jm_update_1(j_activity)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3(j_touchScreenFactory%jm_toString_0(), this, j_commonStrings%f_PROCESS)
  end subroutine

  recursive function ActivityFractureUtilAPI5_jm_isTouch_1(this, j_activity) result(jresult)
    class(ActivityFractureUtilAPI5), target :: this
    class(Activity), target, optional :: j_activity
    logical :: jresult
        jresult = this%jm_isFeature_2(j_activity, this%f_FEATURE_TOUCHSCREEN)
        return
  end function

  recursive function ActivityFractureUtilAPI5_jm_isMultiTouch_1(this, j_activity) result(jresult)
    class(ActivityFractureUtilAPI5), target :: this
    class(Activity), target, optional :: j_activity
    logical :: jresult
        jresult = this%jm_isFeature_2(j_activity, this%f_FEATURE_TOUCHSCREEN_MULTITOUCH)
        return
  end function

  recursive function ActivityFractureUtilAPI5_jm_isMultiTouchDistinct_1(this, j_activity) result(jresult)
    class(ActivityFractureUtilAPI5), target :: this
    class(Activity), target, optional :: j_activity
    logical :: jresult
        jresult = this%jm_isFeature_2(j_activity, this%f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)
        return
  end function

  recursive function ActivityFractureUtilAPI5_jm_isFeature_2(this, j_activity, j_property) result(jresult)
    class(ActivityFractureUtilAPI5), target :: this
    class(Activity), target, optional :: j_activity
    character(len=*), intent(in) :: j_property
    logical :: jresult
    class(JObject), pointer :: jtemp1
        jtemp1 => j_activity%jm_getPackageManager_0()
        jresult = jtemp1%jm_hasSystemFeature_1(j_property)
        return
  end function
end module ActivityFractureUtilAPI5_m

function ActivityFractureUtilAPI5_jnew_0_jext() result(this)
  use ActivityFractureUtilAPI5_m, only: JObject, ActivityFractureUtilAPI5_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ActivityFractureUtilAPI5_jnew_0()
end function

