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
! package org.allbinary.logic.visual.transform.info
module CustomizerTransformInfoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: CustomizerTransformInfoData
  end type

  character(len=:), allocatable, save :: CustomizerTransformInfoData_jcell_NAME
  logical, save :: CustomizerTransformInfoData_jset_NAME = .false.

contains

  function CustomizerTransformInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomizerTransformInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomizerTransformInfoData)
      jresult => object
    end select
  end function

  function CustomizerTransformInfoData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. CustomizerTransformInfoData_jset_NAME) then
      CustomizerTransformInfoData_jset_NAME = .true.
      CustomizerTransformInfoData_jcell_NAME = 'CUSTOMIZER_TRANSFORM_INFO_NAME'
    end if
    jresult = CustomizerTransformInfoData_jcell_NAME
  end function

  subroutine CustomizerTransformInfoData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    CustomizerTransformInfoData_jset_NAME = .true.
    CustomizerTransformInfoData_jcell_NAME = jvalue
  end subroutine

  recursive function CustomizerTransformInfoData_jnew_0() result(this)
    class(CustomizerTransformInfoData), pointer :: this
    allocate(this)
    this%jclass = 'CustomizerTransformInfoData'
        continue
  end function
end module CustomizerTransformInfoData_m

