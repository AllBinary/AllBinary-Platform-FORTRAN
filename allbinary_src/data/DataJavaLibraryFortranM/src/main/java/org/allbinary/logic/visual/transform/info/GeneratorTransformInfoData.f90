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
module GeneratorTransformInfoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GeneratorTransformInfoData
  end type

  character(len=:), allocatable, save :: GeneratorTransformInfoData_jcell_NAME
  logical, save :: GeneratorTransformInfoData_jset_NAME = .false.

contains

  function GeneratorTransformInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeneratorTransformInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeneratorTransformInfoData)
      jresult => object
    end select
  end function

  function GeneratorTransformInfoData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GeneratorTransformInfoData_jset_NAME) then
      GeneratorTransformInfoData_jset_NAME = .true.
      GeneratorTransformInfoData_jcell_NAME = 'GENERATOR_TRANSFORM_INFO_NAME'
    end if
    jresult = GeneratorTransformInfoData_jcell_NAME
  end function

  subroutine GeneratorTransformInfoData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GeneratorTransformInfoData_jset_NAME = .true.
    GeneratorTransformInfoData_jcell_NAME = jvalue
  end subroutine

  recursive function GeneratorTransformInfoData_jnew_0() result(this)
    class(GeneratorTransformInfoData), pointer :: this
    allocate(this)
    this%jclass = 'GeneratorTransformInfoData'
        continue
  end function
end module GeneratorTransformInfoData_m

