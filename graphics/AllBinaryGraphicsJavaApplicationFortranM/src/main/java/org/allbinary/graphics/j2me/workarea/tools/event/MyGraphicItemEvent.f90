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
module MyGraphicItemEvent_m
  use JR_m
  use EventObject_m
  use MyGraphicItemEventSource_m
  implicit none

  type, extends(EventObject) :: MyGraphicItemEvent
  contains
    procedure :: jm_getSource_0 => MyGraphicItemEvent_jm_getSource_0
    procedure :: jm_toString_0 => MyGraphicItemEvent_jm_toString_0
    procedure :: jm_getCommand_0 => MyGraphicItemEvent_jm_getCommand_0
    procedure :: jm_getTreeNode_0 => MyGraphicItemEvent_jm_getTreeNode_0
    procedure :: jm_getAngle_0 => MyGraphicItemEvent_jm_getAngle_0
  end type


contains

  function MyGraphicItemEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyGraphicItemEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyGraphicItemEvent)
      jresult => object
    end select
  end function

  recursive function MyGraphicItemEvent_jnew_1(j_source) result(this)
    class(JObject), target, optional :: j_source
    class(MyGraphicItemEvent), pointer :: this
    allocate(this)
    this%jclass = 'MyGraphicItemEvent'
        continue ! super()
  end function

  recursive function MyGraphicItemEvent_jm_getSource_0(this) result(jresult)
    class(MyGraphicItemEvent), target :: this
    class(JObject), pointer :: jresult
        jresult => this%EventObject%jm_getSource_0()
        return
  end function

  recursive function MyGraphicItemEvent_jm_toString_0(this) result(jresult)
    class(MyGraphicItemEvent), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%EventObject%jm_toString_0()
        return
  end function

  recursive function MyGraphicItemEvent_jm_getCommand_0(this) result(jresult)
    class(MyGraphicItemEvent), target :: this
    character(len=:), allocatable :: jresult
    class(MyGraphicItemEventSource), pointer :: j_myEventSource
        j_myEventSource => MyGraphicItemEventSource_jcast(this%jm_getSource_0())
        jresult = j_myEventSource%jm_getCommand_0()
        return
  end function

  recursive function MyGraphicItemEvent_jm_getTreeNode_0(this) result(jresult)
    class(MyGraphicItemEvent), target :: this
    class(MutableTreeNode), pointer :: jresult
    class(MyGraphicItemEventSource), pointer :: j_myEventSource
        j_myEventSource => MyGraphicItemEventSource_jcast(this%jm_getSource_0())
        jresult => j_myEventSource%jm_getTreeNode_0()
        return
  end function

  recursive function MyGraphicItemEvent_jm_getAngle_0(this) result(jresult)
    class(MyGraphicItemEvent), target :: this
    real(8) :: jresult
    class(MyGraphicItemEventSource), pointer :: j_myEventSource
        j_myEventSource => MyGraphicItemEventSource_jcast(this%jm_getSource_0())
        jresult = j_myEventSource%jm_getAngle_0()
        return
  end function
end module MyGraphicItemEvent_m

