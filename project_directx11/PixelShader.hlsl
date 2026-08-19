//float4 main() : SV_TARGET
//{
//	return float4(1.0f, 1.0f, 1.0f, 1.0f);
//}

struct PS_INPUT                                       // 픽셀 셰이더의 입력 구조체, 버텍스 셰이더에서 전달된 데이터를 포함
{
    float4 Pos : SV_POSITION;                         // 픽셀의 위치 정보
    float3 Color : COLOR;                             // 픽셀의 색상 정보
};

float4 PSMain(PS_INPUT input) : SV_TARGET             // 픽셀 셰이더의 메인 함수, 입력으로 PS_INPUT 구조체를 받고, 출력으로 SV_TARGET 시맨틱을 사용하여 픽셀 색상을 반환
{
    return float4(input.Color, 1.0f);                 // 픽셀의 색상 정보를 사용하여 최종 픽셀 색상을 반환, 알파 값은 1.0f로 설정하여 완전히 불투명하게 만듦
}