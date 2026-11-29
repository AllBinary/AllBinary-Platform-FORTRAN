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
! package org.allbinary.logic.visual.transform.template.customizer
module TransformTemplateCustomizerData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformTemplateCustomizerData
  end type

  character(len=:), allocatable, save :: TransformTemplateCustomizerData_jcell_NAME
  logical, save :: TransformTemplateCustomizerData_jset_NAME = .false.

contains

  function TransformTemplateCustomizerData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTemplateCustomizerData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTemplateCustomizerData)
      jresult => object
    end select
  end function

  function TransformTemplateCustomizerData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformTemplateCustomizerData_jset_NAME) then
      TransformTemplateCustomizerData_jset_NAME = .true.
      TransformTemplateCustomizerData_jcell_NAME = 'TEMPLATE_CUSTOMIZER_NAME'
    end if
    jresult = TransformTemplateCustomizerData_jcell_NAME
  end function

  subroutine TransformTemplateCustomizerData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformTemplateCustomizerData_jset_NAME = .true.
    TransformTemplateCustomizerData_jcell_NAME = jvalue
  end subroutine

  recursive function TransformTemplateCustomizerData_jnew_0() result(this)
    class(TransformTemplateCustomizerData), pointer :: this
    allocate(this)
    this%jclass = 'TransformTemplateCustomizerData'
        continue
  end function
end module TransformTemplateCustomizerData_m

