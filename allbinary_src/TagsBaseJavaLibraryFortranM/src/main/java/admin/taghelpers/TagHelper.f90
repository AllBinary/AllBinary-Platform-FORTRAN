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
! package admin.taghelpers
module TagHelper_m
  use JR_m
  use CommonStrings_m
  use TagHelperInterface_m
  implicit none

  type, extends(TagHelperInterface) :: TagHelper
    class(CommonStrings), pointer :: f_commonStrings => null()
  end type


contains

  function TagHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TagHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TagHelper)
      jresult => object
    end select
  end function

  function TagHelper_jnew_0() result(this)
    class(TagHelper), pointer :: this
    allocate(this)
    this%jclass = 'TagHelper'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function
end module TagHelper_m

