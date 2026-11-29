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
! package org.allbinary.data.tree.dom.document
module DomDocumentQueueInterface_m
  use JR_m
  use DomDocumentMappingInterface_m
  implicit none

  type, extends(JObject) :: DomDocumentQueueInterface
  contains
    procedure :: jm_offer_1 => DomDocumentQueueInterface_jm_offer_1
    procedure :: jm_remove_0 => DomDocumentQueueInterface_jm_remove_0
  end type


contains

  function DomDocumentQueueInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomDocumentQueueInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomDocumentQueueInterface)
      jresult => object
    end select
  end function

  function DomDocumentQueueInterface_jnew_0() result(this)
    class(DomDocumentQueueInterface), pointer :: this
    allocate(this)
    this%jclass = 'DomDocumentQueueInterface'
  end function

  recursive function DomDocumentQueueInterface_jm_offer_1(this, j_domDocumentMappingInterface) result(jresult)
    class(DomDocumentQueueInterface), target :: this
    class(DomDocumentMappingInterface), target, optional :: j_domDocumentMappingInterface
    logical :: jresult
    error stop 'AbstractMethodError: DomDocumentQueueInterface.offer'
  end function

  recursive function DomDocumentQueueInterface_jm_remove_0(this) result(jresult)
    class(DomDocumentQueueInterface), target :: this
    class(DomDocumentMappingInterface), pointer :: jresult
    error stop 'AbstractMethodError: DomDocumentQueueInterface.remove'
  end function
end module DomDocumentQueueInterface_m

