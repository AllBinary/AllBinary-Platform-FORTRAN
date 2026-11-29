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
module DowngradeSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: DowngradeSound
  end type

  class(Sound), pointer, save :: DowngradeSound_jcell_soundInterface => null()
  logical, save :: DowngradeSound_jset_soundInterface = .false.

contains

  function DowngradeSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DowngradeSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DowngradeSound)
      jresult => object
    end select
  end function

  function DowngradeSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. DowngradeSound_jset_soundInterface) then
      DowngradeSound_jset_soundInterface = .true.
      DowngradeSound_jcell_soundInterface => DowngradeSound_jnew_0()
    end if
    jresult => DowngradeSound_jcell_soundInterface
  end function

  subroutine DowngradeSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    DowngradeSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      DowngradeSound_jcell_soundInterface => jvalue
    else
      DowngradeSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function DowngradeSound_jnew_0() result(this)
    class(DowngradeSound), pointer :: this
    allocate(this)
    this%jclass = 'DowngradeSound'
        continue ! super()
  end function

  recursive function DowngradeSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => DowngradeSound_jstatic_soundInterface()
        return
  end function
end module DowngradeSound_m

function DowngradeSound_jnew_0_jext() result(this)
  use DowngradeSound_m, only: JObject, DowngradeSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DowngradeSound_jnew_0()
end function

