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
module RootTransformInfoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: RootTransformInfoData
  end type

  character(len=:), allocatable, save :: RootTransformInfoData_jcell_NAME
  logical, save :: RootTransformInfoData_jset_NAME = .false.

contains

  function RootTransformInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootTransformInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootTransformInfoData)
      jresult => object
    end select
  end function

  function RootTransformInfoData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RootTransformInfoData_jset_NAME) then
      RootTransformInfoData_jset_NAME = .true.
      RootTransformInfoData_jcell_NAME = 'ROOT_TRANSFORM_INFO_NAME'
    end if
    jresult = RootTransformInfoData_jcell_NAME
  end function

  subroutine RootTransformInfoData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    RootTransformInfoData_jset_NAME = .true.
    RootTransformInfoData_jcell_NAME = jvalue
  end subroutine

  recursive function RootTransformInfoData_jnew_0() result(this)
    class(RootTransformInfoData), pointer :: this
    allocate(this)
    this%jclass = 'RootTransformInfoData'
        continue
  end function
end module RootTransformInfoData_m

