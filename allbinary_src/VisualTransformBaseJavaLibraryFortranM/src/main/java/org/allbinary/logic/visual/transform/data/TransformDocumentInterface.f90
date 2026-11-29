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
! package org.allbinary.logic.visual.transform.data
module TransformDocumentInterface_m
  use JR_m
  use Document_m
  use Node_m
  implicit none

  type, extends(JObject) :: TransformDocumentInterface
  contains
    procedure :: jm_getBaseNode_0 => TransformDocumentInterface_jm_getBaseNode_0
    procedure :: jm_getDoc_0 => TransformDocumentInterface_jm_getDoc_0
  end type


contains

  function TransformDocumentInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformDocumentInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformDocumentInterface)
      jresult => object
    end select
  end function

  function TransformDocumentInterface_jnew_0() result(this)
    class(TransformDocumentInterface), pointer :: this
    allocate(this)
    this%jclass = 'TransformDocumentInterface'
  end function

  recursive function TransformDocumentInterface_jm_getBaseNode_0(this) result(jresult)
    class(TransformDocumentInterface), target :: this
    class(Node), pointer :: jresult
    error stop 'AbstractMethodError: TransformDocumentInterface.getBaseNode'
  end function

  recursive function TransformDocumentInterface_jm_getDoc_0(this) result(jresult)
    class(TransformDocumentInterface), target :: this
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: TransformDocumentInterface.getDoc'
  end function
end module TransformDocumentInterface_m

