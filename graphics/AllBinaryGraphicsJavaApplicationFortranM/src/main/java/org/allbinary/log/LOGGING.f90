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
! package org.allbinary.log
module LOGGING_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: LOGGING
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_toString_0 => LOGGING_jm_toString_0
  end type

  class(BasicArrayList), pointer, save :: LOGGING_jcell_logging => null()
  logical, save :: LOGGING_jset_logging = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_GRAPHICSPAINT => null()
  logical, save :: LOGGING_jset_GRAPHICSPAINT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_GRAPHICSCREATION => null()
  logical, save :: LOGGING_jset_GRAPHICSCREATION = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_GRAPHICSDELETION => null()
  logical, save :: LOGGING_jset_GRAPHICSDELETION = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_LOADINGERROR => null()
  logical, save :: LOGGING_jset_LOADINGERROR = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_MENUEVENT => null()
  logical, save :: LOGGING_jset_MENUEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_MOUSEEVENT => null()
  logical, save :: LOGGING_jset_MOUSEEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_KEYEVENT => null()
  logical, save :: LOGGING_jset_KEYEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_ACTIONEVENT => null()
  logical, save :: LOGGING_jset_ACTIONEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_ADJUSTMENTEVENT => null()
  logical, save :: LOGGING_jset_ADJUSTMENTEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_COMPONENTEVENT => null()
  logical, save :: LOGGING_jset_COMPONENTEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_CONTAINEREVENT => null()
  logical, save :: LOGGING_jset_CONTAINEREVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_FOCUSEVENT => null()
  logical, save :: LOGGING_jset_FOCUSEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_HIERARCHYEVENT => null()
  logical, save :: LOGGING_jset_HIERARCHYEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_INPUTEVENT => null()
  logical, save :: LOGGING_jset_INPUTEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_INVOCATIONEVENT => null()
  logical, save :: LOGGING_jset_INVOCATIONEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_ITEMEVENT => null()
  logical, save :: LOGGING_jset_ITEMEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_PAINTEVENT => null()
  logical, save :: LOGGING_jset_PAINTEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_TEXTEVENT => null()
  logical, save :: LOGGING_jset_TEXTEVENT = .false.
  class(LOGGING), pointer, save :: LOGGING_jcell_WINDOWEVENT => null()
  logical, save :: LOGGING_jset_WINDOWEVENT = .false.

contains

  function LOGGING_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LOGGING), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LOGGING)
      jresult => object
    end select
  end function

  function LOGGING_jstatic_logging() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. LOGGING_jset_logging) then
      LOGGING_jset_logging = .true.
      LOGGING_jcell_logging => BasicArrayListD_jnew_0()
    end if
    jresult => LOGGING_jcell_logging
  end function

  subroutine LOGGING_jsetstatic_logging(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    LOGGING_jset_logging = .true.
    if (present(jvalue)) then
      LOGGING_jcell_logging => jvalue
    else
      LOGGING_jcell_logging => null()
    end if
  end subroutine

  function LOGGING_jstatic_GRAPHICSPAINT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_GRAPHICSPAINT) then
      LOGGING_jset_GRAPHICSPAINT = .true.
      LOGGING_jcell_GRAPHICSPAINT => LOGGING_jnew_1('Graphics Paint')
    end if
    jresult => LOGGING_jcell_GRAPHICSPAINT
  end function

  subroutine LOGGING_jsetstatic_GRAPHICSPAINT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_GRAPHICSPAINT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_GRAPHICSPAINT => jvalue
    else
      LOGGING_jcell_GRAPHICSPAINT => null()
    end if
  end subroutine

  function LOGGING_jstatic_GRAPHICSCREATION() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_GRAPHICSCREATION) then
      LOGGING_jset_GRAPHICSCREATION = .true.
      LOGGING_jcell_GRAPHICSCREATION => LOGGING_jnew_1('Graphics Creation')
    end if
    jresult => LOGGING_jcell_GRAPHICSCREATION
  end function

  subroutine LOGGING_jsetstatic_GRAPHICSCREATION(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_GRAPHICSCREATION = .true.
    if (present(jvalue)) then
      LOGGING_jcell_GRAPHICSCREATION => jvalue
    else
      LOGGING_jcell_GRAPHICSCREATION => null()
    end if
  end subroutine

  function LOGGING_jstatic_GRAPHICSDELETION() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_GRAPHICSDELETION) then
      LOGGING_jset_GRAPHICSDELETION = .true.
      LOGGING_jcell_GRAPHICSDELETION => LOGGING_jnew_1('Graphics Deletion')
    end if
    jresult => LOGGING_jcell_GRAPHICSDELETION
  end function

  subroutine LOGGING_jsetstatic_GRAPHICSDELETION(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_GRAPHICSDELETION = .true.
    if (present(jvalue)) then
      LOGGING_jcell_GRAPHICSDELETION => jvalue
    else
      LOGGING_jcell_GRAPHICSDELETION => null()
    end if
  end subroutine

  function LOGGING_jstatic_LOADINGERROR() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_LOADINGERROR) then
      LOGGING_jset_LOADINGERROR = .true.
      LOGGING_jcell_LOADINGERROR => LOGGING_jnew_1('Loading Error')
    end if
    jresult => LOGGING_jcell_LOADINGERROR
  end function

  subroutine LOGGING_jsetstatic_LOADINGERROR(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_LOADINGERROR = .true.
    if (present(jvalue)) then
      LOGGING_jcell_LOADINGERROR => jvalue
    else
      LOGGING_jcell_LOADINGERROR => null()
    end if
  end subroutine

  function LOGGING_jstatic_MENUEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_MENUEVENT) then
      LOGGING_jset_MENUEVENT = .true.
      LOGGING_jcell_MENUEVENT => LOGGING_jnew_1('Menu Action Event')
    end if
    jresult => LOGGING_jcell_MENUEVENT
  end function

  subroutine LOGGING_jsetstatic_MENUEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_MENUEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_MENUEVENT => jvalue
    else
      LOGGING_jcell_MENUEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_MOUSEEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_MOUSEEVENT) then
      LOGGING_jset_MOUSEEVENT = .true.
      LOGGING_jcell_MOUSEEVENT => LOGGING_jnew_1('Mouse Action Event')
    end if
    jresult => LOGGING_jcell_MOUSEEVENT
  end function

  subroutine LOGGING_jsetstatic_MOUSEEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_MOUSEEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_MOUSEEVENT => jvalue
    else
      LOGGING_jcell_MOUSEEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_KEYEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_KEYEVENT) then
      LOGGING_jset_KEYEVENT = .true.
      LOGGING_jcell_KEYEVENT => LOGGING_jnew_1('Keyboard Action Event')
    end if
    jresult => LOGGING_jcell_KEYEVENT
  end function

  subroutine LOGGING_jsetstatic_KEYEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_KEYEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_KEYEVENT => jvalue
    else
      LOGGING_jcell_KEYEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_ACTIONEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_ACTIONEVENT) then
      LOGGING_jset_ACTIONEVENT = .true.
      LOGGING_jcell_ACTIONEVENT => LOGGING_jnew_1('Action Event')
    end if
    jresult => LOGGING_jcell_ACTIONEVENT
  end function

  subroutine LOGGING_jsetstatic_ACTIONEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_ACTIONEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_ACTIONEVENT => jvalue
    else
      LOGGING_jcell_ACTIONEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_ADJUSTMENTEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_ADJUSTMENTEVENT) then
      LOGGING_jset_ADJUSTMENTEVENT = .true.
      LOGGING_jcell_ADJUSTMENTEVENT => LOGGING_jnew_1('Adjustment Action Event')
    end if
    jresult => LOGGING_jcell_ADJUSTMENTEVENT
  end function

  subroutine LOGGING_jsetstatic_ADJUSTMENTEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_ADJUSTMENTEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_ADJUSTMENTEVENT => jvalue
    else
      LOGGING_jcell_ADJUSTMENTEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_COMPONENTEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_COMPONENTEVENT) then
      LOGGING_jset_COMPONENTEVENT = .true.
      LOGGING_jcell_COMPONENTEVENT => LOGGING_jnew_1('Component Action Event')
    end if
    jresult => LOGGING_jcell_COMPONENTEVENT
  end function

  subroutine LOGGING_jsetstatic_COMPONENTEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_COMPONENTEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_COMPONENTEVENT => jvalue
    else
      LOGGING_jcell_COMPONENTEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_CONTAINEREVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_CONTAINEREVENT) then
      LOGGING_jset_CONTAINEREVENT = .true.
      LOGGING_jcell_CONTAINEREVENT => LOGGING_jnew_1('Container Action Event')
    end if
    jresult => LOGGING_jcell_CONTAINEREVENT
  end function

  subroutine LOGGING_jsetstatic_CONTAINEREVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_CONTAINEREVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_CONTAINEREVENT => jvalue
    else
      LOGGING_jcell_CONTAINEREVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_FOCUSEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_FOCUSEVENT) then
      LOGGING_jset_FOCUSEVENT = .true.
      LOGGING_jcell_FOCUSEVENT => LOGGING_jnew_1('Focus Action Event')
    end if
    jresult => LOGGING_jcell_FOCUSEVENT
  end function

  subroutine LOGGING_jsetstatic_FOCUSEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_FOCUSEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_FOCUSEVENT => jvalue
    else
      LOGGING_jcell_FOCUSEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_HIERARCHYEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_HIERARCHYEVENT) then
      LOGGING_jset_HIERARCHYEVENT = .true.
      LOGGING_jcell_HIERARCHYEVENT => LOGGING_jnew_1('Hierarchy Action Event')
    end if
    jresult => LOGGING_jcell_HIERARCHYEVENT
  end function

  subroutine LOGGING_jsetstatic_HIERARCHYEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_HIERARCHYEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_HIERARCHYEVENT => jvalue
    else
      LOGGING_jcell_HIERARCHYEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_INPUTEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_INPUTEVENT) then
      LOGGING_jset_INPUTEVENT = .true.
      LOGGING_jcell_INPUTEVENT => LOGGING_jnew_1('Input Action Event')
    end if
    jresult => LOGGING_jcell_INPUTEVENT
  end function

  subroutine LOGGING_jsetstatic_INPUTEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_INPUTEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_INPUTEVENT => jvalue
    else
      LOGGING_jcell_INPUTEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_INVOCATIONEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_INVOCATIONEVENT) then
      LOGGING_jset_INVOCATIONEVENT = .true.
      LOGGING_jcell_INVOCATIONEVENT => LOGGING_jnew_1('Invocation Action Event')
    end if
    jresult => LOGGING_jcell_INVOCATIONEVENT
  end function

  subroutine LOGGING_jsetstatic_INVOCATIONEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_INVOCATIONEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_INVOCATIONEVENT => jvalue
    else
      LOGGING_jcell_INVOCATIONEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_ITEMEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_ITEMEVENT) then
      LOGGING_jset_ITEMEVENT = .true.
      LOGGING_jcell_ITEMEVENT => LOGGING_jnew_1('Item Action Event')
    end if
    jresult => LOGGING_jcell_ITEMEVENT
  end function

  subroutine LOGGING_jsetstatic_ITEMEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_ITEMEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_ITEMEVENT => jvalue
    else
      LOGGING_jcell_ITEMEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_PAINTEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_PAINTEVENT) then
      LOGGING_jset_PAINTEVENT = .true.
      LOGGING_jcell_PAINTEVENT => LOGGING_jnew_1('Paint Action Event')
    end if
    jresult => LOGGING_jcell_PAINTEVENT
  end function

  subroutine LOGGING_jsetstatic_PAINTEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_PAINTEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_PAINTEVENT => jvalue
    else
      LOGGING_jcell_PAINTEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_TEXTEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_TEXTEVENT) then
      LOGGING_jset_TEXTEVENT = .true.
      LOGGING_jcell_TEXTEVENT => LOGGING_jnew_1('Text Action Event')
    end if
    jresult => LOGGING_jcell_TEXTEVENT
  end function

  subroutine LOGGING_jsetstatic_TEXTEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_TEXTEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_TEXTEVENT => jvalue
    else
      LOGGING_jcell_TEXTEVENT => null()
    end if
  end subroutine

  function LOGGING_jstatic_WINDOWEVENT() result(jresult)
    class(LOGGING), pointer :: jresult
    if (.not. LOGGING_jset_WINDOWEVENT) then
      LOGGING_jset_WINDOWEVENT = .true.
      LOGGING_jcell_WINDOWEVENT => LOGGING_jnew_1('Window Action Event')
    end if
    jresult => LOGGING_jcell_WINDOWEVENT
  end function

  subroutine LOGGING_jsetstatic_WINDOWEVENT(jvalue)
    class(LOGGING), target, optional :: jvalue
    LOGGING_jset_WINDOWEVENT = .true.
    if (present(jvalue)) then
      LOGGING_jcell_WINDOWEVENT => jvalue
    else
      LOGGING_jcell_WINDOWEVENT => null()
    end if
  end subroutine

  recursive function LOGGING_jnew_1(j_value) result(this)
    character(len=*), intent(in) :: j_value
    class(LOGGING), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LOGGING'
    this%f_name = ''
    
        this%f_name = j_value
        associate (jstaticref1 => LOGGING_jstatic_logging())
        jdiscardBoolean = jstaticref1%jm_add_1(j_value)
        end associate
  end function

  recursive function LOGGING_jm_contains_1(j_logType) result(jresult)
    class(LOGGING), target, optional :: j_logType
    logical :: jresult
        associate (jstaticref2 => LOGGING_jstatic_logging())
        jresult = jstaticref2%jm_contains_1(j_logType%jm_toString_0())
        end associate
        return
  end function

  recursive function LOGGING_jm_toString_0(this) result(jresult)
    class(LOGGING), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module LOGGING_m

