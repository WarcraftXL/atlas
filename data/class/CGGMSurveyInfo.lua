-- CGGMSurveyInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005AC1F0, name = "CGGMSurveyInfo::FreeAnswers", size = 0x64 },
    { at = 0x005AC260, name = "CGGMSurveyInfo::SetAnswer", size = 0x67 },
    { at = 0x005AC2D0, name = "CGGMSurveyInfo::SetComment", size = 0x4B },
    { at = 0x005AC520, name = "CGGMSurveyInfo::ShutdownGame", size = 0x5 },
    { at = 0x005AC530, name = "CGGMSurveyInfo::GetQuestion", size = 0x7D },
    { at = 0x005AC5B0, name = "CGGMSurveyInfo::GetAnswer", size = 0xC7 },
    { at = 0x005AC680, name = "CGGMSurveyInfo::GetNumAnswers", size = 0xCD },
    { at = 0x005ACD50, name = "CGGMSurveyInfo::Submit", size = 0x1D2 },
  },
  globals = {
    { at = 0x00C1E8C4, name = "CGGMSurveyInfo::m_surveyAnswers" },
    { at = 0x00C1E8D8, name = "CGGMSurveyInfo::m_surveyAnswerComments" },
    { at = 0x00C1E900, name = "CGGMSurveyInfo::m_surveyComment" },
  },
}
