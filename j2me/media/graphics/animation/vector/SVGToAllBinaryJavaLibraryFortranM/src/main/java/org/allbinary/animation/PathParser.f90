! Generated Code Do Not Modify
! package org.allbinary.animation
module PathParser_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Double_m
  use FixedPoint_m
  use PGUtil_m
  implicit none

  type, extends(JObject) :: PathParser
  end type


contains

  function PathParser_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PathParser), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PathParser)
      jresult => object
    end select
  end function

  function PathParser_jnew_0() result(this)
    class(PathParser), pointer :: this
    allocate(this)
    this%jclass = 'PathParser'
  end function

  recursive function PathParser_jm_tokenize_1(j_d) result(jresult)
    character(len=*), intent(in) :: j_d
    type(JString), allocatable :: jresult(:)
    class(BasicArrayList), pointer :: j_tokens
    class(StringBuffer), pointer :: j_sb
    integer(4) :: j_c
    integer(4) :: j_i
    type(JString), allocatable :: j_res(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tokens => BasicArrayListD_jnew_0()
        j_sb => StringBuffer_jnew_0()
        j_i = 0
        do while ((j_i < len(j_d)))
            j_c = JR_charAt(j_d, j_i)
            if ((((((j_c == iachar(' ')) .or. (j_c == iachar(','))) .or. (j_c == 9)) .or. (j_c == 10)) .or. (j_c == 13))) then
                if ((j_sb%jm_length_0() > 0)) then
                    jdiscardBoolean = j_tokens%jm_add_1(JR_boxString(j_sb%jm_toString_0()))
                    call j_sb%jm_setLength_1(0)
                end if
            else if (((((((((((j_c == iachar('M')) .or. (j_c == iachar('m'))) .or. (j_c == iachar('L'))) .or. (j_c == iachar('l'))) .or. (j_c == iachar('V'))) .or. (j_c == iachar('v'))) .or. (j_c == iachar('C'))) .or. (j_c == iachar('c'))) .or. (j_c == iachar('Z'))) .or. (j_c == iachar('z')))) then
                if ((j_sb%jm_length_0() > 0)) then
                    jdiscardBoolean = j_tokens%jm_add_1(JR_boxString(j_sb%jm_toString_0()))
                    call j_sb%jm_setLength_1(0)
                end if
                jdiscardBoolean = j_tokens%jm_add_1(JR_boxString(JR_charString(j_c)))
            else
                jdiscardRef => j_sb%jm_append_1(j_c)
            end if
            j_i = j_i + 1
        end do
        if ((j_sb%jm_length_0() > 0)) then
            jdiscardBoolean = j_tokens%jm_add_1(JR_boxString(j_sb%jm_toString_0()))
        end if
        j_res = JR_newStringArray(j_tokens%jm_size_0())
        call j_tokens%jm_toArrayType_1(j_res)
        jresult = j_res
        return
  end function

  recursive function PathParser_jm_parsePath_4(j_d, j_outX, j_outY, j_maxPoints) result(jresult)
    character(len=*), intent(in) :: j_d
    integer(4) :: j_outX(:)
    integer(4) :: j_outY(:)
    integer(4), value :: j_maxPoints
    integer(4) :: jresult
    type(JString), allocatable :: j_tokens(:)
    integer(4), allocatable :: j_count(:)
    class(FixedPoint), pointer :: j_fixedPoint
    integer(4) :: j_curX
    integer(4) :: j_curY
    integer(4) :: j_startX
    integer(4) :: j_startY
    integer(4) :: j_idx
    character(len=:), allocatable :: j_tok
    integer(4) :: j_cmd
    integer(4) :: j_x1
    integer(4) :: j_y1
    integer(4) :: j_x2
    integer(4) :: j_y2
    integer(4) :: j_x3
    integer(4) :: j_y3
    integer(4) :: j_y
    integer(4) :: j_x
    integer(4) :: jtemp1
    integer(4) :: jtemp2
    integer(4) :: jtemp3
    integer(4) :: jtemp4
    integer(4) :: jtemp5
    integer(4) :: jtemp6
    integer(4) :: jtemp7
    class(PGUtil), pointer :: jtemp8
    integer(4) :: jtemp9
    integer(4) :: jtemp10
    integer(4) :: jtemp11
    integer(4) :: jtemp12
    integer(4) :: jtemp13
    integer(4) :: jtemp14
    integer(4) :: jtemp15
    integer(4) :: jtemp16
    logical :: jsc_N72476
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tokens = PathParser_jm_tokenize_1(j_d)
        j_count = [integer(4) :: 0]
        j_fixedPoint => FixedPoint_jm_getInstance_0()
        j_curX = 0
        j_curY = 0
        j_startX = 0
        j_startY = 0
        j_idx = 0
        do while ((j_idx < size(j_tokens, 1)))
            jtemp1 = j_idx
            j_idx = j_idx + 1
            j_tok = j_tokens((jtemp1) + 1)%v
            j_cmd = JR_charAt(j_tok, 0)
            if (((j_cmd == iachar('M')) .or. (j_cmd == iachar('m')))) then
                jtemp12 = j_idx
                j_idx = j_idx + 1
                j_x = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp12) + 1)%v))
                jtemp13 = j_idx
                j_idx = j_idx + 1
                j_y = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp13) + 1)%v))
                if ((j_cmd == iachar('m'))) then
                    j_x = (j_x + j_curX)
                    j_y = (j_y + j_curY)
                end if
                j_curX = j_x
                j_curY = j_y
                j_startX = j_x
                j_startY = j_y
                j_outX((j_count((0) + 1)) + 1) = j_curX
                j_outY((j_count((0) + 1)) + 1) = j_curY
                j_count((0) + 1) = j_count((0) + 1) + 1
            else if (((j_cmd == iachar('L')) .or. (j_cmd == iachar('l')))) then
                jtemp10 = j_idx
                j_idx = j_idx + 1
                j_x = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp10) + 1)%v))
                jtemp11 = j_idx
                j_idx = j_idx + 1
                j_y = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp11) + 1)%v))
                if ((j_cmd == iachar('l'))) then
                    j_x = (j_x + j_curX)
                    j_y = (j_y + j_curY)
                end if
                j_curX = j_x
                j_curY = j_y
                j_outX((j_count((0) + 1)) + 1) = j_curX
                j_outY((j_count((0) + 1)) + 1) = j_curY
                j_count((0) + 1) = j_count((0) + 1) + 1
            else if (((j_cmd == iachar('V')) .or. (j_cmd == iachar('v')))) then
                jtemp9 = j_idx
                j_idx = j_idx + 1
                j_y = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp9) + 1)%v))
                if ((j_cmd == iachar('v'))) then
                    j_y = (j_y + j_curY)
                end if
                j_curY = j_y
                j_outX((j_count((0) + 1)) + 1) = j_curX
                j_outY((j_count((0) + 1)) + 1) = j_curY
                j_count((0) + 1) = j_count((0) + 1) + 1
            else if (((j_cmd == iachar('C')) .or. (j_cmd == iachar('c')))) then
                jtemp2 = j_idx
                j_idx = j_idx + 1
                j_x1 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp2) + 1)%v))
                jtemp3 = j_idx
                j_idx = j_idx + 1
                j_y1 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp3) + 1)%v))
                jtemp4 = j_idx
                j_idx = j_idx + 1
                j_x2 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp4) + 1)%v))
                jtemp5 = j_idx
                j_idx = j_idx + 1
                j_y2 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp5) + 1)%v))
                jtemp6 = j_idx
                j_idx = j_idx + 1
                j_x3 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp6) + 1)%v))
                jtemp7 = j_idx
                j_idx = j_idx + 1
                j_y3 = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp7) + 1)%v))
                if ((j_cmd == iachar('c'))) then
                    j_x1 = (j_x1 + j_curX)
                    j_y1 = (j_y1 + j_curY)
                    j_x2 = (j_x2 + j_curX)
                    j_y2 = (j_y2 + j_curY)
                    j_x3 = (j_x3 + j_curX)
                    j_y3 = (j_y3 + j_curY)
                end if
                jtemp8 => PGUtil_jm_getInstance_0()
                call jtemp8%jm_flattenCubicBezier_12(j_curX, j_curY, j_x1, j_y1, j_x2, j_y2, j_x3, j_y3, j_outX, j_outY, j_count, j_maxPoints)
                j_curX = j_x3
                j_curY = j_y3
            else if (((j_cmd == iachar('Z')) .or. (j_cmd == iachar('z')))) then
                j_curX = j_startX
                j_curY = j_startY
                j_outX((j_count((0) + 1)) + 1) = j_curX
                j_outY((j_count((0) + 1)) + 1) = j_curY
                j_count((0) + 1) = j_count((0) + 1) + 1
            end if
            do
                jsc_N72476 = (j_idx < size(j_tokens, 1))
                if (jsc_N72476) then
                    jsc_N72476 = (.not. PathParser_jm_isCommand_1(j_tokens((j_idx) + 1)%v))
                end if
                if (.not. (jsc_N72476)) exit
                if (((((j_cmd == iachar('M')) .or. (j_cmd == iachar('m'))) .or. (j_cmd == iachar('L'))) .or. (j_cmd == iachar('l')))) then
                    jtemp15 = j_idx
                    j_idx = j_idx + 1
                    j_x = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp15) + 1)%v))
                    jtemp16 = j_idx
                    j_idx = j_idx + 1
                    j_y = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp16) + 1)%v))
                    if (((j_cmd == iachar('m')) .or. (j_cmd == iachar('l')))) then
                        j_x = (j_x + j_curX)
                        j_y = (j_y + j_curY)
                    end if
                    j_curX = j_x
                    j_curY = j_y
                    j_outX((j_count((0) + 1)) + 1) = j_curX
                    j_outY((j_count((0) + 1)) + 1) = j_curY
                    j_count((0) + 1) = j_count((0) + 1) + 1
                else if (((j_cmd == iachar('V')) .or. (j_cmd == iachar('v')))) then
                    jtemp14 = j_idx
                    j_idx = j_idx + 1
                    j_y = j_fixedPoint%jm_toFixed_1(Double_jm_parseDouble_1(j_tokens((jtemp14) + 1)%v))
                    if ((j_cmd == iachar('v'))) then
                        j_y = (j_y + j_curY)
                    end if
                    j_curY = j_y
                    j_outX((j_count((0) + 1)) + 1) = j_curX
                    j_outY((j_count((0) + 1)) + 1) = j_curY
                    j_count((0) + 1) = j_count((0) + 1) + 1
                end if
            end do
        end do
        jresult = j_count((0) + 1)
        return
  end function

  recursive function PathParser_jm_isCommand_1(j_tok) result(jresult)
    character(len=*), intent(in) :: j_tok
    logical :: jresult
    integer(4) :: j_c
        j_c = JR_charAt(j_tok, 0)
        jresult = (JR_indexOf('MmLlVvCcZz', j_c) >= 0)
        return
  end function
end module PathParser_m

