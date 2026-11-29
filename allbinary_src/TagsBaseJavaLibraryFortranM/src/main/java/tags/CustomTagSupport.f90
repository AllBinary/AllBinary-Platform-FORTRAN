! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package tags
module CustomTagSupport_m
  use JR_m
  use CommonStrings_m
  use TagStrings_m
  implicit none

  type, extends(TagSupport) :: CustomTagSupport
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TagStrings), pointer :: f_tagStrings => null()
  end type


contains

  function CustomTagSupport_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomTagSupport), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomTagSupport)
      jresult => object
    end select
  end function

  function CustomTagSupport_jnew_0() result(this)
    class(CustomTagSupport), pointer :: this
    allocate(this)
    this%jclass = 'CustomTagSupport'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_tagStrings => TagStrings_jm_getInstance_0()
  end function
end module CustomTagSupport_m

function CustomTagSupport_jnew_0_jext() result(this)
  use CustomTagSupport_m, only: JObject, CustomTagSupport_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CustomTagSupport_jnew_0()
end function

