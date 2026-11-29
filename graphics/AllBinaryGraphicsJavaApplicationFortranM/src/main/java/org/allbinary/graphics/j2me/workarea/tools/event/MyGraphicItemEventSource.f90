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
module MyGraphicItemEventSource_m
  use JR_m
  implicit none

  type, extends(JObject) :: MyGraphicItemEventSource
    character(len=:), allocatable :: f_command
    class(MutableTreeNode), pointer :: f_treeNode => null()
    real(8) :: f_angle = 0.0d0
  contains
    procedure :: jm_getCommand_0 => MyGraphicItemEventSource_jm_getCommand_0
    procedure :: jm_getTreeNode_0 => MyGraphicItemEventSource_jm_getTreeNode_0
    procedure :: jm_getAngle_0 => MyGraphicItemEventSource_jm_getAngle_0
    procedure :: jm_setAngle_1 => MyGraphicItemEventSource_jm_setAngle_1
  end type


contains

  function MyGraphicItemEventSource_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MyGraphicItemEventSource), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MyGraphicItemEventSource)
      jresult => object
    end select
  end function

  recursive function MyGraphicItemEventSource_jnew_2(j_command, j_treeNode) result(this)
    character(len=*), intent(in) :: j_command
    class(MutableTreeNode), target, optional :: j_treeNode
    class(MyGraphicItemEventSource), pointer :: this
    allocate(this)
    this%jclass = 'MyGraphicItemEventSource'
    this%f_command = ''
    
    
    this%f_angle = 0.0d0
        this%f_command = j_command
        this%f_treeNode => j_treeNode
  end function

  recursive function MyGraphicItemEventSource_jnew_3(j_command, j_angle, j_treeNode) result(this)
    character(len=*), intent(in) :: j_command
    real(8), value :: j_angle
    class(MutableTreeNode), target, optional :: j_treeNode
    class(MyGraphicItemEventSource), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'MyGraphicItemEventSource'
    this%f_command = ''
    
    
    this%f_angle = 0.0d0
        this%f_command = j_command
        this%f_treeNode => j_treeNode
        call this%jm_setAngle_1(j_angle)
  end function

  recursive function MyGraphicItemEventSource_jm_getCommand_0(this) result(jresult)
    class(MyGraphicItemEventSource), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_command
        return
  end function

  recursive function MyGraphicItemEventSource_jm_getTreeNode_0(this) result(jresult)
    class(MyGraphicItemEventSource), target :: this
    class(MutableTreeNode), pointer :: jresult
        jresult => this%f_treeNode
        return
  end function

  recursive function MyGraphicItemEventSource_jm_getAngle_0(this) result(jresult)
    class(MyGraphicItemEventSource), target :: this
    real(8) :: jresult
        jresult = this%f_angle
        return
  end function

  recursive subroutine MyGraphicItemEventSource_jm_setAngle_1(this, j_angle)
    class(MyGraphicItemEventSource), target :: this
    real(8), value :: j_angle
        this%f_angle = j_angle
  end subroutine
end module MyGraphicItemEventSource_m

