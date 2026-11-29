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
module AttackSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: AttackSound
  end type

  class(Sound), pointer, save :: AttackSound_jcell_soundInterface => null()
  logical, save :: AttackSound_jset_soundInterface = .false.

contains

  function AttackSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AttackSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AttackSound)
      jresult => object
    end select
  end function

  function AttackSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. AttackSound_jset_soundInterface) then
      AttackSound_jset_soundInterface = .true.
      AttackSound_jcell_soundInterface => AttackSound_jnew_0()
    end if
    jresult => AttackSound_jcell_soundInterface
  end function

  subroutine AttackSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    AttackSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      AttackSound_jcell_soundInterface => jvalue
    else
      AttackSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function AttackSound_jnew_0() result(this)
    class(AttackSound), pointer :: this
    allocate(this)
    this%jclass = 'AttackSound'
        continue ! super()
  end function

  recursive function AttackSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => AttackSound_jstatic_soundInterface()
        return
  end function
end module AttackSound_m

function AttackSound_jnew_0_jext() result(this)
  use AttackSound_m, only: JObject, AttackSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AttackSound_jnew_0()
end function

