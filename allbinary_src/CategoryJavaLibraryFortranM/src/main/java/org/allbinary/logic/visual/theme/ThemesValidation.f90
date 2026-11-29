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
! package org.allbinary.logic.visual.theme
module ThemesValidation_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeInterface_m
  use Validation_m
  use Document_m
  use Node_m
  use Boolean_m
  use ThemesData_m
  implicit none

  type, extends(Validation) :: ThemesValidation
    class(BasicArrayList), pointer :: f_themeVector => null()
  contains
    procedure :: jm_isValid_0 => ThemesValidation_jm_isValid_0
    procedure :: jm_validationInfo_0 => ThemesValidation_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => ThemesValidation_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => ThemesValidation_jm_toValidationInfoNode_1
    procedure :: jm_toXmlNode_1 => ThemesValidation_jm_toXmlNode_1
  end type

  ! ThemesValidation used as a DomNodeInterface
  type, extends(DomNodeInterface) :: ThemesValidation_jas_DomNodeInterface
    class(ThemesValidation), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlNode_1 => ThemesValidation_jas_DomNodeInterface_jm_toXmlNode_1
  end type


contains

  function ThemesValidation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemesValidation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemesValidation)
      jresult => object
    class is (ThemesValidation_jas_DomNodeInterface)
      jresult => object%jtarget
    end select
  end function

  function ThemesValidation_jas_DomNodeInterface_jnew(object) result(jresult)
    class(ThemesValidation), target :: object
    class(ThemesValidation_jas_DomNodeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ThemesValidation'
    jresult%jtarget => object
  end function

  recursive function ThemesValidation_jas_DomNodeInterface_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ThemesValidation_jas_DomNodeInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toXmlNode_1(j_document)
  end function

  recursive function ThemesValidation_jnew_0() result(this)
    class(ThemesValidation), pointer :: this
    allocate(this)
    this%jclass = 'ThemesValidation'
    
        this%f_themeVector => BasicArrayListD_jnew_0()
  end function

  recursive function ThemesValidation_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(ThemesValidation), pointer :: this
    allocate(this)
    this%jclass = 'ThemesValidation'
    
        continue
  end function

  recursive function ThemesValidation_jnew_1b(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(ThemesValidation), pointer :: this
    allocate(this)
    this%jclass = 'ThemesValidation'
    
        continue
  end function

  recursive function ThemesValidation_jm_isValid_0(this) result(jresult)
    class(ThemesValidation), target :: this
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function ThemesValidation_jm_validationInfo_0(this) result(jresult)
    class(ThemesValidation), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function ThemesValidation_jm_toValidationInfoDoc_0(this) result(jresult)
    class(ThemesValidation), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ThemesValidation_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(ThemesValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ThemesValidation_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ThemesValidation), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    integer(4) :: j_size
    class(DomNodeInterface), pointer :: j_themeDomNodeInterface
    integer(4) :: j_i
    class(ThemesData), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => ThemesData_jm_getInstance_0()
        j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
        j_size = this%f_themeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_themeDomNodeInterface => DomNodeInterface_jcast(this%f_themeVector%jm_get_1(j_i))
            call j_node%jm_appendChild_1(j_themeDomNodeInterface%jm_toXmlNode_1(j_document))
            j_i = j_i + 1
        end do
        jresult => j_node
        return
  end function
end module ThemesValidation_m

function ThemesValidation_jnew_0_jext() result(this)
  use ThemesValidation_m, only: JObject, ThemesValidation_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ThemesValidation_jnew_0()
end function

