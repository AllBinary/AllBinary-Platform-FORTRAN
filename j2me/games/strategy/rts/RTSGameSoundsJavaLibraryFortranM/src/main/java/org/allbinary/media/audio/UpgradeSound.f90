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
module UpgradeSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: UpgradeSound
  end type

  class(Sound), pointer, save :: UpgradeSound_jcell_soundInterface => null()
  logical, save :: UpgradeSound_jset_soundInterface = .false.

contains

  function UpgradeSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpgradeSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpgradeSound)
      jresult => object
    end select
  end function

  function UpgradeSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. UpgradeSound_jset_soundInterface) then
      UpgradeSound_jset_soundInterface = .true.
      UpgradeSound_jcell_soundInterface => UpgradeSound_jnew_0()
    end if
    jresult => UpgradeSound_jcell_soundInterface
  end function

  subroutine UpgradeSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    UpgradeSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      UpgradeSound_jcell_soundInterface => jvalue
    else
      UpgradeSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function UpgradeSound_jnew_0() result(this)
    class(UpgradeSound), pointer :: this
    allocate(this)
    this%jclass = 'UpgradeSound'
        continue ! super()
  end function

  recursive function UpgradeSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => UpgradeSound_jstatic_soundInterface()
        return
  end function
end module UpgradeSound_m

function UpgradeSound_jnew_0_jext() result(this)
  use UpgradeSound_m, only: JObject, UpgradeSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UpgradeSound_jnew_0()
end function

