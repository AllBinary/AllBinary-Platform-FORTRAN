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
! package org.allbinary.data.tree.dom.document.mapping
module DomDocumentMappingInterface_m
  use JR_m
  use Document_m
  implicit none

  type, extends(JObject) :: DomDocumentMappingInterface
  contains
    procedure :: jm_toXmlDoc_0 => DomDocumentMappingInterface_jm_toXmlDoc_0
  end type


contains

  function DomDocumentMappingInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomDocumentMappingInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomDocumentMappingInterface)
      jresult => object
    end select
  end function

  function DomDocumentMappingInterface_jnew_0() result(this)
    class(DomDocumentMappingInterface), pointer :: this
    allocate(this)
    this%jclass = 'DomDocumentMappingInterface'
  end function

  recursive function DomDocumentMappingInterface_jm_toXmlDoc_0(this) result(jresult)
    class(DomDocumentMappingInterface), target :: this
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: DomDocumentMappingInterface.toXmlDoc'
  end function
end module DomDocumentMappingInterface_m

