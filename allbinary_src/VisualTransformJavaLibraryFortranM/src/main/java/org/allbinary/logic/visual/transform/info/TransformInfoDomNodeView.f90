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
module TransformInfoDomNodeView_m
  use JR_m
  use DomNodeInterface_m
  use Attr_m
  use Document_m
  use NamedNodeMap_m
  use Node_m
  use TransformInfoDomNode_m
  use TransformInfoInterface_m
  use TransformInfoData_m
  implicit none

  type, extends(TransformInfoDomNode) :: TransformInfoDomNodeView
  contains
    procedure :: jm_toXmlNode_1 => TransformInfoDomNodeView_jm_toXmlNode_1
  end type

  ! TransformInfoDomNodeView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: TransformInfoDomNodeView_jas_DomNodeInterface
    class(TransformInfoDomNodeView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => TransformInfoDomNodeView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function TransformInfoDomNodeView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoDomNodeView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoDomNodeView)
      jresult => object
    class is (TransformInfoDomNodeView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function TransformInfoDomNodeView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(TransformInfoDomNodeView), target :: object
    class(TransformInfoDomNodeView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'TransformInfoDomNodeView'
    jresult%jtarget => object
  end function

  recursive function TransformInfoDomNodeView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TransformInfoDomNodeView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function TransformInfoDomNodeView_jnew_2(j_transformInfoInterface, j_mapping) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_mapping
    class(TransformInfoDomNodeView), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNodeView'
        continue ! super()
  end function

  recursive function TransformInfoDomNodeView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoDomNodeView), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNodeView'
        continue ! super()
  end function

  recursive function TransformInfoDomNodeView_jnew_2b(j_name, j_mappedName) result(this)
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_mappedName
    class(TransformInfoDomNodeView), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNodeView'
        continue ! super()
  end function

  recursive function TransformInfoDomNodeView_jnew_1b(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(TransformInfoDomNodeView), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoDomNodeView'
        continue ! super()
  end function

  recursive function TransformInfoDomNodeView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(TransformInfoDomNodeView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(TransformInfoData), pointer :: j_transformInfoData
    class(Node), pointer :: j_subViewNode
    class(Attr), pointer :: j_viewNameAttr
    class(NamedNodeMap), pointer :: j_componentNodeAttributes
    class(Attr), pointer :: j_mappedNameAttr
    class(TransformInfoInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_transformInfoData => TransformInfoData_jm_getInstance_0()
        j_subViewNode => j_document%jm_createElement_1(j_transformInfoData%f_NAME)
        j_viewNameAttr => j_document%jm_createAttribute_1(j_transformInfoData%f_NAME)
        jtemp1 => this%jm_getTransformInfoInterface_0()
        call j_viewNameAttr%jm_setValue_1(jtemp1%jm_getName_0())
        j_componentNodeAttributes => j_subViewNode%jm_getAttributes_0()
        call j_componentNodeAttributes%jm_setNamedItem_1(j_viewNameAttr)
        if (associated(this%jm_getMappedName_0())) then
            j_mappedNameAttr => j_document%jm_createAttribute_1(j_transformInfoData%f_MAPPED)
            call j_mappedNameAttr%jm_setValue_1(this%jm_getMappedName_0())
            call j_componentNodeAttributes%jm_setNamedItem_1(j_mappedNameAttr)
        end if
        jresult => j_subViewNode
        return
  end function
end module TransformInfoDomNodeView_m

