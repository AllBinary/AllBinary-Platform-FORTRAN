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
! package org.allbinary.graphics.j2me.workarea.canvas.event
module MyCanvasEventService_m
  use JR_m
  use EventListener_m
  use MyCanvasEventListener_m
  use MyCanvasEvent_m
  use String_m
  implicit none

  type, extends(JObject) :: MyCanvasEventService
  end type

  class(EventListenerList), pointer, save :: MyCanvasEventService_jcell_listenerList => null()
  logical, save :: MyCanvasEventService_jset_listenerList = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_DELETE
  logical, save :: MyCanvasEventService_jset_DELETE = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_DUPLICATE
  logical, save :: MyCanvasEventService_jset_DUPLICATE = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_SELECT
  logical, save :: MyCanvasEventService_jset_SELECT = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_ROTATE
  logical, save :: MyCanvasEventService_jset_ROTATE = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_EXPLODE
  logical, save :: MyCanvasEventService_jset_EXPLODE = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_AUTOEXPLODE
  logical, save :: MyCanvasEventService_jset_AUTOEXPLODE = .false.
  character(len=:), allocatable, save :: MyCanvasEventService_jcell_CENTER
  logical, save :: MyCanvasEventService_jset_CENTER = .false.

contains

  function MyCanvasEventService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyCanvasEventService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyCanvasEventService)
      jresult => object
    end select
  end function

  function MyCanvasEventService_jstatic_listenerList() result(jresult)
    class(EventListenerList), pointer :: jresult
    if (.not. MyCanvasEventService_jset_listenerList) then
      MyCanvasEventService_jset_listenerList = .true.
      MyCanvasEventService_jcell_listenerList => EventListenerList_jnew_0()
    end if
    jresult => MyCanvasEventService_jcell_listenerList
  end function

  subroutine MyCanvasEventService_jsetstatic_listenerList(jvalue)
    class(EventListenerList), target, optional :: jvalue
    MyCanvasEventService_jset_listenerList = .true.
    if (present(jvalue)) then
      MyCanvasEventService_jcell_listenerList => jvalue
    else
      MyCanvasEventService_jcell_listenerList => null()
    end if
  end subroutine

  function MyCanvasEventService_jstatic_DELETE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_DELETE) then
      MyCanvasEventService_jset_DELETE = .true.
      MyCanvasEventService_jcell_DELETE = 'delete'
    end if
    jresult = MyCanvasEventService_jcell_DELETE
  end function

  subroutine MyCanvasEventService_jsetstatic_DELETE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_DELETE = .true.
    MyCanvasEventService_jcell_DELETE = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_DUPLICATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_DUPLICATE) then
      MyCanvasEventService_jset_DUPLICATE = .true.
      MyCanvasEventService_jcell_DUPLICATE = 'duplicate'
    end if
    jresult = MyCanvasEventService_jcell_DUPLICATE
  end function

  subroutine MyCanvasEventService_jsetstatic_DUPLICATE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_DUPLICATE = .true.
    MyCanvasEventService_jcell_DUPLICATE = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_SELECT) then
      MyCanvasEventService_jset_SELECT = .true.
      MyCanvasEventService_jcell_SELECT = 'select'
    end if
    jresult = MyCanvasEventService_jcell_SELECT
  end function

  subroutine MyCanvasEventService_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_SELECT = .true.
    MyCanvasEventService_jcell_SELECT = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_ROTATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_ROTATE) then
      MyCanvasEventService_jset_ROTATE = .true.
      MyCanvasEventService_jcell_ROTATE = 'rotate'
    end if
    jresult = MyCanvasEventService_jcell_ROTATE
  end function

  subroutine MyCanvasEventService_jsetstatic_ROTATE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_ROTATE = .true.
    MyCanvasEventService_jcell_ROTATE = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_EXPLODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_EXPLODE) then
      MyCanvasEventService_jset_EXPLODE = .true.
      MyCanvasEventService_jcell_EXPLODE = 'explode'
    end if
    jresult = MyCanvasEventService_jcell_EXPLODE
  end function

  subroutine MyCanvasEventService_jsetstatic_EXPLODE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_EXPLODE = .true.
    MyCanvasEventService_jcell_EXPLODE = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_AUTOEXPLODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_AUTOEXPLODE) then
      MyCanvasEventService_jset_AUTOEXPLODE = .true.
      MyCanvasEventService_jcell_AUTOEXPLODE = 'autoExplode'
    end if
    jresult = MyCanvasEventService_jcell_AUTOEXPLODE
  end function

  subroutine MyCanvasEventService_jsetstatic_AUTOEXPLODE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_AUTOEXPLODE = .true.
    MyCanvasEventService_jcell_AUTOEXPLODE = jvalue
  end subroutine

  function MyCanvasEventService_jstatic_CENTER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyCanvasEventService_jset_CENTER) then
      MyCanvasEventService_jset_CENTER = .true.
      MyCanvasEventService_jcell_CENTER = 'center'
    end if
    jresult = MyCanvasEventService_jcell_CENTER
  end function

  subroutine MyCanvasEventService_jsetstatic_CENTER(jvalue)
    character(len=*), intent(in) :: jvalue
    MyCanvasEventService_jset_CENTER = .true.
    MyCanvasEventService_jcell_CENTER = jvalue
  end subroutine

  recursive function MyCanvasEventService_jnew_0() result(this)
    class(MyCanvasEventService), pointer :: this
    allocate(this)
    this%jclass = 'MyCanvasEventService'
        continue
  end function

  recursive subroutine MyCanvasEventService_jm_addListener_1(j_listener)
    class(MyCanvasEventListener), target, optional :: j_listener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => MyCanvasEventService_jstatic_listenerList())
        jdiscardBoolean = jstaticref1%jm_add_2(Class_jcast(Class_jcast(JR_className(j_listener))), EventListener_jcast(j_listener))
        end associate
  end subroutine

  recursive subroutine MyCanvasEventService_jm_removeListener_1(j_listener)
    class(MyCanvasEventListener), target, optional :: j_listener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref2 => MyCanvasEventService_jstatic_listenerList())
        jdiscardRef => jstaticref2%jm_remove_2(Class_jcast(Class_jcast(JR_className(j_listener))), EventListener_jcast(j_listener))
        end associate
  end subroutine

  recursive subroutine MyCanvasEventService_jm_fire_1(j_evt)
    class(MyCanvasEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_listeners(:)
    integer(4) :: j_i
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N67253 => MyCanvasEventService_jstatic_listenerList())
        j_listeners = jstatic_N67253%jm_getListenerList_0()
        end associate
        j_i = 0
        do while ((j_i < size(j_listeners, 1)))
            if (JR_same(j_listeners((j_i) + 1)%v, JR_className(j_listeners(((j_i + 1)) + 1)%v))) then
                jtemp1 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, MyCanvasEventService_jstatic_DELETE()) == 0)) then
                    associate (jstatic_N68217 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N68217%jm_delete_1(j_evt)
                    end associate
                else
                    jtemp2 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, MyCanvasEventService_jstatic_DUPLICATE()) == 0)) then
                    associate (jstatic_N68141 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N68141%jm_duplicate_1(j_evt)
                    end associate
                else
                    jtemp3 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, MyCanvasEventService_jstatic_SELECT()) == 0)) then
                    associate (jstatic_N68065 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N68065%jm_select_1(j_evt)
                    end associate
                else
                    jtemp4 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, MyCanvasEventService_jstatic_ROTATE()) == 0)) then
                    associate (jstatic_N67989 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67989%jm_rotate_1(j_evt)
                    end associate
                else
                    jtemp5 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, MyCanvasEventService_jstatic_EXPLODE()) == 0)) then
                    associate (jstatic_N67913 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67913%jm_explode_1(j_evt)
                    end associate
                else
                    jtemp6 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, MyCanvasEventService_jstatic_AUTOEXPLODE()) == 0)) then
                    associate (jstatic_N67837 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67837%jm_autoExplode_1(j_evt)
                    end associate
                else
                    jtemp7 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp7, MyCanvasEventService_jstatic_CENTER()) == 0)) then
                    associate (jstatic_N67761 => MyCanvasEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67761%jm_center_1(j_evt)
                    end associate
                end if
                end if
                end if
                end if
                end if
                end if
                end if
            end if
            j_i = (j_i + 2)
        end do
  end subroutine
end module MyCanvasEventService_m

