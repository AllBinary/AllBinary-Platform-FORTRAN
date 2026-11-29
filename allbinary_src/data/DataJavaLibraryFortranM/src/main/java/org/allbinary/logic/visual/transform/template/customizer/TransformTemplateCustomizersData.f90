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
module TransformTemplateCustomizersData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformTemplateCustomizersData
  end type

  character(len=:), allocatable, save :: TransformTemplateCustomizersData_jcell_NAME
  logical, save :: TransformTemplateCustomizersData_jset_NAME = .false.

contains

  function TransformTemplateCustomizersData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTemplateCustomizersData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTemplateCustomizersData)
      jresult => object
    end select
  end function

  function TransformTemplateCustomizersData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TransformTemplateCustomizersData_jset_NAME) then
      TransformTemplateCustomizersData_jset_NAME = .true.
      TransformTemplateCustomizersData_jcell_NAME = 'TEMPLATE_CUSTOMIZERS_NAME'
    end if
    jresult = TransformTemplateCustomizersData_jcell_NAME
  end function

  subroutine TransformTemplateCustomizersData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TransformTemplateCustomizersData_jset_NAME = .true.
    TransformTemplateCustomizersData_jcell_NAME = jvalue
  end subroutine

  recursive function TransformTemplateCustomizersData_jnew_0() result(this)
    class(TransformTemplateCustomizersData), pointer :: this
    allocate(this)
    this%jclass = 'TransformTemplateCustomizersData'
        continue
  end function
end module TransformTemplateCustomizersData_m

