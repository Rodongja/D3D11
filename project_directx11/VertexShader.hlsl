//float4 main( float4 pos : POSITION ) : SV_POSITION
//{
//	return pos;
//}

struct VS_INPUT                                                     // Vertex Shader 입력
{
    float3 Pos : POSITION;                                          // x,y,z 좌표 정보
    float3 Color : COLOR;                                           // 정점의 색상 정보
};


struct VS_OUTPUT                                                    // Vertex Shader 출력
{
    float4 Pos : SV_POSITION;                                       // 변환된 위치 정보
                                                                    // x,y,z,w 좌표로 표현 w는 이동을 위한 동차 좌표
    float3 Color : COLOR;                                           // 정점의 색상 정보
};

cbuffer ConstantBuffer : register(b0)                               // 상수 버퍼 선언, b0 레지스터에 바인딩
{
    //float angle;                                                    // 회전 각도, 애니메이션 효과를 위해 시간에 따라 변경될 수 있음
    //float padding[3];                                               // 패딩을 추가하여 16바이트 정렬을 맞춤, HLSL에서는 상수 버퍼의 크기가 16바이트의 배수여야 함
    
    matrix World;                                                   // 월드 변환 행렬, 모델의 위치, 회전, 스케일을 정의
    matrix View;                                                    // 뷰 변환 행렬, 카메라의 위치와 방향을 정의
    matrix Projection;                                              // 투영 변환 행렬, 3D 장면을 2D 화면에 투영하는 방법을 정의
}

VS_OUTPUT VSMain(VS_INPUT input)                                    // Vertex Shader
{
    VS_OUTPUT output;                                               // 출력 구조체 선언

    float4 worldPos;
    worldPos = mul(float4(input.Pos, 3.0f), World);                 // 입력된 정점 위치를 월드 좌표로 변환
    
    float4 viewPos;    
    viewPos = mul(worldPos, View);                                  // 월드 좌표를 뷰 좌표로 변환, 카메라의 위치와 방향을 고려
    
    output.Pos = mul(viewPos, Projection);                          // 뷰 좌표를 투영 좌표로 변환, 3D 장면을 2D 화면에 투영 
    
                                               
    output.Color = input.Color;                                     // 입력된 색상 정보를 그대로 출력 구조체에 전달    
    
    return output;                                                  // 변환된 위치 정보를 반환
}