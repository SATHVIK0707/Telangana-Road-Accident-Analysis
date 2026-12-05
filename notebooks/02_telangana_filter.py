import os
import pandas as pd

DATA_PATH = "dataset/raw"

for file in os.listdir(DATA_PATH):

    if not file.endswith(".csv"):
        continue

    file_path = os.path.join(DATA_PATH, file)

    try:
        df = pd.read_csv(file_path, encoding="latin1")

        # Identify state column
        state_col = next(
            (col for col in df.columns
             if "state" in col.lower()),
            None
        )

        if state_col is None:
            continue

        telangana = df[
            df[state_col].astype(str).str.strip().str.lower()
            == "telangana"
        ]

        print("\n" + "=" * 60)
        print("FILE:", file)
        print("Telangana records:", len(telangana))

        if not telangana.empty:
            print(telangana.to_string(index=False))
        else:
            print("Telangana record not found.")

    except Exception as e:
        print(file, "Error:", e)