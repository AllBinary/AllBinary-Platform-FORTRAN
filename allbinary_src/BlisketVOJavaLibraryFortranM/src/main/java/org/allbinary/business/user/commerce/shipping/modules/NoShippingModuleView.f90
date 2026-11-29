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
! package org.allbinary.business.user.commerce.shipping.modules
module NoShippingModuleView_m
  use JR_m
  use ShippingMethodData_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use LogUtil_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Document_m
  use Boolean_m
  use NoShippingModule_m
  implicit none

  type, extends(NoShippingModule) :: NoShippingModuleView
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_isValid_0 => NoShippingModuleView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => NoShippingModuleView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => NoShippingModuleView_jm_toValidationInfoNode_1
    procedure :: jm_toXmlDoc_0 => NoShippingModuleView_jm_toXmlDoc_0
    procedure :: jm_toXmlNode_1 => NoShippingModuleView_jm_toXmlNode_1
    procedure :: jm_validationInfo_0 => NoShippingModuleView_jm_validationInfo_0
    procedure :: jm_view_0 => NoShippingModuleView_jm_view_0
  end type

  ! NoShippingModuleView used as a DomNodeInterface
  type, extends(DomNodeInterface) :: NoShippingModuleView_jas_DomNodeInterface
    class(NoShippingModuleView), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => NoShippingModuleView_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function NoShippingModuleView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoShippingModuleView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoShippingModuleView)
      jresult => object
    class is (NoShippingModuleView_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function NoShippingModuleView_jas_DomNodeInterface_jnew(object) result(jresult)
    class(NoShippingModuleView), target :: object
    class(NoShippingModuleView_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'NoShippingModuleView'
    jresult%jtarget => object
  end function

  recursive function NoShippingModuleView_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(NoShippingModuleView_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function NoShippingModuleView_jnew_0() result(this)
    class(NoShippingModuleView), pointer :: this
    allocate(this)
    this%jclass = 'NoShippingModuleView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function NoShippingModuleView_jm_isValid_0(this) result(jresult)
    class(NoShippingModuleView), target :: this
    logical :: jresult
        jresult = null()
        return
  end function

  recursive function NoShippingModuleView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(NoShippingModuleView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NoShippingModuleView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(NoShippingModuleView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NoShippingModuleView_jm_toXmlDoc_0(this) result(jresult)
    class(NoShippingModuleView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function NoShippingModuleView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(NoShippingModuleView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_shippingMethodNode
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
            j_shippingMethodNode => j_document%jm_createElement_1(ShippingMethodData_jstatic_NAME())
            call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodData_jstatic_NAME(), this%jm_getName_0()))
            call j_shippingMethodNode%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, ShippingMethodData_jstatic_DESCRIPTION(), this%jm_getDescription_0()))
            jresult => j_shippingMethodNode
            return
  end function

  recursive function NoShippingModuleView_jm_validationInfo_0(this) result(jresult)
    class(NoShippingModuleView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function NoShippingModuleView_jm_view_0(this) result(jresult)
    class(NoShippingModuleView), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module NoShippingModuleView_m

function NoShippingModuleView_jnew_0_jext() result(this)
  use NoShippingModuleView_m, only: JObject, NoShippingModuleView_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NoShippingModuleView_jnew_0()
end function

