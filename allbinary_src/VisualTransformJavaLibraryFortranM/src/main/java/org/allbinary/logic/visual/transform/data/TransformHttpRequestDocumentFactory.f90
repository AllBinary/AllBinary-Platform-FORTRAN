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
module TransformHttpRequestDocumentFactory_m
  use JR_m
  use WeblisketSession_m
  use TransformHttpRequestDocument_m
  use TransformDocumentInterface_m
  implicit none

  type, extends(JObject) :: TransformHttpRequestDocumentFactory
  end type


contains

  function TransformHttpRequestDocumentFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformHttpRequestDocumentFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformHttpRequestDocumentFactory)
      jresult => object
    end select
  end function

  recursive function TransformHttpRequestDocumentFactory_jnew_0() result(this)
    class(TransformHttpRequestDocumentFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformHttpRequestDocumentFactory'
        continue
  end function

  recursive function TransformHttpRequestDocumentFactory_jm_getInstance_2(j_pageContext, j_weblisketSession) result(jresult)
    class(PageContext), target, optional :: j_pageContext
    class(WeblisketSession), target, optional :: j_weblisketSession
    class(TransformDocumentInterface), pointer :: jresult
        jresult => TransformDocumentInterface_jcast(TransformHttpRequestDocument_jnew_2(j_pageContext, j_weblisketSession))
        return
  end function
end module TransformHttpRequestDocumentFactory_m

