import streamlit as st
import pandas as pd

# --- 1. 페이지 기본 설정 ---
st.set_page_config(page_title="신고의무자 교육 결과 보고 시스템", layout="wide")
st.title("📊 2026년 신고의무자 교육 결과보고서 제출")

st.markdown("""
각 의료기관 담당자님, 아래 정보를 입력하시고 **결과보고서(엑셀 파일)**를 업로드해 주세요.
""")

# --- 2. 입력 폼 (Form) 만들기 ---
with st.form("upload_form"):
    st.subheader("1. 의료기관 정보 입력")
    
    # 기관 분류 선택
    institution_type = st.selectbox(
        "기관 분류",
        ["종합병원", "병원", "요양병원", "한방병원", "치과병원", "의원", "치과의원", "한의원"]
    )
    
    # 텍스트 입력창들을 가로로 배치
    col1, col2 = st.columns(2)
    with col1:
        institution_name = st.text_input("의료기관명", placeholder="예: 한국병원")
        manager_email = st.text_input("담당자 이메일 주소", placeholder="example@mail.com") # ⬅️ 추가된 부분
    with col2:
        contact_number = st.text_input("담당자 핸드폰 번호", placeholder="예: 010-1234-5678")
        
    st.subheader("2. 결과보고서 파일 업로드")
    # 엑셀 또는 CSV 파일만 업로드 받기
    uploaded_file = st.file_uploader("작성하신 결과보고서 파일을 올려주세요.", type=['xlsx', 'xls', 'csv'])
    
    # 제출 버튼
    submit_button = st.form_submit_button(label="제출하기")

# --- 3. 제출 버튼이 눌렸을 때의 동작 ---
if submit_button:
    # 모든 필수 정보가 입력되었는지 확인 (이메일 포함)
    if not institution_name or not contact_number or not manager_email:
        st.error("기관명, 연락처, 이메일 주소를 모두 입력해 주세요.")
    elif uploaded_file is None:
        st.error("결과보고서 파일을 업로드해 주세요.")
    else:
        # 성공 메시지 출력
        st.success(f"[{institution_name}] 제출이 완료되었습니다! 입력하신 이메일({manager_email})로 확인 부탁드립니다.")
        
        # --- 4. 엑셀 데이터 미리보기 ---
        try:
            if uploaded_file.name.endswith('.csv'):
                df = pd.read_csv(uploaded_file)
            else:
                df = pd.read_excel(uploaded_file)
            
            st.write("✅ **업로드된 데이터 미리보기:**")
            st.dataframe(df) 
            
        except Exception as e:
            st.error(f"파일을 읽는 중 오류가 발생했습니다: {e}")
