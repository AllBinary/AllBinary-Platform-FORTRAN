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
! package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
module EditCssStyleValidation_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ValidationInterface_m
  use StyleData_m
  use StylesData_m
  use ColorsView_m
  use Document_m
  use Node_m
  use Boolean_m
  use CssStyleValidation_m
  implicit none

  type, extends(CssStyleValidation) :: EditCssStyleValidation
  contains
    procedure :: jm_isValid_0 => EditCssStyleValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditCssStyleValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => EditCssStyleValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditCssStyleValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => EditCssStyleValidation_jm_toXmlNode_1
  end type

  ! EditCssStyleValidation used as a ValidationInterface
  type, extends(ValidationInterface) :: EditCssStyleValidation_jas_ValidationInterface
    class(EditCssStyleValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => EditCssStyleValidation_jas_ValidationInterface_jm_isValid_0
    procedure :: jm_validationInfo_0 => EditCssStyleValidation_jas_ValidationInterface_jm_vali_053b7e04
    procedure :: jm_toValidationInfoDoc_0 => EditCssStyleValidation_jas_ValidationInterface_jm_toVa_00eab81b
    procedure :: jm_toValidationInfoNode_1 => EditCssStyleValidation_jas_ValidationInterface_jm_toVa_2d7d5242
  end type

  ! EditCssStyleValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: EditCssStyleValidation_jas_DomNodeInterface
    class(EditCssStyleValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => EditCssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function EditCssStyleValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditCssStyleValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditCssStyleValidation)
      jresult => object
    class is (EditCssStyleValidation_jas_ValidationInterface)
      jresult => object%jtarget
    class is (EditCssStyleValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function EditCssStyleValidation_jas_ValidationInterface_jnew(object) result(jresult)
    class(EditCssStyleValidation), target :: object
    class(EditCssStyleValidation_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditCssStyleValidation'
    jresult%jtarget => object
  end function

  recursive function EditCssStyleValidation_jas_ValidationInterface_jm_isValid_0(this) result(jresult)
    class(EditCssStyleValidation_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function EditCssStyleValidation_jas_ValidationInterface_jm_vali_053b7e04(this) result(jresult)
    class(EditCssStyleValidation_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function EditCssStyleValidation_jas_ValidationInterface_jm_toVa_00eab81b(this) result(jresult)
    class(EditCssStyleValidation_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function EditCssStyleValidation_jas_ValidationInterface_jm_toVa_2d7d5242(this, j_document) result(jresult)
    class(EditCssStyleValidation_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  function EditCssStyleValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(EditCssStyleValidation), target :: object
    class(EditCssStyleValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditCssStyleValidation'
    jresult%jtarget => object
  end function

  recursive function EditCssStyleValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(EditCssStyleValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function EditCssStyleValidation_jnew_0() result(this)
    class(EditCssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'EditCssStyleValidation'
        continue
  end function

  recursive function EditCssStyleValidation_jnew_1(j_document) result(this)
    class(Document), target, optional :: j_document
    class(EditCssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'EditCssStyleValidation'
        continue ! super()
  end function

  recursive function EditCssStyleValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(EditCssStyleValidation), pointer :: this
    allocate(this)
    this%jclass = 'EditCssStyleValidation'
        continue ! super()
  end function

  recursive function EditCssStyleValidation_jm_isValid_0(this) result(jresult)
    class(EditCssStyleValidation), target :: this
    logical :: jresult
        jresult = this%CssStyleValidation%jm_isValid_0()
        return
  end function

  recursive function EditCssStyleValidation_jm_validationInfo_0(this) result(jresult)
    class(EditCssStyleValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%CssStyleValidation%jm_validationInfo_0()
        return
  end function

  recursive function EditCssStyleValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditCssStyleValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditCssStyleValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditCssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditCssStyleValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(EditCssStyleValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_styleNode
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_styleDomNodeInterface
    integer(4) :: j_i
    class(StylesData), pointer :: jtemp1
    class(StyleData), pointer :: jtemp2
    class(ColorsView), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StylesData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
        jtemp2 => StyleData_jm_getInstance_0()
        j_styleNode => j_document%jm_createElement_1(jtemp2%f_NAME)
        call j_node%jm_appendChild_1(j_styleNode)
        jtemp3 => ColorsView_jnew_0()
        call j_styleNode%jm_appendChild_1(jtemp3%jm_toXmlNode_1(j_document))
        j_size = this%f_cssStyleElementVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_styleDomNodeInterface => DomNodeInterface_jcast(this%f_cssStyleElementVector%jm_get_1(j_i))
            call j_styleNode%jm_appendChild_1(j_styleDomNodeInterface%jm_toXmlNode_1(j_document))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module EditCssStyleValidation_m

function EditCssStyleValidation_jnew_0_jext() result(this)
  use EditCssStyleValidation_m, only: JObject, EditCssStyleValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => EditCssStyleValidation_jnew_0()
end function

