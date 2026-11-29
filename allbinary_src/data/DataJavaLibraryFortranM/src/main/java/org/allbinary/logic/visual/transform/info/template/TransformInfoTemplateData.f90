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
! package org.allbinary.logic.visual.transform.info.template
module TransformInfoTemplateData_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfoTemplateData
    character(len=:), allocatable :: f_UNCRYPTED_EXTENSION
    character(len=:), allocatable :: f_ENCRYPTED_EXTENSION
  end type

  class(TransformInfoTemplateData), pointer, save :: TransformInfoTemplateData_jcell_instance => null()
  logical, save :: TransformInfoTemplateData_jset_instance = .false.

contains

  function TransformInfoTemplateData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoTemplateData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoTemplateData)
      jresult => object
    end select
  end function

  function TransformInfoTemplateData_jstatic_instance() result(jresult)
    class(TransformInfoTemplateData), pointer :: jresult
    if (.not. TransformInfoTemplateData_jset_instance) then
      TransformInfoTemplateData_jset_instance = .true.
      TransformInfoTemplateData_jcell_instance => TransformInfoTemplateData_jnew_0()
    end if
    jresult => TransformInfoTemplateData_jcell_instance
  end function

  subroutine TransformInfoTemplateData_jsetstatic_instance(jvalue)
    class(TransformInfoTemplateData), target, optional :: jvalue
    TransformInfoTemplateData_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoTemplateData_jcell_instance => jvalue
    else
      TransformInfoTemplateData_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoTemplateData_jnew_0() result(this)
    class(TransformInfoTemplateData), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoTemplateData'
    this%f_UNCRYPTED_EXTENSION = ''
    this%f_ENCRYPTED_EXTENSION = ''
    this%f_UNCRYPTED_EXTENSION = 'xsl'
    this%f_ENCRYPTED_EXTENSION = 'abv'
        continue
  end function

  recursive function TransformInfoTemplateData_jm_getInstance_0() result(jresult)
    class(TransformInfoTemplateData), pointer :: jresult
        jresult => TransformInfoTemplateData_jstatic_instance()
        return
  end function
end module TransformInfoTemplateData_m

