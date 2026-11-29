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
module MyCanvasEvent_m
  use JR_m
  use EventObject_m
  use MyCanvasEventSource_m
  implicit none

  type, extends(EventObject) :: MyCanvasEvent
  contains
    procedure :: jm_getSource_0 => MyCanvasEvent_jm_getSource_0
    procedure :: jm_toString_0 => MyCanvasEvent_jm_toString_0
    procedure :: jm_getCommand_0 => MyCanvasEvent_jm_getCommand_0
    procedure :: jm_getTreeNode_0 => MyCanvasEvent_jm_getTreeNode_0
    procedure :: jm_getAngle_0 => MyCanvasEvent_jm_getAngle_0
  end type


contains

  function MyCanvasEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyCanvasEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyCanvasEvent)
      jresult => object
    end select
  end function

  recursive function MyCanvasEvent_jnew_1(j_source) result(this)
    class(JObject), target, optional :: j_source
    class(MyCanvasEvent), pointer :: this
    allocate(this)
    this%jclass = 'MyCanvasEvent'
        continue ! super()
  end function

  recursive function MyCanvasEvent_jm_getSource_0(this) result(jresult)
    class(MyCanvasEvent), target :: this
    class(JObject), pointer :: jresult
        jresult => this%EventObject%jm_getSource_0()
        return
  end function

  recursive function MyCanvasEvent_jm_toString_0(this) result(jresult)
    class(MyCanvasEvent), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%EventObject%jm_toString_0()
        return
  end function

  recursive function MyCanvasEvent_jm_getCommand_0(this) result(jresult)
    class(MyCanvasEvent), target :: this
    character(len=:), allocatable :: jresult
    class(MyCanvasEventSource), pointer :: j_myEventSource
        j_myEventSource => MyCanvasEventSource_jcast(this%jm_getSource_0())
        jresult = j_myEventSource%jm_getCommand_0()
        return
  end function

  recursive function MyCanvasEvent_jm_getTreeNode_0(this) result(jresult)
    class(MyCanvasEvent), target :: this
    class(MutableTreeNode), pointer :: jresult
    class(MyCanvasEventSource), pointer :: j_myEventSource
        j_myEventSource => MyCanvasEventSource_jcast(this%jm_getSource_0())
        jresult => j_myEventSource%jm_getTreeNode_0()
        return
  end function

  recursive function MyCanvasEvent_jm_getAngle_0(this) result(jresult)
    class(MyCanvasEvent), target :: this
    real(8) :: jresult
    class(MyCanvasEventSource), pointer :: j_myEventSource
        j_myEventSource => MyCanvasEventSource_jcast(this%jm_getSource_0())
        jresult = j_myEventSource%jm_getAngle_0()
        return
  end function
end module MyCanvasEvent_m

