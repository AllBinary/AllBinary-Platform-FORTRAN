! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.media.audio
module WorkSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: WorkSound
  end type

  class(Sound), pointer, save :: WorkSound_jcell_soundInterface => null()
  logical, save :: WorkSound_jset_soundInterface = .false.

contains

  function WorkSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkSound)
      jresult => object
    end select
  end function

  function WorkSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. WorkSound_jset_soundInterface) then
      WorkSound_jset_soundInterface = .true.
      WorkSound_jcell_soundInterface => WorkSound_jnew_0()
    end if
    jresult => WorkSound_jcell_soundInterface
  end function

  subroutine WorkSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    WorkSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      WorkSound_jcell_soundInterface => jvalue
    else
      WorkSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function WorkSound_jnew_0() result(this)
    class(WorkSound), pointer :: this
    allocate(this)
    this%jclass = 'WorkSound'
        continue ! super()
  end function

  recursive function WorkSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => WorkSound_jstatic_soundInterface()
        return
  end function
end module WorkSound_m

function WorkSound_jnew_0_jext() result(this)
  use WorkSound_m, only: JObject, WorkSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => WorkSound_jnew_0()
end function

