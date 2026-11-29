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
! package views.business.context.modules.storefront.customizer.includes.globals
module GlobalsView_m
  use JR_m
  use DomNodeInterface_m
  use LogUtil_m
  use TransformInfoInterface_m
  use GlobalsValidation_m
  use Document_m
  use Node_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: GlobalsView
    class(GlobalsValidation), pointer :: f_globalsValidation => null()
  contains
    procedure :: jm_addDomNodeInterfaces_0 => GlobalsView_jm_addDomNodeInterfaces_0
    procedure :: jm_toXmlNode_1 => GlobalsView_jm_toXmlNode_1
    procedure :: jm_view_0 => GlobalsView_jm_view_0
  end type

  ! GlobalsView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: GlobalsView_jas_DomNodeInterface
    class(GlobalsView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => GlobalsView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function GlobalsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GlobalsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GlobalsView)
      jresult => object
    class is (GlobalsView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GlobalsView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(GlobalsView), target :: object
    class(GlobalsView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GlobalsView'
    jresult%jtarget => object
  end function

  recursive function GlobalsView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GlobalsView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function GlobalsView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(GlobalsView), pointer :: this
    class(WeblisketSession), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GlobalsView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
        jtemp1 => this%jm_getWeblisketSession_0()
        this%f_globalsValidation => GlobalsValidation_jnew_1(jtemp1%jm_getStoreName_0())
  end function

  recursive subroutine GlobalsView_jm_addDomNodeInterfaces_0(this)
    class(GlobalsView), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_addDomNodeInterface_1(DomNodeInterface_jcast(this%f_globalsValidation))
  end subroutine

  recursive function GlobalsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GlobalsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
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
            jresult => this%f_globalsValidation%jm_toXmlNode_1(j_document)
            return
  end function

  recursive function GlobalsView_jm_view_0(this) result(jresult)
    class(GlobalsView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp3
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
end module GlobalsView_m

