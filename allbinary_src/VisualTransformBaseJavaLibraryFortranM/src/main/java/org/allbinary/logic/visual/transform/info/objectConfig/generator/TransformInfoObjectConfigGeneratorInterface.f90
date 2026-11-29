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
! package org.allbinary.logic.visual.transform.info.objectConfig.generator
module TransformInfoObjectConfigGeneratorInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectConfigGeneratorInterface
  contains
    procedure :: jm_process_1 => TransformInfoObjectConfigGeneratorInterface_jm_process_1
  end type


contains

  function TransformInfoObjectConfigGeneratorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigGeneratorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigGeneratorInterface)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigGeneratorInterface_jnew_0() result(this)
    class(TransformInfoObjectConfigGeneratorInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigGeneratorInterface'
  end function

  recursive function TransformInfoObjectConfigGeneratorInterface_jm_process_1(this, j_input) result(jresult)
    class(TransformInfoObjectConfigGeneratorInterface), target :: this
    character(len=*), intent(in) :: j_input
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInfoObjectConfigGeneratorInterface.process'
  end function
end module TransformInfoObjectConfigGeneratorInterface_m

