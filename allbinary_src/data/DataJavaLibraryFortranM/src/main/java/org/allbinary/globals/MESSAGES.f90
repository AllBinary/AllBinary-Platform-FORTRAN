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
! package org.allbinary.globals
module MESSAGES_m
  use JR_m
  implicit none

  type, extends(JObject) :: MESSAGES
  end type

  character(len=:), allocatable, save :: MESSAGES_jcell_CONTACTADMIN
  logical, save :: MESSAGES_jset_CONTACTADMIN = .false.

contains

  function MESSAGES_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MESSAGES), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MESSAGES)
      jresult => object
    end select
  end function

  function MESSAGES_jstatic_CONTACTADMIN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. MESSAGES_jset_CONTACTADMIN) then
      MESSAGES_jset_CONTACTADMIN = .true.
      MESSAGES_jcell_CONTACTADMIN = 'Please contact the administrator.'
    end if
    jresult = MESSAGES_jcell_CONTACTADMIN
  end function

  subroutine MESSAGES_jsetstatic_CONTACTADMIN(jvalue)
    character(len=*), intent(in) :: jvalue
    MESSAGES_jset_CONTACTADMIN = .true.
    MESSAGES_jcell_CONTACTADMIN = jvalue
  end subroutine

  recursive function MESSAGES_jnew_0() result(this)
    class(MESSAGES), pointer :: this
    allocate(this)
    this%jclass = 'MESSAGES'
        continue
  end function
end module MESSAGES_m

