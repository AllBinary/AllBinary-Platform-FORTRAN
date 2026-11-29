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
! package org.allbinary.media.graphics.geography.map.drop
module NullDropCellPositionGenerator_m
  use JR_m
  use BaseDropCellPositionGenerator_m
  implicit none

  type, extends(BaseDropCellPositionGenerator) :: NullDropCellPositionGenerator
  end type

  class(NullDropCellPositionGenerator), pointer, save :: NullDropCellPositionGenerator_jcell_instance => null()
  logical, save :: NullDropCellPositionGenerator_jset_instance = .false.

contains

  function NullDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullDropCellPositionGenerator)
      jresult => object
    end select
  end function

  function NullDropCellPositionGenerator_jstatic_instance() result(jresult)
    class(NullDropCellPositionGenerator), pointer :: jresult
    if (.not. NullDropCellPositionGenerator_jset_instance) then
      NullDropCellPositionGenerator_jset_instance = .true.
      NullDropCellPositionGenerator_jcell_instance => NullDropCellPositionGenerator_jnew_0()
    end if
    jresult => NullDropCellPositionGenerator_jcell_instance
  end function

  subroutine NullDropCellPositionGenerator_jsetstatic_instance(jvalue)
    class(NullDropCellPositionGenerator), target, optional :: jvalue
    NullDropCellPositionGenerator_jset_instance = .true.
    if (present(jvalue)) then
      NullDropCellPositionGenerator_jcell_instance => jvalue
    else
      NullDropCellPositionGenerator_jcell_instance => null()
    end if
  end subroutine

  function NullDropCellPositionGenerator_jnew_0() result(this)
    class(NullDropCellPositionGenerator), pointer :: this
    allocate(this)
    this%jclass = 'NullDropCellPositionGenerator'
  end function

  recursive function NullDropCellPositionGenerator_jm_getInstance_0() result(jresult)
    class(NullDropCellPositionGenerator), pointer :: jresult
        jresult => NullDropCellPositionGenerator_jstatic_instance()
        return
  end function
end module NullDropCellPositionGenerator_m

function NullDropCellPositionGenerator_jnew_0_jext() result(this)
  use NullDropCellPositionGenerator_m, only: JObject, NullDropCellPositionGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NullDropCellPositionGenerator_jnew_0()
end function

