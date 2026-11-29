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
! package views.admin.workflow
module WorkFlowView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use WorkFlowInterface_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpStoreComponentView) :: WorkFlowView
    class(WorkFlowInterface), pointer :: f_workFlowInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => WorkFlowView_jm_toXmlNode_1
    procedure :: jm_addDomNodeInterfaces_0 => WorkFlowView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => WorkFlowView_jm_view_0
  end type

  ! WorkFlowView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: WorkFlowView_jas_DomNodeInterface
    class(WorkFlowView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => WorkFlowView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function WorkFlowView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowView)
      jresult => object
    class is (WorkFlowView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function WorkFlowView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(WorkFlowView), target :: object
    class(WorkFlowView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'WorkFlowView'
    jresult%jtarget => object
  end function

  recursive function WorkFlowView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(WorkFlowView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function WorkFlowView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(WorkFlowView), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive function WorkFlowView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(WorkFlowView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => null()
            return
  end function

  recursive subroutine WorkFlowView_jm_addDomNodeInterfaces_0(this)
    class(WorkFlowView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this))
  end subroutine

  recursive function WorkFlowView_jm_view_0(this) result(jresult)
    class(WorkFlowView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function
end module WorkFlowView_m

