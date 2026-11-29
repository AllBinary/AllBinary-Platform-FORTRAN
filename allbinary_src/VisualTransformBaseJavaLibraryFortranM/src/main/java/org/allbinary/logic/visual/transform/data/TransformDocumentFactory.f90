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
module TransformDocumentFactory_m
  use JR_m
  use TransformDocument_m
  use TransformDocumentInterface_m
  implicit none

  type, extends(JObject) :: TransformDocumentFactory
  end type


contains

  function TransformDocumentFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformDocumentFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformDocumentFactory)
      jresult => object
    end select
  end function

  recursive function TransformDocumentFactory_jnew_0() result(this)
    class(TransformDocumentFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformDocumentFactory'
        continue
  end function

  recursive function TransformDocumentFactory_jm_getInstance_0() result(jresult)
    class(TransformDocumentInterface), pointer :: jresult
        jresult => TransformDocumentInterface_jcast(TransformDocument_jnew_0())
        return
  end function
end module TransformDocumentFactory_m

