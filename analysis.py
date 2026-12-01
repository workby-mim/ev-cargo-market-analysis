"""Reproduce the market analysis with public vehicle registration data (DuckDB SQL + pandas + matplotlib)."""
from pathlib import Path
import json
import duckdb
import matplotlib.pyplot as plt
from matplotlib import font_manager

BASE = Path(__file__).parent
DATA, SQL, FIG = BASE / "data", BASE / "sql", BASE / "figures"
FIG.mkdir(exist_ok=True)

# Korean font: use the first one available
for name in ["Pretendard", "Apple SD Gothic Neo", "Malgun Gothic", "NanumGothic", "Noto Sans CJK KR"]:
    if any(name in f.name for f in font_manager.fontManager.ttflist):
        plt.rcParams["font.family"] = name
        break
plt.rcParams["axes.unicode_minus"] = False

con = duckdb.connect()
for table in ["fuel_monthly", "truck_monthly", "model_monthly", "small_truck_monthly"]:
    con.execute(f"CREATE TABLE {table} AS SELECT * FROM read_csv_auto('{DATA / (table + '.csv')}')")

results = {}
for sql_file in sorted(SQL.glob("*.sql")):
    df = con.execute(sql_file.read_text()).df()
    records = [
        {k: (None if v != v else int(v) if isinstance(v, float) and v.is_integer() and not k.endswith(("share", "yoy", "dereg")) else v)
         for k, v in row.items()}
        for row in df.to_dict(orient="records")
    ]
    results[sql_file.stem] = records
    print(f"\n== {sql_file.name}\n{df.to_string(index=False)}")

(BASE / "results.json").write_text(json.dumps(results, ensure_ascii=False, indent=2, default=str))

# 1. 연료별 신규 등록 추이
fuel = con.execute("SELECT * FROM fuel_monthly ORDER BY year, month").df()
fuel["ym"] = fuel["year"].astype(str) + "-" + fuel["month"].astype(str).str.zfill(2)
fig, ax = plt.subplots(figsize=(10, 4))
for col, label in [("diesel", "경유"), ("lpg", "LPG"), ("ev", "전기")]:
    ax.plot(fuel["ym"], fuel[col], marker="o", ms=3, label=label)
ax.axvline("2023-12", color="gray", ls="--", lw=1)
ax.set_title("연료별 월간 신차 등록 (전 차종)")
ax.tick_params(axis="x", rotation=90, labelsize=8)
ax.legend()
fig.tight_layout(); fig.savefig(FIG / "01_fuel_monthly.png", dpi=150)

# 2. 화물차 신규 vs 말소
truck = con.execute("SELECT * FROM truck_monthly ORDER BY year, month").df()
truck["ym"] = truck["year"].astype(str) + "-" + truck["month"].astype(str).str.zfill(2)
fig, ax = plt.subplots(figsize=(10, 4))
ax.plot(truck["ym"], truck["new"], marker="o", ms=3, label="신규")
ax.plot(truck["ym"], truck["deregistered"], marker="o", ms=3, label="말소")
ax.set_title("화물차 월간 신규·말소 등록")
ax.tick_params(axis="x", rotation=90, labelsize=8)
ax.legend()
fig.tight_layout(); fig.savefig(FIG / "02_truck_new_vs_dereg.png", dpi=150)

# 3. 모델별 월간 등록
model = con.execute("SELECT * FROM model_monthly ORDER BY year, month").df()
model["ym"] = model["year"].astype(str) + "-" + model["month"].astype(str).str.zfill(2)
fig, ax = plt.subplots(figsize=(10, 4))
for col, label in [("sea", "쎄아(자사)"), ("competitor_a", "경쟁 차종 A"), ("competitor_b", "경쟁 차종 B")]:
    ax.plot(model["ym"], model[col], marker="o", ms=3, label=label)
ax.axvline("2024-09", color="gray", ls="--", lw=1)
ax.set_title("소형 전기 화물차 모델별 월간 등록")
ax.legend()
fig.tight_layout(); fig.savefig(FIG / "03_model_monthly.png", dpi=150)
print("\nfigures saved to", FIG)
