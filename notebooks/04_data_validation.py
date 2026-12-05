import pandas as pd
import os

DATA_PATH = "dataset/cleaned"

files = os.listdir(DATA_PATH)

for file in files:

    if not file.endswith("_cleaned.csv"):
        continue

    path = os.path.join(DATA_PATH, file)

    df = pd.read_csv(path)

    print("\n" + "=" * 60)
    print("DATASET:", file)

    # Check duplicate records
    print("Duplicate rows:", df.duplicated().sum())

    # Check missing values
    print("Missing values:", df.isnull().sum().sum())

    # Check data types
    print("\nData types:")
    print(df.dtypes.value_counts())

    # Check dataset dimensions
    print("\nShape:", df.shape)

print("\nValidation completed!")