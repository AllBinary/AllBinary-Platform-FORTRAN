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
! package org.allbinary.input.automation.actions.script
module ProfileActionScriptItem_m
  use JR_m
  use ActionEvent_m
  use ActionListener_m
  use LogUtil_m
  use CommonStrings_m
  use Node_m
  use Long_m
  use ProfileActionScriptItemInterface_m
  use JPopupMenu_m
  use JMenuItem_m
  implicit none

  type, extends(DefaultMutableTreeNode) :: ProfileActionScriptItem
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(JPopupMenu), pointer :: f_jPopupMenu => null()
  contains
    procedure :: jm_init_0 => ProfileActionScriptItem_jm_init_0
    procedure :: jm_process_1 => ProfileActionScriptItem_jm_process_1
    procedure :: jm_getJPopupMenu_0 => ProfileActionScriptItem_jm_getJPopupMenu_0
    procedure :: jm_showDialog_0 => ProfileActionScriptItem_jm_showDialog_0
    procedure :: jm_actionPerformed_1 => ProfileActionScriptItem_jm_actionPerformed_1
    procedure :: jm_setJPopupMenu_1 => ProfileActionScriptItem_jm_setJPopupMenu_1
  end type

  ! ProfileActionScriptItem used as a ProfileActionScriptItemInterface
  type, extends(ProfileActionScriptItemInterface) :: ProfileActionScriptItem_jas_ProfileActionScriptItemInterface
    class(ProfileActionScriptItem), pointer :: jtarget => null()
  contains
    procedure :: jm_process_1 => ProfileActionScriptItem_jas_ProfileActionScriptItemInt_541c2963
  end type

  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_EDIT
  logical, save :: ProfileActionScriptItem_jset_EDIT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_DELETE
  logical, save :: ProfileActionScriptItem_jset_DELETE = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_CONDITION
  logical, save :: ProfileActionScriptItem_jset_NEW_CONDITION = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_INPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_INPUT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_OUTPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_OUTPUT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_COLOR_AT
  logical, save :: ProfileActionScriptItem_jset_NEW_COLOR_AT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_TIME_INTERVAL
  logical, save :: ProfileActionScriptItem_jset_NEW_TIME_INTERVAL = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_ALWAYS
  logical, save :: ProfileActionScriptItem_jset_NEW_ALWAYS = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_KEY_INPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_KEY_INPUT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_MOUSE_INPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_MOUSE_INPUT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_JOYSTICK_INPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_JOYSTICK_INPUT = .false.
  character(len=:), allocatable, save :: ProfileActionScriptItem_jcell_NEW_IMAGE_OUTPUT
  logical, save :: ProfileActionScriptItem_jset_NEW_IMAGE_OUTPUT = .false.

contains

  function ProfileActionScriptItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptItem)
      jresult => object
    class is (ProfileActionScriptItem_jas_ProfileActionScriptItemInterface)
      jresult => object%jtarget
    end select
  end function

  function ProfileActionScriptItem_jas_ProfileActionScriptItemInt_5d6505f4(object) result(jresult)
    class(ProfileActionScriptItem), target :: object
    class(ProfileActionScriptItem_jas_ProfileActionScriptItemInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ProfileActionScriptItem'
    jresult%jtarget => object
  end function

  recursive subroutine ProfileActionScriptItem_jas_ProfileActionScriptItemInt_541c2963(this, j_frame)
    class(ProfileActionScriptItem_jas_ProfileActionScriptItemInterface), target :: this
    integer(8), value :: j_frame
    call this%jtarget%jm_process_1(j_frame)
  end subroutine

  function ProfileActionScriptItem_jstatic_EDIT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_EDIT) then
      ProfileActionScriptItem_jset_EDIT = .true.
      ProfileActionScriptItem_jcell_EDIT = 'Edit'
    end if
    jresult = ProfileActionScriptItem_jcell_EDIT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_EDIT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_EDIT = .true.
    ProfileActionScriptItem_jcell_EDIT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_DELETE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_DELETE) then
      ProfileActionScriptItem_jset_DELETE = .true.
      ProfileActionScriptItem_jcell_DELETE = 'Delete'
    end if
    jresult = ProfileActionScriptItem_jcell_DELETE
  end function

  subroutine ProfileActionScriptItem_jsetstatic_DELETE(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_DELETE = .true.
    ProfileActionScriptItem_jcell_DELETE = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_CONDITION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_CONDITION) then
      ProfileActionScriptItem_jset_NEW_CONDITION = .true.
      ProfileActionScriptItem_jcell_NEW_CONDITION = 'New Condition'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_CONDITION
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_CONDITION(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_CONDITION = .true.
    ProfileActionScriptItem_jcell_NEW_CONDITION = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_INPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_INPUT) then
      ProfileActionScriptItem_jset_NEW_INPUT = .true.
      ProfileActionScriptItem_jcell_NEW_INPUT = 'New Input'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_INPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_INPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_INPUT = .true.
    ProfileActionScriptItem_jcell_NEW_INPUT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_OUTPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_OUTPUT) then
      ProfileActionScriptItem_jset_NEW_OUTPUT = .true.
      ProfileActionScriptItem_jcell_NEW_OUTPUT = 'New Output'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_OUTPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_OUTPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_OUTPUT = .true.
    ProfileActionScriptItem_jcell_NEW_OUTPUT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_COLOR_AT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_COLOR_AT) then
      ProfileActionScriptItem_jset_NEW_COLOR_AT = .true.
      ProfileActionScriptItem_jcell_NEW_COLOR_AT = 'Color At'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_COLOR_AT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_COLOR_AT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_COLOR_AT = .true.
    ProfileActionScriptItem_jcell_NEW_COLOR_AT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_TIME_INTERVAL() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_TIME_INTERVAL) then
      ProfileActionScriptItem_jset_NEW_TIME_INTERVAL = .true.
      ProfileActionScriptItem_jcell_NEW_TIME_INTERVAL = 'Time Interval'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_TIME_INTERVAL
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_TIME_INTERVAL(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_TIME_INTERVAL = .true.
    ProfileActionScriptItem_jcell_NEW_TIME_INTERVAL = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_ALWAYS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_ALWAYS) then
      ProfileActionScriptItem_jset_NEW_ALWAYS = .true.
      ProfileActionScriptItem_jcell_NEW_ALWAYS = 'Always On/Off'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_ALWAYS
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_ALWAYS(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_ALWAYS = .true.
    ProfileActionScriptItem_jcell_NEW_ALWAYS = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_KEY_INPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_KEY_INPUT) then
      ProfileActionScriptItem_jset_NEW_KEY_INPUT = .true.
      ProfileActionScriptItem_jcell_NEW_KEY_INPUT = 'Key'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_KEY_INPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_KEY_INPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_KEY_INPUT = .true.
    ProfileActionScriptItem_jcell_NEW_KEY_INPUT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_MOUSE_INPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_MOUSE_INPUT) then
      ProfileActionScriptItem_jset_NEW_MOUSE_INPUT = .true.
      ProfileActionScriptItem_jcell_NEW_MOUSE_INPUT = 'Mouse'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_MOUSE_INPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_MOUSE_INPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_MOUSE_INPUT = .true.
    ProfileActionScriptItem_jcell_NEW_MOUSE_INPUT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_JOYSTICK_INPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_JOYSTICK_INPUT) then
      ProfileActionScriptItem_jset_NEW_JOYSTICK_INPUT = .true.
      ProfileActionScriptItem_jcell_NEW_JOYSTICK_INPUT = 'Joystick'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_JOYSTICK_INPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_JOYSTICK_INPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_JOYSTICK_INPUT = .true.
    ProfileActionScriptItem_jcell_NEW_JOYSTICK_INPUT = jvalue
  end subroutine

  function ProfileActionScriptItem_jstatic_NEW_IMAGE_OUTPUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ProfileActionScriptItem_jset_NEW_IMAGE_OUTPUT) then
      ProfileActionScriptItem_jset_NEW_IMAGE_OUTPUT = .true.
      ProfileActionScriptItem_jcell_NEW_IMAGE_OUTPUT = 'Image'
    end if
    jresult = ProfileActionScriptItem_jcell_NEW_IMAGE_OUTPUT
  end function

  subroutine ProfileActionScriptItem_jsetstatic_NEW_IMAGE_OUTPUT(jvalue)
    character(len=*), intent(in) :: jvalue
    ProfileActionScriptItem_jset_NEW_IMAGE_OUTPUT = .true.
    ProfileActionScriptItem_jcell_NEW_IMAGE_OUTPUT = jvalue
  end subroutine

  recursive function ProfileActionScriptItem_jnew_2(j_label, j_node) result(this)
    character(len=*), intent(in) :: j_label
    class(Node), target, optional :: j_node
    class(ProfileActionScriptItem), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ProfileActionScriptItem'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        continue ! super()
        call this%jm_init_0()
        call this%f_logUtil%jm_putF_3(('Label: ' // j_label), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive function ProfileActionScriptItem_jnew_1(j_label) result(this)
    character(len=*), intent(in) :: j_label
    class(ProfileActionScriptItem), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ProfileActionScriptItem'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        continue ! super()
        call this%jm_init_0()
        call this%f_logUtil%jm_putF_3(('Label: ' // j_label), this, this%f_commonStrings%f_CONSTRUCTOR)
  end function

  recursive subroutine ProfileActionScriptItem_jm_init_0(this)
    class(ProfileActionScriptItem), target :: this
    class(JMenuItem), pointer :: j_jMenuItemEdit
    class(JMenuItem), pointer :: j_jMenuItemDelete
    class(JPopupMenu), pointer :: jtemp1
    class(JPopupMenu), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setJPopupMenu_1(JPopupMenu_jnew_0())
        j_jMenuItemEdit => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_EDIT())
        j_jMenuItemDelete => JMenuItem_jnew_1(ProfileActionScriptItem_jstatic_DELETE())
        call j_jMenuItemEdit%jm_addActionListener_1(this)
        call j_jMenuItemDelete%jm_addActionListener_1(this)
        jtemp1 => this%jm_getJPopupMenu_0()
        jdiscardBoolean = jtemp1%jm_add_1(j_jMenuItemEdit)
        jtemp2 => this%jm_getJPopupMenu_0()
        jdiscardBoolean = jtemp2%jm_add_1(j_jMenuItemDelete)
  end subroutine

  recursive subroutine ProfileActionScriptItem_jm_process_1(this, j_frame)
    class(ProfileActionScriptItem), target :: this
    integer(8), value :: j_frame
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function ProfileActionScriptItem_jm_getJPopupMenu_0(this) result(jresult)
    class(ProfileActionScriptItem), target :: this
    class(JPopupMenu), pointer :: jresult
        jresult => this%f_jPopupMenu
        return
  end function

  recursive subroutine ProfileActionScriptItem_jm_showDialog_0(this)
    class(ProfileActionScriptItem), target :: this
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine ProfileActionScriptItem_jm_actionPerformed_1(this, j_actionEvent)
    class(ProfileActionScriptItem), target :: this
    class(ActionEvent), target, optional :: j_actionEvent
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => j_actionEvent%jm_getActionCommand_0()
        if ((jtemp3%jm_compareTo_1(ProfileActionScriptItem_jstatic_EDIT()) == 0)) then
            call this%jm_showDialog_0()
        end if
  end subroutine

  recursive subroutine ProfileActionScriptItem_jm_setJPopupMenu_1(this, j_jPopupMenu)
    class(ProfileActionScriptItem), target :: this
    class(JPopupMenu), target, optional :: j_jPopupMenu
        this%f_jPopupMenu => j_jPopupMenu
  end subroutine
end module ProfileActionScriptItem_m

function ProfileActionScriptItem_jnew_1_jext(p1) result(this)
  use ProfileActionScriptItem_m, only: JObject, ProfileActionScriptItem_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => ProfileActionScriptItem_jnew_1(p1)
end function

