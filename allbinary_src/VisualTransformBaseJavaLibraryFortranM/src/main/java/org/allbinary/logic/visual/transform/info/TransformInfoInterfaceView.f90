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
! package org.allbinary.logic.visual.transform.info
module TransformInfoInterfaceView_m
  use JR_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use TransformInfoInterface_m
  use TransformInfoData_m
  implicit none

  type, extends(DomNodeInterface) :: TransformInfoInterfaceView
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => TransformInfoInterfaceView_jm_toXmlNode_1
  end type


contains

  function TransformInfoInterfaceView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoInterfaceView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoInterfaceView)
      jresult => object
    end select
  end function

  recursive function TransformInfoInterfaceView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoInterfaceView), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoInterfaceView'
    
        this%f_transformInfoInterface => j_transformInfoInterface
  end function

  recursive function TransformInfoInterfaceView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TransformInfoInterfaceView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(TransformInfoData), pointer :: jtemp1
        jtemp1 => TransformInfoData_jm_getInstance_0()
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, this%f_transformInfoInterface%jm_toHashMap_0())
        return
  end function
end module TransformInfoInterfaceView_m

