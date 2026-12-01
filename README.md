# 소형 전기 화물차 시장 분석: 공개 데이터 재현 코드

(주)모빌리티네트웍스 재직 중(2024) 진행한 판매 감소 원인 분석을 공개 자동차 등록 데이터로 다시 재현한 코드입니다.

- 데이터: 카이즈유 자동차 등록 데이터 (2021.01 – 2024.12, 월별)
- 회사 내부 데이터(판매량, 매출, 고객 정보)는 비밀유지 의무에 따라 포함하지 않았습니다.
- 경쟁 전기 화물차 차종명은 `competitor_a`, `competitor_b`, `other_ev`로 익명 처리했습니다.
- 분석 과정과 결과는 포트폴리오 PDF에 정리했습니다.

## 목차

**Q1. 수요가 다른 연료로 옮겨 갔나?**

- [01. 연료별 신차 등록, 전년 대비](sql/01_fuel_shift.sql)
- [05. 1톤 화물차 연료 구성](sql/05_small_truck_fuel_mix.sql)
- [06. LPG 포터·봉고 등록 시작 시점](sql/06_lpg_launch.sql)

**Q2. 화물차 시장 자체가 줄었나?**

- [02. 화물차 신규 vs 말소](sql/02_truck_replacement.sql)

**Q3. 줄어든 시장에서 가져올 수 있는 수요는?**

- [03. 프로모션 전후 3개 모델 점유율](sql/03_model_share.sql)
- [04. 모델별 월간 등록과 점유율](sql/04_model_monthly_share.sql)
- [07. 전기 화물차 계절지수](sql/07_ev_seasonal_index.sql)

## 실행

```bash
pip install duckdb pandas matplotlib
python analysis.py
```

`analysis.py`가 `data/`의 CSV를 DuckDB 테이블로 불러와 `sql/`의 쿼리를 차례로 실행하고, 결과는 `results.json`, 차트는 `figures/`에 저장합니다.
