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
! package org.allbinary.logic.visual.transform
module TransformInterface_m
  use JR_m
  use DomDocumentMappingInterface_m
  use TransformDocumentInterface_m
  use CompositeTransformInfoInterface_m
  implicit none

  type, extends(DomDocumentMappingInterface) :: TransformInterface
  contains
    procedure :: jm_getTypeId_0 => TransformInterface_jm_getTypeId_0
    procedure :: jm_setTransformDocumentInterface_1 => TransformInterface_jm_setTransformDocumentInterface_1
    procedure :: jm_getTransformDocumentInterface_0 => TransformInterface_jm_getTransformDocumentInterface_0
    procedure :: jm_view_0 => TransformInterface_jm_view_0
  end type


contains

  function TransformInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInterface)
      jresult => object
    end select
  end function

  function TransformInterface_jnew_0() result(this)
    class(TransformInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformInterface'
  end function

  recursive function TransformInterface_jm_getTypeId_0(this) result(jresult)
    class(TransformInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: TransformInterface.getTypeId'
  end function

  recursive subroutine TransformInterface_jm_setTransformDocumentInterface_1(this, j_viewDocumentInterface)
    class(TransformInterface), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    error stop 'AbstractMethodError: TransformInterface.setTransformDocumentInterface'
  end subroutine

  recursive function TransformInterface_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(TransformInterface), target :: this
    class(TransformDocumentInterface), pointer :: jresult
    error stop 'AbstractMethodError: TransformInterface.getTransformDocumentInterface'
  end function

  recursive function TransformInterface_jm_view_0(this) result(jresult)
    class(TransformInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: TransformInterface.view'
  end function
end module TransformInterface_m

