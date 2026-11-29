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
module SelectBuildingSound_m
  use JR_m
  use CompositeSound_m
  use Sound_m
  implicit none

  type, extends(CompositeSound) :: SelectBuildingSound
  end type

  class(Sound), pointer, save :: SelectBuildingSound_jcell_soundInterface => null()
  logical, save :: SelectBuildingSound_jset_soundInterface = .false.

contains

  function SelectBuildingSound_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectBuildingSound), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectBuildingSound)
      jresult => object
    end select
  end function

  function SelectBuildingSound_jstatic_soundInterface() result(jresult)
    class(Sound), pointer :: jresult
    if (.not. SelectBuildingSound_jset_soundInterface) then
      SelectBuildingSound_jset_soundInterface = .true.
      SelectBuildingSound_jcell_soundInterface => SelectBuildingSound_jnew_0()
    end if
    jresult => SelectBuildingSound_jcell_soundInterface
  end function

  subroutine SelectBuildingSound_jsetstatic_soundInterface(jvalue)
    class(Sound), target, optional :: jvalue
    SelectBuildingSound_jset_soundInterface = .true.
    if (present(jvalue)) then
      SelectBuildingSound_jcell_soundInterface => jvalue
    else
      SelectBuildingSound_jcell_soundInterface => null()
    end if
  end subroutine

  recursive function SelectBuildingSound_jnew_0() result(this)
    class(SelectBuildingSound), pointer :: this
    allocate(this)
    this%jclass = 'SelectBuildingSound'
        continue ! super()
  end function

  recursive function SelectBuildingSound_jm_getInstance_0() result(jresult)
    class(Sound), pointer :: jresult
        jresult => SelectBuildingSound_jstatic_soundInterface()
        return
  end function
end module SelectBuildingSound_m

function SelectBuildingSound_jnew_0_jext() result(this)
  use SelectBuildingSound_m, only: JObject, SelectBuildingSound_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SelectBuildingSound_jnew_0()
end function

