# 4 - (b)

import pandas as pd
from sklearn.ensemble import RandomForestClassifier

train = pd.read_csv("train.csv")
test = pd.read_csv("test.csv")

X_train = train.drop(columns=["Species"])
y_train = train["Species"]

X_test = test.drop(columns=["Species"])
y_test = test["Species"]

model = RandomForestClassifier(
    n_estimators=100,
    random_state=1
)

model.fit(X_train, y_train)

y_pred = model.predict(X_test)

print(y_pred)
