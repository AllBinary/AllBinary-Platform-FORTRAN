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
module VirtualKeyboardAPI3_m
  use JR_m
  use Activity_m
  use VirtualKeyboard_m
  use VirtualKeyboardEvent_m
  use VirtualKeyboardEventHandler_m
  use VirtualKeyboardEventListenerInterface_m
  use ForcedLogUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  use Integer_m
  use Boolean_m
  use ShowVirtualKeyboardRunnable_m
  use HideVirtualKeyboardRunnable_m
  implicit none

  type, extends(VirtualKeyboard) :: VirtualKeyboardAPI3
    logical :: f_virtualKeyboard = .false.
    class(Activity), pointer :: f_activity => null()
    class(JObject), pointer :: f_showVirtualKeyboardRunnable => null()
    class(JObject), pointer :: f_hideVirtualKeyboardRunnable => null()
  contains
    procedure :: jm_onEvent_1 => VirtualKeyboardAPI3_jm_onEvent_1
    procedure :: jm_onVirtualKeyboardEvent_1 => VirtualKeyboardAPI3_jm_onVirtualKeyboardEvent_1
    procedure :: jm_forceHide_0 => VirtualKeyboardAPI3_jm_forceHide_0
    procedure :: jm_hide_0 => VirtualKeyboardAPI3_jm_hide_0
    procedure :: jm_showVirtualKeyboard_0 => VirtualKeyboardAPI3_jm_showVirtualKeyboard_0
    procedure :: jm_hideVirtualKeyboard_0 => VirtualKeyboardAPI3_jm_hideVirtualKeyboard_0
  end type

  ! VirtualKeyboardAPI3 used as a VirtualKeyboardEventListenerInterface
  type, extends(VirtualKeyboardEventListenerInterface) :: VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerInterface
    class(VirtualKeyboardAPI3), pointer :: jtarget => null()
  contains
    procedure :: jm_onVirtualKeyboardEvent_1 => VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerIn_5f86b21c
  end type

  integer(4), save :: VirtualKeyboardAPI3_jcell_MAX_API
  logical, save :: VirtualKeyboardAPI3_jset_MAX_API = .false.
  integer(4), save :: VirtualKeyboardAPI3_jcell_MIN_API
  logical, save :: VirtualKeyboardAPI3_jset_MIN_API = .false.

contains

  function VirtualKeyboardAPI3_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VirtualKeyboardAPI3), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VirtualKeyboardAPI3)
      jresult => object
    class is (VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerIn_382f564f(object) result(jresult)
    class(VirtualKeyboardAPI3), target :: object
    class(VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'VirtualKeyboardAPI3'
    jresult%jtarget => object
  end function

  recursive subroutine VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerIn_5f86b21c(this, j_virtualKeyboardEvent)
    class(VirtualKeyboardAPI3_jas_VirtualKeyboardEventListenerInterface), target :: this
    class(VirtualKeyboardEvent), target, optional :: j_virtualKeyboardEvent
    call this%jtarget%jm_onVirtualKeyboardEvent_1(j_virtualKeyboardEvent)
  end subroutine

  function VirtualKeyboardAPI3_jstatic_MAX_API() result(jresult)
    integer(4) :: jresult
    if (.not. VirtualKeyboardAPI3_jset_MAX_API) then
      VirtualKeyboardAPI3_jset_MAX_API = .true.
      VirtualKeyboardAPI3_jcell_MAX_API = Integer_jstatic_MAX_VALUE()
    end if
    jresult = VirtualKeyboardAPI3_jcell_MAX_API
  end function

  subroutine VirtualKeyboardAPI3_jsetstatic_MAX_API(jvalue)
    integer(4), value :: jvalue
    VirtualKeyboardAPI3_jset_MAX_API = .true.
    VirtualKeyboardAPI3_jcell_MAX_API = jvalue
  end subroutine

  function VirtualKeyboardAPI3_jstatic_MIN_API() result(jresult)
    integer(4) :: jresult
    if (.not. VirtualKeyboardAPI3_jset_MIN_API) then
      VirtualKeyboardAPI3_jset_MIN_API = .true.
      VirtualKeyboardAPI3_jcell_MIN_API = 3
    end if
    jresult = VirtualKeyboardAPI3_jcell_MIN_API
  end function

  subroutine VirtualKeyboardAPI3_jsetstatic_MIN_API(jvalue)
    integer(4), value :: jvalue
    VirtualKeyboardAPI3_jset_MIN_API = .true.
    VirtualKeyboardAPI3_jcell_MIN_API = jvalue
  end subroutine

  recursive function VirtualKeyboardAPI3_jnew_1(j_activity) result(this)
    class(Activity), target, optional :: j_activity
    class(VirtualKeyboardAPI3), pointer :: this
    class(VirtualKeyboardEventHandler), pointer :: j_virtualKeyboardEventHandler
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'VirtualKeyboardAPI3'
    
    
    
    
        continue ! super()
        this%f_activity => j_activity
        this%f_showVirtualKeyboardRunnable => ShowVirtualKeyboardRunnable_jnew_1(this%f_activity)
        this%f_hideVirtualKeyboardRunnable => HideVirtualKeyboardRunnable_jnew_1(this%f_activity)
        j_virtualKeyboardEventHandler => VirtualKeyboardEventHandler_jm_getInstance_0()
        call j_virtualKeyboardEventHandler%jm_removeAllListeners_0()
        call j_virtualKeyboardEventHandler%jm_addListenerInterface_1(this)
  end function

  recursive subroutine VirtualKeyboardAPI3_jm_onEvent_1(this, j_eventObject)
    class(VirtualKeyboardAPI3), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => EventStrings_jm_getInstance_0()
        call ForcedLogUtil_jm_log_2(jtemp1%f_PERFORMANCE_MESSAGE, this)
  end subroutine

  recursive subroutine VirtualKeyboardAPI3_jm_onVirtualKeyboardEvent_1(this, j_virtualKeyboardEvent)
    class(VirtualKeyboardAPI3), target :: this
    class(VirtualKeyboardEvent), target, optional :: j_virtualKeyboardEvent
    logical :: j_isShow
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isShow = JR_unboxBoolean(j_virtualKeyboardEvent%jm_getSource_0())
        if (j_isShow) then
            call this%jm_showVirtualKeyboard_0()
        else
            call this%jm_hideVirtualKeyboard_0()
        end if
  end subroutine

  recursive subroutine VirtualKeyboardAPI3_jm_forceHide_0(this)
    class(VirtualKeyboardAPI3), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_hideVirtualKeyboard_0()
  end subroutine

  recursive subroutine VirtualKeyboardAPI3_jm_hide_0(this)
    class(VirtualKeyboardAPI3), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_virtualKeyboard) then
            call this%jm_forceHide_0()
        end if
  end subroutine

  recursive subroutine VirtualKeyboardAPI3_jm_showVirtualKeyboard_0(this)
    class(VirtualKeyboardAPI3), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_activity%jm_runOnUiThread_1(this%f_showVirtualKeyboardRunnable)
        this%f_virtualKeyboard = .true.
  end subroutine

  recursive subroutine VirtualKeyboardAPI3_jm_hideVirtualKeyboard_0(this)
    class(VirtualKeyboardAPI3), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_activity%jm_runOnUiThread_1(this%f_hideVirtualKeyboardRunnable)
        this%f_virtualKeyboard = .false.
  end subroutine
end module VirtualKeyboardAPI3_m

