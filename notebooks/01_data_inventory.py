import os
import pandas as pd

# Dataset folder
DATA_PATH = "dataset/raw"

print("=" * 60)
print("TELANGANA ROAD ACCIDENT ANALYSIS")
print("DATA INVENTORY")
print("=" * 60)

for file in os.listdir(DATA_PATH):

    file_path = os.path.join(DATA_PATH, file)

    print(f"\nFile Name: {file}")

    try:
        if file.endswith(".csv"):
            df = pd.read_csv(file_path, encoding="latin1")

        elif file.endswith(".xlsx"):
            df = pd.read_excel(file_path)

        else:
            print("File type: PDF or unsupported")
            continue

        print("Rows:", df.shape[0])
        print("Columns:", df.shape[1])

        print("\nColumn Names:")
        print(df.columns.tolist())

        print("\nFirst 5 Rows:")
        print(df.head())

        print("\nMissing Values:")
        print(df.isnull().sum())

    except Exception as e:
        print("Error:", e)

    print("-" * 60)