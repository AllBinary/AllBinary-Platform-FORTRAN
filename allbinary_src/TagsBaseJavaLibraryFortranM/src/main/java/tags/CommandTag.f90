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
! package tags
module CommandTag_m
  use JR_m
  use CustomTagSupport_m
  use TagStrings_m
  implicit none

  type, extends(CustomTagSupport) :: CommandTag
    character(len=:), allocatable :: f_command
  contains
    procedure :: jm_setCommand_1 => CommandTag_jm_setCommand_1
    procedure :: jm_getCommand_0 => CommandTag_jm_getCommand_0
  end type


contains

  function CommandTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CommandTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CommandTag)
      jresult => object
    end select
  end function

  recursive function CommandTag_jnew_0() result(this)
    class(CommandTag), pointer :: this
    allocate(this)
    this%jclass = 'CommandTag'
    this%f_command = ''
    this%f_tagStrings => TagStrings_jm_getInstance_0()
    
        continue
  end function

  recursive subroutine CommandTag_jm_setCommand_1(this, j_command)
    class(CommandTag), target :: this
    character(len=*), intent(in) :: j_command
        this%f_command = j_command
  end subroutine

  recursive function CommandTag_jm_getCommand_0(this) result(jresult)
    class(CommandTag), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_command
        return
  end function
end module CommandTag_m

function CommandTag_jnew_0_jext() result(this)
  use CommandTag_m, only: JObject, CommandTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CommandTag_jnew_0()
end function

