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
! package org.allbinary.android.input
module VirtualKeyboard_m
  use JR_m
  use VirtualKeyboardEvent_m
  use ForcedLogUtil_m
  use AllBinaryEventObject_m
  use EventStrings_m
  implicit none

  type, extends(JObject) :: VirtualKeyboard
  contains
    procedure :: jm_onEvent_1 => VirtualKeyboard_jm_onEvent_1
    procedure :: jm_onVirtualKeyboardEvent_1 => VirtualKeyboard_jm_onVirtualKeyboardEvent_1
    procedure :: jm_forceHide_0 => VirtualKeyboard_jm_forceHide_0
    procedure :: jm_hide_0 => VirtualKeyboard_jm_hide_0
  end type

  class(VirtualKeyboard), pointer, save :: VirtualKeyboard_jcell_NULL_VIRTUAL_KEYBOARD => null()
  logical, save :: VirtualKeyboard_jset_NULL_VIRTUAL_KEYBOARD = .false.

contains

  function VirtualKeyboard_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VirtualKeyboard), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VirtualKeyboard)
      jresult => object
    end select
  end function

  function VirtualKeyboard_jstatic_NULL_VIRTUAL_KEYBOARD() result(jresult)
    class(VirtualKeyboard), pointer :: jresult
    if (.not. VirtualKeyboard_jset_NULL_VIRTUAL_KEYBOARD) then
      VirtualKeyboard_jset_NULL_VIRTUAL_KEYBOARD = .true.
      VirtualKeyboard_jcell_NULL_VIRTUAL_KEYBOARD => VirtualKeyboard_jnew_0()
    end if
    jresult => VirtualKeyboard_jcell_NULL_VIRTUAL_KEYBOARD
  end function

  subroutine VirtualKeyboard_jsetstatic_NULL_VIRTUAL_KEYBOARD(jvalue)
    class(VirtualKeyboard), target, optional :: jvalue
    VirtualKeyboard_jset_NULL_VIRTUAL_KEYBOARD = .true.
    if (present(jvalue)) then
      VirtualKeyboard_jcell_NULL_VIRTUAL_KEYBOARD => jvalue
    else
      VirtualKeyboard_jcell_NULL_VIRTUAL_KEYBOARD => null()
    end if
  end subroutine

  function VirtualKeyboard_jnew_0() result(this)
    class(VirtualKeyboard), pointer :: this
    allocate(this)
    this%jclass = 'VirtualKeyboard'
  end function

  recursive subroutine VirtualKeyboard_jm_onEvent_1(this, j_eventObject)
    class(VirtualKeyboard), target :: this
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

  recursive subroutine VirtualKeyboard_jm_onVirtualKeyboardEvent_1(this, j_virtualKeyboardEvent)
    class(VirtualKeyboard), target :: this
    class(VirtualKeyboardEvent), target, optional :: j_virtualKeyboardEvent
    continue
  end subroutine

  recursive subroutine VirtualKeyboard_jm_forceHide_0(this)
    class(VirtualKeyboard), target :: this
    continue
  end subroutine

  recursive subroutine VirtualKeyboard_jm_hide_0(this)
    class(VirtualKeyboard), target :: this
    continue
  end subroutine
end module VirtualKeyboard_m

