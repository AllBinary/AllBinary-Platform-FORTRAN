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
! package views
module HttpComponentView_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use ServiceClientInformationInterfaceFactory_m
  use BasicTransformer_m
  use TransformInterface_m
  use TransformDocumentInterface_m
  use TransformHttpRequestDocumentFactory_m
  use TransformInfoHttpComposite_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(TransformInfoHttpComposite) :: HttpComponentView
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(BasicArrayList), pointer :: f_domNodeInterfaceVector => null()
    class(TransformDocumentInterface), pointer :: f_transformDocumentInterface => null()
    integer(4) :: f_NO_TYPE = 0
  contains
    procedure :: jm_getTypeId_0 => HttpComponentView_jm_getTypeId_0
    procedure :: jm_getTransformDocumentInterface_0 => HttpComponentView_jm_getTransformDocumentInterface_0
    procedure :: jm_setTransformDocumentInterface_1 => HttpComponentView_jm_setTransformDocumentInterface_1
    procedure :: jm_addDomNodeInterface_1 => HttpComponentView_jm_addDomNodeInterface_1
    procedure :: jm_toXmlDoc_0 => HttpComponentView_jm_toXmlDoc_0
    procedure :: jm_getDoc_0 => HttpComponentView_jm_getDoc_0
    procedure :: jm_view_0 => HttpComponentView_jm_view_0
    procedure :: jm_getTransformInfoInterface_0 => HttpComponentView_jm_getTransformInfoInterface_0
  end type

  ! HttpComponentView used as a TransformInterface
  type, extends(TransformInterface) :: HttpComponentView_jas_TransformInterface
    class(HttpComponentView), pointer :: jtarget => null()
  contains
    procedure :: jm_getTypeId_0 => HttpComponentView_jas_TransformInterface_jm_getTypeId_0
    procedure :: jm_getTransformDocumentInterface_0 => HttpComponentView_jas_TransformInterface_jm_getTransfo_7b7020c7
    procedure :: jm_setTransformDocumentInterface_1 => HttpComponentView_jas_TransformInterface_jm_setTransfo_765983d4
    procedure :: jm_view_0 => HttpComponentView_jas_TransformInterface_jm_view_0
  end type


contains

  function HttpComponentView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpComponentView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpComponentView)
      jresult => object
    class is (HttpComponentView_jas_TransformInterface)
      jresult => object%jtarget
    end select
  end function

  function HttpComponentView_jas_TransformInterface_jnew(object) result(jresult)
    class(HttpComponentView), target :: object
    class(HttpComponentView_jas_TransformInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'HttpComponentView'
    jresult%jtarget => object
  end function

  recursive function HttpComponentView_jas_TransformInterface_jm_getTypeId_0(this) result(jresult)
    class(HttpComponentView_jas_TransformInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getTypeId_0()
  end function

  recursive function HttpComponentView_jas_TransformInterface_jm_getTransfo_7b7020c7(this) result(jresult)
    class(HttpComponentView_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), pointer :: jresult
    jresult => this%jtarget%jm_getTransformDocumentInterface_0()
  end function

  recursive subroutine HttpComponentView_jas_TransformInterface_jm_setTransfo_765983d4(this, j_viewDocumentInterface)
    class(HttpComponentView_jas_TransformInterface), target :: this
    class(TransformDocumentInterface), target, optional :: j_viewDocumentInterface
    call this%jtarget%jm_setTransformDocumentInterface_1(j_viewDocumentInterface)
  end subroutine

  recursive function HttpComponentView_jas_TransformInterface_jm_view_0(this) result(jresult)
    class(HttpComponentView_jas_TransformInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_view_0()
  end function

  recursive function HttpComponentView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HttpComponentView), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HttpComponentView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_abeClientInformation => ServiceClientInformationInterfaceFactory_jm_getInstance_0()
    
    
    this%f_NO_TYPE = 0
        continue ! super()
        associate (jstatic_N71898 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N71898%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_domNodeInterfaceVector => BasicArrayListD_jnew_0()
        call this%jm_setTransformDocumentInterface_1(TransformHttpRequestDocumentFactory_jm_getInstance_2(this%jm_getPageContext_0(), this%jm_getWeblisketSession_0()))
  end function

  recursive function HttpComponentView_jm_getTypeId_0(this) result(jresult)
    class(HttpComponentView), target :: this
    integer(4) :: jresult
        jresult = this%f_NO_TYPE
        return
  end function

  recursive function HttpComponentView_jm_getTransformDocumentInterface_0(this) result(jresult)
    class(HttpComponentView), target :: this
    class(TransformDocumentInterface), pointer :: jresult
        jresult => this%f_transformDocumentInterface
        return
  end function

  recursive subroutine HttpComponentView_jm_setTransformDocumentInterface_1(this, j_transformDocumentInterface)
    class(HttpComponentView), target :: this
    class(TransformDocumentInterface), target, optional :: j_transformDocumentInterface
        this%f_transformDocumentInterface => j_transformDocumentInterface
  end subroutine

  recursive subroutine HttpComponentView_jm_addDomNodeInterface_1(this, j_domNodeInterface)
    class(HttpComponentView), target :: this
    class(DomNodeInterface), target, optional :: j_domNodeInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_domNodeInterfaceVector%jm_add_1(j_domNodeInterface)
  end subroutine

  recursive function HttpComponentView_jm_toXmlDoc_0(this) result(jresult)
    class(HttpComponentView), target :: this
    class(Document), pointer :: jresult
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_domNodeInterface
    integer(4) :: j_index
    class(Node), pointer :: jtemp2
    class(TransformDocumentInterface), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_size = this%f_domNodeInterfaceVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_domNodeInterface => DomNodeInterface_jcast(this%f_domNodeInterfaceVector%jm_get_1(j_index))
                jtemp2 => this%f_transformDocumentInterface%jm_getBaseNode_0()
                jdiscardRef => jtemp2%jm_appendChild_1(j_domNodeInterface%jm_toXmlNode_1(this%f_transformDocumentInterface%jm_getDoc_0()))
                j_index = j_index + 1
            end do
            jtemp3 => this%jm_getTransformDocumentInterface_0()
            jresult => jtemp3%jm_getDoc_0()
            return
  end function

  recursive function HttpComponentView_jm_getDoc_0(this) result(jresult)
    class(HttpComponentView), target :: this
    class(Document), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_node
    class(Node), pointer :: j_dataNode
    class(TransformInfoInterface), pointer :: jtemp5
    class(Document), pointer :: jtemp6
    class(TransformDocumentInterface), pointer :: jtemp7
    class(Node), pointer :: jtemp8
    class(TransformDocumentInterface), pointer :: jtemp9
    class(TransformDocumentInterface), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp5 => this%jm_getTransformInfoInterface_0()
        j_document => jtemp5%jm_getDataDocument_0()
        j_node => DomNodeHelper_jm_getFirstChildElement_1(j_document)
        if (associated(j_node)) then
            jtemp7 => this%jm_getTransformDocumentInterface_0()
            jtemp6 => jtemp7%jm_getDoc_0()
            j_dataNode => jtemp6%jm_importNode_2(j_node, .true.)
            if (associated(j_dataNode)) then
                jtemp9 => this%jm_getTransformDocumentInterface_0()
                jtemp8 => jtemp9%jm_getBaseNode_0()
                jdiscardRef => jtemp8%jm_appendChild_1(j_dataNode)
            end if
        end if
        jtemp10 => this%jm_getTransformDocumentInterface_0()
        jresult => jtemp10%jm_getDoc_0()
        return
  end function

  recursive function HttpComponentView_jm_view_0(this) result(jresult)
    class(HttpComponentView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(BasicTransformer), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jdiscardRef => this%jm_toXmlDoc_0()
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp11 => BasicTransformer_jnew_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            j_result = jtemp11%jm_translate_1(j_success)
            jresult = j_result
            return
  end function

  recursive function HttpComponentView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(HttpComponentView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%TransformInfoHttpComposite%jm_getTransformInfoInterface_0()
        return
  end function
end module HttpComponentView_m

