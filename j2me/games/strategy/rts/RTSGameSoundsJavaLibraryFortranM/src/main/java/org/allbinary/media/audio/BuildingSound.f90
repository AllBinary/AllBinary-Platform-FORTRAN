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
module BuildingSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: BuildingSound
  end type

  class(Sound), pointer, save :: BuildingSound_jcell_soundInterface => null()
  logical, save :: BuildingSound_jset_soundInterface = .false.

contains

  function BuildingSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BuildingSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BuildingSound)
      jresult => object
    end select
  end function

  function BuildingSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. BuildingSound_jset_soundInterface) then
      BuildingSound_jset_soundInterface = .true.
      BuildingSound_jcell_soundInterface => BuildingSound_jnew_0()
    end if
    jresult => BuildingSound_jcell_soundInterface
  end function

  subroutine BuildingSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    BuildingSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      BuildingSound_jcell_soundInterface => jvalue
    else
      BuildingSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function BuildingSound_jnew_0() result(this)
    class(BuildingSound), pointer :: this
    allocate(this)
    this%jclass = 'BuildingSound'
        continue ! super()
  end function

  recursive function BuildingSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => BuildingSound_jstatic_soundInterface()
        return
  end function
end module BuildingSound_m

function BuildingSound_jnew_0_jext() result(this)
  use BuildingSound_m, only: JObject, BuildingSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BuildingSound_jnew_0()
end function

