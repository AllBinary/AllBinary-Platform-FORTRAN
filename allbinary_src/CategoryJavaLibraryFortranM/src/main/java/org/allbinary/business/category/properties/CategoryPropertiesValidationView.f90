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
! package org.allbinary.business.category.properties
module CategoryPropertiesValidationView_m
  use JR_m
  use LogUtil_m
  use ValidationInterface_m
  use StringMaker_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use CategoryPropertiesView_m
  use CategoryPropertiesInterface_m
  implicit none

  type, extends(CategoryPropertiesView) :: CategoryPropertiesValidationView
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_isValid_0 => CategoryPropertiesValidationView_jm_isValid_0
    procedure :: jm_validationInfo_0 => CategoryPropertiesValidationView_jm_validationInfo_0
    procedure :: jm_toValidationInfoDoc_0 => CategoryPropertiesValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => CategoryPropertiesValidationView_jm_toValidationInfoNode_1
  end type

  ! CategoryPropertiesValidationView used as a ValidationInterface
  type, extends(ValidationInterface) :: CategoryPropertiesValidationView_jas_ValidationInterface
    class(CategoryPropertiesValidationView), pointer :: jtarget => null()
  contains
    procedure :: jm_isValid_0 => CategoryPropertiesValidationView_jas_ValidationInterfa_80897359
    procedure :: jm_validationInfo_0 => CategoryPropertiesValidationView_jas_ValidationInterfa_c0a22ac2
    procedure :: jm_toValidationInfoDoc_0 => CategoryPropertiesValidationView_jas_ValidationInterfa_3b08521d
    procedure :: jm_toValidationInfoNode_1 => CategoryPropertiesValidationView_jas_ValidationInterfa_3712f880
  end type


contains

  function CategoryPropertiesValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPropertiesValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPropertiesValidationView)
      jresult => object
    class is (CategoryPropertiesValidationView_jas_ValidationInterface)
      jresult => object%jtarget
    end select
  end function

  function CategoryPropertiesValidationView_jas_ValidationInterface_jnew(object) result(jresult)
    class(CategoryPropertiesValidationView), target :: object
    class(CategoryPropertiesValidationView_jas_ValidationInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CategoryPropertiesValidationView'
    jresult%jtarget => object
  end function

  recursive function CategoryPropertiesValidationView_jas_ValidationInterfa_80897359(this) result(jresult)
    class(CategoryPropertiesValidationView_jas_ValidationInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isValid_0()
  end function

  recursive function CategoryPropertiesValidationView_jas_ValidationInterfa_c0a22ac2(this) result(jresult)
    class(CategoryPropertiesValidationView_jas_ValidationInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_validationInfo_0()
  end function

  recursive function CategoryPropertiesValidationView_jas_ValidationInterfa_3b08521d(this) result(jresult)
    class(CategoryPropertiesValidationView_jas_ValidationInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoDoc_0()
  end function

  recursive function CategoryPropertiesValidationView_jas_ValidationInterfa_3712f880(this, j_document) result(jresult)
    class(CategoryPropertiesValidationView_jas_ValidationInterface), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    jresult => this%jtarget%jm_toValidationInfoNode_1(j_document)
  end function

  recursive function CategoryPropertiesValidationView_jnew_1(j_categoryPropertiesInterface) result(this)
    class(CategoryPropertiesInterface), target, optional :: j_categoryPropertiesInterface
    class(CategoryPropertiesValidationView), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function CategoryPropertiesValidationView_jm_isValid_0(this) result(jresult)
    class(CategoryPropertiesValidationView), target :: this
    logical :: jresult
        jresult = this%f_categoryPropertiesInterface%jm_isValid_0()
        return
  end function

  recursive function CategoryPropertiesValidationView_jm_validationInfo_0(this) result(jresult)
    class(CategoryPropertiesValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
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
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_categoryPropertiesInterface%jm_validationInfo_0())
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function CategoryPropertiesValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(CategoryPropertiesValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function CategoryPropertiesValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(CategoryPropertiesValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function
end module CategoryPropertiesValidationView_m

