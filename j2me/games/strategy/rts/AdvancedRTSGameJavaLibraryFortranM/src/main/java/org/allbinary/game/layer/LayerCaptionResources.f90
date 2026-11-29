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
!   
! Generated Code Do Not Modify
! package org.allbinary.game.layer
module LayerCaptionResources_m
  use JR_m
  implicit none

  type, extends(JObject) :: LayerCaptionResources
    character(len=:), allocatable :: f_RESOURCE
  end type

  class(LayerCaptionResources), pointer, save :: LayerCaptionResources_jcell_instance => null()
  logical, save :: LayerCaptionResources_jset_instance = .false.

contains

  function LayerCaptionResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerCaptionResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerCaptionResources)
      jresult => object
    end select
  end function

  function LayerCaptionResources_jstatic_instance() result(jresult)
    class(LayerCaptionResources), pointer :: jresult
    if (.not. LayerCaptionResources_jset_instance) then
      LayerCaptionResources_jset_instance = .true.
      LayerCaptionResources_jcell_instance => LayerCaptionResources_jnew_0()
    end if
    jresult => LayerCaptionResources_jcell_instance
  end function

  subroutine LayerCaptionResources_jsetstatic_instance(jvalue)
    class(LayerCaptionResources), target, optional :: jvalue
    LayerCaptionResources_jset_instance = .true.
    if (present(jvalue)) then
      LayerCaptionResources_jcell_instance => jvalue
    else
      LayerCaptionResources_jcell_instance => null()
    end if
  end subroutine

  recursive function LayerCaptionResources_jnew_0() result(this)
    class(LayerCaptionResources), pointer :: this
    allocate(this)
    this%jclass = 'LayerCaptionResources'
    this%f_RESOURCE = ''
    this%f_RESOURCE = '/unit_message_bubbled_box.png'
        continue
  end function

  recursive function LayerCaptionResources_jm_getInstance_0() result(jresult)
    class(LayerCaptionResources), pointer :: jresult
        jresult => LayerCaptionResources_jstatic_instance()
        return
  end function
end module LayerCaptionResources_m

