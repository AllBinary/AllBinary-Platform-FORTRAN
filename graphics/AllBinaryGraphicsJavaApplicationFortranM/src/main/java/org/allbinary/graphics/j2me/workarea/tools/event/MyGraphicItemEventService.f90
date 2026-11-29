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
! package org.allbinary.graphics.j2me.workarea.tools.event
module MyGraphicItemEventService_m
  use JR_m
  use EventListener_m
  use MyGraphicItemEventListener_m
  use MyGraphicItemEvent_m
  use String_m
  implicit none

  type, extends(JObject) :: MyGraphicItemEventService
  end type

  class(EventListenerList), pointer, save :: MyGraphicItemEventService_jcell_listenerList => null()
  logical, save :: MyGraphicItemEventService_jset_listenerList = .false.
  character(len=:), allocatable, save :: MyGraphicItemEventService_jcell_DELETE
  logical, save :: MyGraphicItemEventService_jset_DELETE = .false.
  character(len=:), allocatable, save :: MyGraphicItemEventService_jcell_DESELECT
  logical, save :: MyGraphicItemEventService_jset_DESELECT = .false.
  character(len=:), allocatable, save :: MyGraphicItemEventService_jcell_SELECT
  logical, save :: MyGraphicItemEventService_jset_SELECT = .false.
  character(len=:), allocatable, save :: MyGraphicItemEventService_jcell_DUPLICATE
  logical, save :: MyGraphicItemEventService_jset_DUPLICATE = .false.
  character(len=:), allocatable, save :: MyGraphicItemEventService_jcell_ROTATE
  logical, save :: MyGraphicItemEventService_jset_ROTATE = .false.

contains

  function MyGraphicItemEventService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyGraphicItemEventService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyGraphicItemEventService)
      jresult => object
    end select
  end function

  function MyGraphicItemEventService_jstatic_listenerList() result(jresult)
    class(EventListenerList), pointer :: jresult
    if (.not. MyGraphicItemEventService_jset_listenerList) then
      MyGraphicItemEventService_jset_listenerList = .true.
      MyGraphicItemEventService_jcell_listenerList => EventListenerList_jnew_0()
    end if
    jresult => MyGraphicItemEventService_jcell_listenerList
  end function

  subroutine MyGraphicItemEventService_jsetstatic_listenerList(jvalue)
    class(EventListenerList), target, optional :: jvalue
    MyGraphicItemEventService_jset_listenerList = .true.
    if (present(jvalue)) then
      MyGraphicItemEventService_jcell_listenerList => jvalue
    else
      MyGraphicItemEventService_jcell_listenerList => null()
    end if
  end subroutine

  function MyGraphicItemEventService_jstatic_DELETE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyGraphicItemEventService_jset_DELETE) then
      MyGraphicItemEventService_jset_DELETE = .true.
      MyGraphicItemEventService_jcell_DELETE = 'delete'
    end if
    jresult = MyGraphicItemEventService_jcell_DELETE
  end function

  subroutine MyGraphicItemEventService_jsetstatic_DELETE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyGraphicItemEventService_jset_DELETE = .true.
    MyGraphicItemEventService_jcell_DELETE = jvalue
  end subroutine

  function MyGraphicItemEventService_jstatic_DESELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyGraphicItemEventService_jset_DESELECT) then
      MyGraphicItemEventService_jset_DESELECT = .true.
      MyGraphicItemEventService_jcell_DESELECT = 'deselect'
    end if
    jresult = MyGraphicItemEventService_jcell_DESELECT
  end function

  subroutine MyGraphicItemEventService_jsetstatic_DESELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    MyGraphicItemEventService_jset_DESELECT = .true.
    MyGraphicItemEventService_jcell_DESELECT = jvalue
  end subroutine

  function MyGraphicItemEventService_jstatic_SELECT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyGraphicItemEventService_jset_SELECT) then
      MyGraphicItemEventService_jset_SELECT = .true.
      MyGraphicItemEventService_jcell_SELECT = 'select'
    end if
    jresult = MyGraphicItemEventService_jcell_SELECT
  end function

  subroutine MyGraphicItemEventService_jsetstatic_SELECT(jvalue)
    character(len=*), intent(in) :: jvalue
    MyGraphicItemEventService_jset_SELECT = .true.
    MyGraphicItemEventService_jcell_SELECT = jvalue
  end subroutine

  function MyGraphicItemEventService_jstatic_DUPLICATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyGraphicItemEventService_jset_DUPLICATE) then
      MyGraphicItemEventService_jset_DUPLICATE = .true.
      MyGraphicItemEventService_jcell_DUPLICATE = 'duplicate'
    end if
    jresult = MyGraphicItemEventService_jcell_DUPLICATE
  end function

  subroutine MyGraphicItemEventService_jsetstatic_DUPLICATE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyGraphicItemEventService_jset_DUPLICATE = .true.
    MyGraphicItemEventService_jcell_DUPLICATE = jvalue
  end subroutine

  function MyGraphicItemEventService_jstatic_ROTATE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MyGraphicItemEventService_jset_ROTATE) then
      MyGraphicItemEventService_jset_ROTATE = .true.
      MyGraphicItemEventService_jcell_ROTATE = 'rotate'
    end if
    jresult = MyGraphicItemEventService_jcell_ROTATE
  end function

  subroutine MyGraphicItemEventService_jsetstatic_ROTATE(jvalue)
    character(len=*), intent(in) :: jvalue
    MyGraphicItemEventService_jset_ROTATE = .true.
    MyGraphicItemEventService_jcell_ROTATE = jvalue
  end subroutine

  recursive function MyGraphicItemEventService_jnew_0() result(this)
    class(MyGraphicItemEventService), pointer :: this
    allocate(this)
    this%jclass = 'MyGraphicItemEventService'
        continue
  end function

  recursive subroutine MyGraphicItemEventService_jm_addListener_1(j_listener)
    class(MyGraphicItemEventListener), target, optional :: j_listener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref1 => MyGraphicItemEventService_jstatic_listenerList())
        jdiscardBoolean = jstaticref1%jm_add_2(Class_jcast(Class_jcast(JR_className(j_listener))), EventListener_jcast(j_listener))
        end associate
  end subroutine

  recursive subroutine MyGraphicItemEventService_jm_removeListener_1(j_listener)
    class(MyGraphicItemEventListener), target, optional :: j_listener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstaticref2 => MyGraphicItemEventService_jstatic_listenerList())
        jdiscardRef => jstaticref2%jm_remove_2(Class_jcast(Class_jcast(JR_className(j_listener))), EventListener_jcast(j_listener))
        end associate
  end subroutine

  recursive subroutine MyGraphicItemEventService_jm_fire_1(j_evt)
    class(MyGraphicItemEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_listeners(:)
    integer(4) :: j_i
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N67163 => MyGraphicItemEventService_jstatic_listenerList())
        j_listeners = jstatic_N67163%jm_getListenerList_0()
        end associate
        j_i = 0
        do while ((j_i < size(j_listeners, 1)))
            if (JR_same(j_listeners((j_i) + 1)%v, JR_className(j_listeners(((j_i + 1)) + 1)%v))) then
                jtemp1 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, MyGraphicItemEventService_jstatic_SELECT()) == 0)) then
                    associate (jstatic_N67865 => MyGraphicItemEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67865%jm_highlight_1(j_evt)
                    end associate
                else
                    jtemp2 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, MyGraphicItemEventService_jstatic_DESELECT()) == 0)) then
                    associate (jstatic_N67789 => MyGraphicItemEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67789%jm_deselect_1(j_evt)
                    end associate
                else
                    jtemp3 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, MyGraphicItemEventService_jstatic_DELETE()) == 0)) then
                    associate (jstatic_N67713 => MyGraphicItemEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67713%jm_delete_1(j_evt)
                    end associate
                else
                    jtemp4 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, MyGraphicItemEventService_jstatic_DUPLICATE()) == 0)) then
                    associate (jstatic_N67637 => MyGraphicItemEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67637%jm_duplicate_1(j_evt)
                    end associate
                else
                    jtemp5 = j_evt%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, MyGraphicItemEventService_jstatic_ROTATE()) == 0)) then
                    associate (jstatic_N67561 => MyGraphicItemEventListener_jcast(j_listeners(((j_i + 1)) + 1)%v))
                    call jstatic_N67561%jm_rotate_1(j_evt)
                    end associate
                end if
                end if
                end if
                end if
                end if
            end if
            j_i = (j_i + 2)
        end do
  end subroutine
end module MyGraphicItemEventService_m

