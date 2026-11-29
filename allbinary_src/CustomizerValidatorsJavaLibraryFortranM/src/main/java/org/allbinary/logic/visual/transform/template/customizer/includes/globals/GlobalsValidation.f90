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
! package org.allbinary.logic.visual.transform.template.customizer.includes.globals
module GlobalsValidation_m
  use JR_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use StoreFrontView_m
  use DomNodeInterface_m
  use LogUtil_m
  use Validation_m
  use StringMaker_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use GlobalsData_m
  implicit none

  type, extends(Validation) :: GlobalsValidation
    class(LogUtil), pointer :: f_logUtil => null()
    class(StoreFrontInterface), pointer :: f_storeFrontInterface => null()
  contains
    procedure :: jm_isValid_0 => GlobalsValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => GlobalsValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => GlobalsValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => GlobalsValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => GlobalsValidation_jm_toXmlNode_1
  end type

  ! GlobalsValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: GlobalsValidation_jas_DomNodeInterface
    class(GlobalsValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => GlobalsValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function GlobalsValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GlobalsValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GlobalsValidation)
      jresult => object
    class is (GlobalsValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function GlobalsValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(GlobalsValidation), target :: object
    class(GlobalsValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GlobalsValidation'
    jresult%jtarget => object
  end function

  recursive function GlobalsValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GlobalsValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function GlobalsValidation_jnew_1(j_storeName) result(this)
    character(len=*), intent(in) :: j_storeName
    class(GlobalsValidation), pointer :: this
    allocate(this)
    this%jclass = 'GlobalsValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_storeName)
  end function

  recursive function GlobalsValidation_jnew_1b(j_document) result(this)
    class(Document), target, optional :: j_document
    class(GlobalsValidation), pointer :: this
    class(CommonStrings), pointer :: jtemp1
    allocate(this)
    this%jclass = 'GlobalsValidation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        jtemp1 => CommonStrings_jm_getInstance_0()
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function GlobalsValidation_jm_isValid_0(this) result(jresult)
    class(GlobalsValidation), target :: this
    logical :: jresult
    logical :: j_valid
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
            j_valid = .true.
            jresult = j_valid
            return
  end function

  recursive function GlobalsValidation_jm_validationInfo_0(this) result(jresult)
    class(GlobalsValidation), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function GlobalsValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(GlobalsValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GlobalsValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(GlobalsValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function GlobalsValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GlobalsValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(StoreFrontView), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(GlobalsData_jstatic_NAME())
        jtemp4 => StoreFrontView_jnew_1(this%f_storeFrontInterface)
        call j_node%jm_appendChild_1(jtemp4%jm_toXmlNode_1(j_document))
        jresult => j_node
        return
  end function
end module GlobalsValidation_m

function GlobalsValidation_jnew_1_jext(p1) result(this)
  use GlobalsValidation_m, only: JObject, GlobalsValidation_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => GlobalsValidation_jnew_1(p1)
end function

