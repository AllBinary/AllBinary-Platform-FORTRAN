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
! package org.allbinary.data.tree.dom
module DomNodeInterface_m
  use JR_m
  use Document_m
  use Node_m
  implicit none

  type, extends(JObject) :: DomNodeInterface
  contains
    procedure :: jm_toXmlNode_1 => DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function DomNodeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomNodeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomNodeInterface)
      jresult => object
    end select
  end function

  function DomNodeInterface_jnew_0() result(this)
    class(DomNodeInterface), pointer :: this
    allocate(this)
    this%jclass = 'DomNodeInterface'
  end function

  recursive function DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    error stop 'AbstractMethodError: DomNodeInterface.toXmlNode'
  end function
end module DomNodeInterface_m

