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
! package org.allbinary.android.input.api1
module VirtualKeyboardAPI1_m
  use JR_m
  use VirtualKeyboard_m
  use VirtualKeyboardEventListenerInterface_m
  use Activity_m
  use VirtualKeyboardEvent_m
  use AllBinaryEventObject_m
  implicit none

  type, extends(VirtualKeyboard) :: VirtualKeyboardAPI1
  contains
    procedure :: jm_onVirtualKeyboardEvent_1 => VirtualKeyboardAPI1_jm_onVirtualKeyboardEvent_1
    procedure :: jm_onEvent_1 => VirtualKeyboardAPI1_jm_onEvent_1
  end type

  ! VirtualKeyboardAPI1 used as a VirtualKeyboardEventListenerInterface
  type, extends(VirtualKeyboardEventListenerInterface) :: VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerInterface
    class(VirtualKeyboardAPI1), pointer :: jtarget => null()
  contains
    procedure :: jm_onVirtualKeyboardEvent_1 => VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerIn_992f4b9a
  end type

  integer(4), save :: VirtualKeyboardAPI1_jcell_MIN_API
  logical, save :: VirtualKeyboardAPI1_jset_MIN_API = .false.
  integer(4), save :: VirtualKeyboardAPI1_jcell_MAX_API
  logical, save :: VirtualKeyboardAPI1_jset_MAX_API = .false.

contains

  function VirtualKeyboardAPI1_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VirtualKeyboardAPI1), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VirtualKeyboardAPI1)
      jresult => object
    class is (VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerInterface)
      jresult => object%jtarget
    end select
  end function

  function VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerIn_c49a1291(object) result(jresult)
    class(VirtualKeyboardAPI1), target :: object
    class(VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'VirtualKeyboardAPI1'
    jresult%jtarget => object
  end function

  recursive subroutine VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerIn_992f4b9a(this, j_virtualKeyboardEvent)
    class(VirtualKeyboardAPI1_jas_VirtualKeyboardEventListenerInterface), target :: this
    class(VirtualKeyboardEvent), target, optional :: j_virtualKeyboardEvent
    call this%jtarget%jm_onVirtualKeyboardEvent_1(j_virtualKeyboardEvent)
  end subroutine

  function VirtualKeyboardAPI1_jstatic_MIN_API() result(jresult)
    integer(4) :: jresult
    if (.not. VirtualKeyboardAPI1_jset_MIN_API) then
      VirtualKeyboardAPI1_jset_MIN_API = .true.
      VirtualKeyboardAPI1_jcell_MIN_API = 1
    end if
    jresult = VirtualKeyboardAPI1_jcell_MIN_API
  end function

  subroutine VirtualKeyboardAPI1_jsetstatic_MIN_API(jvalue)
    integer(4), value :: jvalue
    VirtualKeyboardAPI1_jset_MIN_API = .true.
    VirtualKeyboardAPI1_jcell_MIN_API = jvalue
  end subroutine

  function VirtualKeyboardAPI1_jstatic_MAX_API() result(jresult)
    integer(4) :: jresult
    if (.not. VirtualKeyboardAPI1_jset_MAX_API) then
      VirtualKeyboardAPI1_jset_MAX_API = .true.
      VirtualKeyboardAPI1_jcell_MAX_API = 2
    end if
    jresult = VirtualKeyboardAPI1_jcell_MAX_API
  end function

  subroutine VirtualKeyboardAPI1_jsetstatic_MAX_API(jvalue)
    integer(4), value :: jvalue
    VirtualKeyboardAPI1_jset_MAX_API = .true.
    VirtualKeyboardAPI1_jcell_MAX_API = jvalue
  end subroutine

  recursive function VirtualKeyboardAPI1_jnew_1(j_activity) result(this)
    class(Activity), target, optional :: j_activity
    class(VirtualKeyboardAPI1), pointer :: this
    allocate(this)
    this%jclass = 'VirtualKeyboardAPI1'
        continue
  end function

  recursive subroutine VirtualKeyboardAPI1_jm_onVirtualKeyboardEvent_1(this, j_virtualKeyboardEvent)
    class(VirtualKeyboardAPI1), target :: this
    class(VirtualKeyboardEvent), target, optional :: j_virtualKeyboardEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%VirtualKeyboard%jm_onVirtualKeyboardEvent_1(j_virtualKeyboardEvent)
  end subroutine

  recursive subroutine VirtualKeyboardAPI1_jm_onEvent_1(this, j_eventObject)
    class(VirtualKeyboardAPI1), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%VirtualKeyboard%jm_onEvent_1(j_eventObject)
  end subroutine
end module VirtualKeyboardAPI1_m

