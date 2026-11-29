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
module VirtualKeyboardFactory_m
  use JR_m
  use AndroidInfoFactory_m
  use VirtualKeyboardAPI1_m
  use VirtualKeyboardAPI3_m
  use Activity_m
  use VirtualKeyboard_m
  implicit none

  type, extends(JObject) :: VirtualKeyboardFactory
  end type

  class(VirtualKeyboard), pointer, save :: VirtualKeyboardFactory_jcell_virtualKeyboard => null()
  logical, save :: VirtualKeyboardFactory_jset_virtualKeyboard = .false.

contains

  function VirtualKeyboardFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(VirtualKeyboardFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (VirtualKeyboardFactory)
      jresult => object
    end select
  end function

  function VirtualKeyboardFactory_jstatic_virtualKeyboard() result(jresult)
    class(VirtualKeyboard), pointer :: jresult
    if (.not. VirtualKeyboardFactory_jset_virtualKeyboard) then
      VirtualKeyboardFactory_jset_virtualKeyboard = .true.
      VirtualKeyboardFactory_jcell_virtualKeyboard => VirtualKeyboard_jstatic_NULL_VIRTUAL_KEYBOARD()
    end if
    jresult => VirtualKeyboardFactory_jcell_virtualKeyboard
  end function

  subroutine VirtualKeyboardFactory_jsetstatic_virtualKeyboard(jvalue)
    class(VirtualKeyboard), target, optional :: jvalue
    VirtualKeyboardFactory_jset_virtualKeyboard = .true.
    if (present(jvalue)) then
      VirtualKeyboardFactory_jcell_virtualKeyboard => jvalue
    else
      VirtualKeyboardFactory_jcell_virtualKeyboard => null()
    end if
  end subroutine

  function VirtualKeyboardFactory_jnew_0() result(this)
    class(VirtualKeyboardFactory), pointer :: this
    allocate(this)
    this%jclass = 'VirtualKeyboardFactory'
  end function

  recursive subroutine VirtualKeyboardFactory_jm_init_1(j_activity)
    class(Activity), target, optional :: j_activity
    integer(4) :: j_SDK_VERSION
    class(AndroidInfoFactory), pointer :: jtemp1
        jtemp1 => AndroidInfoFactory_jm_getInstance_0()
        j_SDK_VERSION = jtemp1%jm_getVersion_0()
        if ((j_SDK_VERSION <= 2)) then
            call VirtualKeyboardFactory_jsetstatic_virtualKeyboard(VirtualKeyboardAPI1_jnew_1(j_activity))
        else
            call VirtualKeyboardFactory_jsetstatic_virtualKeyboard(VirtualKeyboardAPI3_jnew_1(j_activity))
        end if
  end subroutine

  recursive function VirtualKeyboardFactory_jm_getInstance_0() result(jresult)
    class(VirtualKeyboard), pointer :: jresult
        jresult => VirtualKeyboardFactory_jstatic_virtualKeyboard()
        return
  end function
end module VirtualKeyboardFactory_m

