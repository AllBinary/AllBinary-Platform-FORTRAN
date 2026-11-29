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
! package org.allbinary.logic.visual.transform
module AbTransformer_m
  use JR_m
  use InputStream_m
  use StringBufferInputStream_m
  use XslHelper_m
  use LogUtil_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigGenerator_m
  use TransformInfoObjectConfigGeneratorFactory_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicTransformerInterface_m
  implicit none

  type, extends(BasicTransformerInterface) :: AbTransformer
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
    class(InputStream), pointer :: f_inputStream => null()
    class(URIResolver), pointer :: f_uriResolver => null()
  contains
    procedure :: jm_getTransformInfoInterface_0 => AbTransformer_jm_getTransformInfoInterface_0
    procedure :: jm_setInputStream_1 => AbTransformer_jm_setInputStream_1
    procedure :: jm_setURIResolver_1 => AbTransformer_jm_setURIResolver_1
    procedure :: jm_getInputStream_0 => AbTransformer_jm_getInputStream_0
    procedure :: jm_getURIResolver_0 => AbTransformer_jm_getURIResolver_0
    procedure :: jm_getStreamSource_0 => AbTransformer_jm_getStreamSource_0
    procedure :: jm_translate_1 => AbTransformer_jm_translate_1
  end type


contains

  function AbTransformer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbTransformer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbTransformer)
      jresult => object
    end select
  end function

  recursive function AbTransformer_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbTransformer), pointer :: this
    allocate(this)
    this%jclass = 'AbTransformer'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
        this%f_transformInfoInterface => j_transformInfoInterface
  end function

  recursive function AbTransformer_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AbTransformer), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%f_transformInfoInterface
        return
  end function

  recursive subroutine AbTransformer_jm_setInputStream_1(this, j_inputStream)
    class(AbTransformer), target :: this
    class(InputStream), target, optional :: j_inputStream
        this%f_inputStream => j_inputStream
  end subroutine

  recursive subroutine AbTransformer_jm_setURIResolver_1(this, j_uriResolver)
    class(AbTransformer), target :: this
    class(URIResolver), target, optional :: j_uriResolver
        this%f_uriResolver => j_uriResolver
  end subroutine

  recursive function AbTransformer_jm_getInputStream_0(this) result(jresult)
    class(AbTransformer), target :: this
    class(InputStream), pointer :: jresult
        jresult => this%f_inputStream
        return
  end function

  recursive function AbTransformer_jm_getURIResolver_0(this) result(jresult)
    class(AbTransformer), target :: this
    class(URIResolver), pointer :: jresult
        jresult => this%f_uriResolver
        return
  end function

  recursive function AbTransformer_jm_getStreamSource_0(this) result(jresult)
    class(AbTransformer), target :: this
    class(StreamSource), pointer :: jresult
        jresult => StreamSource_jnew_1(this%jm_getInputStream_0())
        return
  end function

  recursive function AbTransformer_jm_translate_1(this, j_xmlDocumentStr) result(jresult)
    class(AbTransformer), target :: this
    character(len=*), intent(in) :: j_xmlDocumentStr
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_result
    class(TransformInfoObjectConfigGenerator), pointer :: j_transformInfoObjectConfigGeneratorInterface
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(XslHelper), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(TransformInfoObjectConfigGeneratorFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71254 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71254%jm_contains_1(jtemp1%f_XMLLOGGING)) then
                call this%f_logUtil%jm_putF_3((JR_unescape('xml: \n') // j_xmlDocumentStr), this, 'translate(String xmlDocumentStr)')
            end if
            end associate
            if ((.not. associated(this%jm_getURIResolver_0()))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jtemp2 => XslHelper_jm_getInstance_0()
            j_result = jtemp2%jm_translate_3(this%jm_getURIResolver_0(), StreamSource_jnew_1(this%jm_getInputStream_0()), StreamSource_jnew_1(StringBufferInputStream_jnew_1(j_xmlDocumentStr)))
            associate (jstatic_N71548 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71548%jm_contains_1(jtemp3%f_XSLLOGGING)) then
                call this%f_logUtil%jm_putF_3(('translated xml: ' // j_result), this, 'translate(String xmlDocumentStr)')
            end if
            end associate
            jtemp4 => TransformInfoObjectConfigGeneratorFactory_jm_getInstance_0()
            j_transformInfoObjectConfigGeneratorInterface => jtemp4%jm_getInstance_1(this%jm_getTransformInfoInterface_0())
            jresult = j_transformInfoObjectConfigGeneratorInterface%jm_process_1(j_result)
            return
  end function
end module AbTransformer_m

