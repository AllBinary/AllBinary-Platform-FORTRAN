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
! package org.allbinary.android.input.api3
module ShowVirtualKeyboardRunnable_m
  use JR_m
  use Activity_m
  use Context_m
  use View_m
  use InputMethodManager_m
  use ViewCompositeInterface_m
  use ForcedLogUtil_m
  use LogUtil_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: ShowVirtualKeyboardRunnable
    class(LogUtil), pointer :: f_logUtil => null()
    class(Activity), pointer :: f_activity => null()
  contains
    procedure :: jm_run_0 => ShowVirtualKeyboardRunnable_jm_run_0
  end type


contains

  function ShowVirtualKeyboardRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShowVirtualKeyboardRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShowVirtualKeyboardRunnable)
      jresult => object
    end select
  end function

  recursive function ShowVirtualKeyboardRunnable_jnew_1(j_activity) result(this)
    class(Activity), target, optional :: j_activity
    class(ShowVirtualKeyboardRunnable), pointer :: this
    allocate(this)
    this%jclass = 'ShowVirtualKeyboardRunnable'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_activity => j_activity
  end function

  recursive subroutine ShowVirtualKeyboardRunnable_jm_run_0(this)
    class(ShowVirtualKeyboardRunnable), target :: this
    class(InputMethodManager), pointer :: j_inputMethodManager
    class(ViewCompositeInterface), pointer :: j_viewCompositeInterface
    class(View), pointer :: j_view
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_inputMethodManager => InputMethodManager_jcast(this%f_activity%jm_getSystemService_1(Context_jstatic_INPUT_METHOD_SERVICE()))
            j_viewCompositeInterface => ViewCompositeInterface_jcast(this%f_activity)
            if ((.not. associated(j_viewCompositeInterface))) then
                call ForcedLogUtil_jm_log_2('Activity Null', this)
            end if
            j_view => j_viewCompositeInterface%jm_getView_0()
            call j_inputMethodManager%jm_toggleSoftInputFromWindow_3(j_view%jm_getWindowToken_0(), InputMethodManager_jstatic_SHOW_FORCED(), 0)
  end subroutine
end module ShowVirtualKeyboardRunnable_m

