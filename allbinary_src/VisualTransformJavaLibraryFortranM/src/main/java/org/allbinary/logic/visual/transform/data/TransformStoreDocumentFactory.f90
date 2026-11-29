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
module TransformStoreDocumentFactory_m
  use JR_m
  use WeblisketSession_m
  use SearchRequest_m
  use TransformStoreDocument_m
  use TransformDocumentInterface_m
  implicit none

  type, extends(JObject) :: TransformStoreDocumentFactory
  end type


contains

  function TransformStoreDocumentFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformStoreDocumentFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformStoreDocumentFactory)
      jresult => object
    end select
  end function

  recursive function TransformStoreDocumentFactory_jnew_0() result(this)
    class(TransformStoreDocumentFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformStoreDocumentFactory'
        continue
  end function

  recursive function TransformStoreDocumentFactory_jm_getInstance_2(j_pageContext, j_weblisketSession) result(jresult)
    class(PageContext), target, optional :: j_pageContext
    class(WeblisketSession), target, optional :: j_weblisketSession
    class(TransformDocumentInterface), pointer :: jresult
        jresult => TransformDocumentInterface_jcast(TransformStoreDocument_jnew_2(j_pageContext, j_weblisketSession))
        return
  end function

  recursive function TransformStoreDocumentFactory_jm_getInstance_1(j_searchRequest) result(jresult)
    class(SearchRequest), target, optional :: j_searchRequest
    class(TransformDocumentInterface), pointer :: jresult
        jresult => TransformDocumentInterface_jcast(TransformStoreDocument_jnew_1(j_searchRequest))
        return
  end function
end module TransformStoreDocumentFactory_m

