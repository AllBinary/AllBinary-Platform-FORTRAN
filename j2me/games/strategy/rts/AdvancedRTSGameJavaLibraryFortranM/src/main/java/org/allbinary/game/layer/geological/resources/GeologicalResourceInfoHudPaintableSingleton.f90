! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.geological.resources
module GeologicalResourceInfoHudPaintableSingleton_m
  use JR_m
  use GeologicalResourceInfoHudPaintable_m
  implicit none

  type, extends(JObject) :: GeologicalResourceInfoHudPaintableSingleton
  end type

  class(GeologicalResourceInfoHudPaintable), pointer, save :: GeologicalResourceInfoHudPaintableSingleton_jcell_instance => null()
  logical, save :: GeologicalResourceInfoHudPaintableSingleton_jset_instance = .false.

contains

  function GeologicalResourceInfoHudPaintableSingleton_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalResourceInfoHudPaintableSingleton), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalResourceInfoHudPaintableSingleton)
      jresult => object
    end select
  end function

  function GeologicalResourceInfoHudPaintableSingleton_jstatic_instance() result(jresult)
    class(GeologicalResourceInfoHudPaintable), pointer :: jresult
    if (.not. GeologicalResourceInfoHudPaintableSingleton_jset_instance) then
      GeologicalResourceInfoHudPaintableSingleton_jset_instance = .true.
      GeologicalResourceInfoHudPaintableSingleton_jcell_instance => GeologicalResourceInfoHudPaintable_jnew_0()
    end if
    jresult => GeologicalResourceInfoHudPaintableSingleton_jcell_instance
  end function

  subroutine GeologicalResourceInfoHudPaintableSingleton_jsetstatic_instance(jvalue)
    class(GeologicalResourceInfoHudPaintable), target, optional :: jvalue
    GeologicalResourceInfoHudPaintableSingleton_jset_instance = .true.
    if (present(jvalue)) then
      GeologicalResourceInfoHudPaintableSingleton_jcell_instance => jvalue
    else
      GeologicalResourceInfoHudPaintableSingleton_jcell_instance => null()
    end if
  end subroutine

  function GeologicalResourceInfoHudPaintableSingleton_jnew_0() result(this)
    class(GeologicalResourceInfoHudPaintableSingleton), pointer :: this
    allocate(this)
    this%jclass = 'GeologicalResourceInfoHudPaintableSingleton'
  end function

  recursive function GeologicalResourceInfoHudPaintableSingleton_jm_getInstance_0() result(jresult)
    class(GeologicalResourceInfoHudPaintable), pointer :: jresult
        jresult => GeologicalResourceInfoHudPaintableSingleton_jstatic_instance()
        return
  end function
end module GeologicalResourceInfoHudPaintableSingleton_m

