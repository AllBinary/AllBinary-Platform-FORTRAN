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
! package org.allbinary.content
module CommandUriAction_m
  use JR_m
  use Command_m
  use Intent_m
  use Uri_m
  use ResourceUtil_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use ABHashtable_m
  implicit none

  type, extends(JObject) :: CommandUriAction
    class(LogUtil), pointer :: f_logUtil => null()
    class(ABHashtable), pointer :: f_hashtable => null()
  contains
    procedure :: jm_add_2 => CommandUriAction_jm_add_2
    procedure :: jm_process_1 => CommandUriAction_jm_process_1
    procedure :: jm_getIntent_1 => CommandUriAction_jm_getIntent_1
  end type

  class(CommandUriAction), pointer, save :: CommandUriAction_jcell_instance => null()
  logical, save :: CommandUriAction_jset_instance = .false.

contains

  function CommandUriAction_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CommandUriAction), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CommandUriAction)
      jresult => object
    end select
  end function

  function CommandUriAction_jstatic_instance() result(jresult)
    class(CommandUriAction), pointer :: jresult
    if (.not. CommandUriAction_jset_instance) then
      CommandUriAction_jset_instance = .true.
      CommandUriAction_jcell_instance => CommandUriAction_jnew_0()
    end if
    jresult => CommandUriAction_jcell_instance
  end function

  subroutine CommandUriAction_jsetstatic_instance(jvalue)
    class(CommandUriAction), target, optional :: jvalue
    CommandUriAction_jset_instance = .true.
    if (present(jvalue)) then
      CommandUriAction_jcell_instance => jvalue
    else
      CommandUriAction_jcell_instance => null()
    end if
  end subroutine

  function CommandUriAction_jnew_0() result(this)
    class(CommandUriAction), pointer :: this
    class(StdUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'CommandUriAction'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    jtemp1 => StdUtil_jm_getInstance_0()
    this%f_hashtable => jtemp1%jm_createHashtable_0()
  end function

  recursive function CommandUriAction_jm_getInstance_0() result(jresult)
    class(CommandUriAction), pointer :: jresult
        jresult => CommandUriAction_jstatic_instance()
        return
  end function

  recursive subroutine CommandUriAction_jm_add_2(this, j_command, j_url)
    class(CommandUriAction), target :: this
    class(Command), target, optional :: j_command
    character(len=*), intent(in) :: j_url
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashtable%jm_put_2(j_command, j_url)
  end subroutine

  recursive subroutine CommandUriAction_jm_process_1(this, j_command)
    class(CommandUriAction), target :: this
    class(Command), target, optional :: j_command
    class(Intent), pointer :: j_intent
    class(CommonStrings), pointer :: j_commonStrings
    class(Context), pointer :: jtemp2
    class(ResourceUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_intent => this%jm_getIntent_1(j_command)
            jtemp3 => ResourceUtil_jm_getInstance_0()
            jtemp2 => jtemp3%jm_getContext_0()
            call jtemp2%jm_startActivity_1(j_intent)
  end subroutine

  recursive function CommandUriAction_jm_getIntent_1(this, j_command) result(jresult)
    class(CommandUriAction), target :: this
    class(Command), target, optional :: j_command
    class(Intent), pointer :: jresult
    character(len=:), allocatable :: j_url
    class(Uri), pointer :: j_uri
    class(Intent), pointer :: j_intent
        j_url = JR_toString(this%f_hashtable%jm_get_1(j_command))
        j_uri => Uri_jm_parse_1(j_url)
        j_intent => Intent_jnew_2(Intent_jstatic_ACTION_VIEW(), j_uri)
        jresult => j_intent
        return
  end function
end module CommandUriAction_m

