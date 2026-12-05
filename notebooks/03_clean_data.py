import os
import pandas as pd

RAW_PATH = "dataset/raw"
CLEAN_PATH = "dataset/cleaned"

os.makedirs(CLEAN_PATH, exist_ok=True)

for file in os.listdir(RAW_PATH):

    if not file.endswith(".csv"):
        continue

    file_path = os.path.join(RAW_PATH, file)

    try:
        # 1. Load dataset
        df = pd.read_csv(file_path, encoding="latin1")

        # 2. Remove completely empty rows
        df.dropna(how="all", inplace=True)

        # 3. Remove duplicate rows
        df.drop_duplicates(inplace=True)

        # 4. Identify state column
        state_col = next(
            (col for col in df.columns if "state" in col.lower()),
            None
        )

        if state_col is None:
            print(f"Skipped: {file} - No state column found")
            continue

        # 5. Filter Telangana records
        df[state_col] = df[state_col].astype(str).str.strip()

        df = df[
            df[state_col].str.lower() == "telangana"
        ].copy()

        # 6. Check missing values
        missing_values = df.isnull().sum().sum()

        # 7. Save cleaned dataset
        output_file = os.path.join(
            CLEAN_PATH,
            file.replace(".csv", "_cleaned.csv")
        )

        df.to_csv(output_file, index=False)

        # 8. Display results
        print("=" * 50)
        print(f"File: {file}")
        print(f"Telangana records: {len(df)}")
        print(f"Columns: {len(df.columns)}")
        print(f"Missing values: {missing_values}")
        print(f"Saved: {output_file}")

    except Exception as e:
        print(f"Error processing {file}: {e}")

print("\nData cleaning completed!")