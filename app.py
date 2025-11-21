from flask import Flask, render_template, request
import subprocess
import matplotlib.pyplot as plt
import pandas as pd

app = Flask(__name__)

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/predict", methods=["POST"])
def predict():
    Amount = request.form["Amount"]
    Time   = request.form["Time"]
    V14    = request.form["V14"]
    V17    = request.form["V17"]

    # Call R script
    result = subprocess.check_output([
    r"C:\Program Files\R\R-4.5.2\bin\x64\Rscript.exe",
    r"r_scripts/predict.R",
    Amount,
    Time,
    V14,
    V17
], shell=True)



    prob = float(result.decode().strip())

    prediction = "FRAUD" if prob > 0.5 else "NORMAL"

    return render_template("result.html",
                           prediction=prediction,
                           probability=prob)



import subprocess

@app.route("/analysis")
def analysis():
    import pandas as pd

    df = pd.read_csv("data/fraudDataset.csv")

    fraud_count = df["Class"].sum()
    normal_count = len(df) - fraud_count
    fraud_percent = round((fraud_count / len(df)) * 100, 2)

    # Call R to get metrics
    result = subprocess.check_output([
        r"C:\Program Files\R\R-4.5.2\bin\x64\Rscript.exe",
        "r_scripts/metrics.R"
    ], shell=True)

    accuracy, precision, recall, f1 = map(float, result.decode().split(","))

    return render_template(
        "analysis.html",
        fraud_count=fraud_count,
        normal_count=normal_count,
        fraud_percent=fraud_percent,
        accuracy=round(accuracy*100,2),
        precision=round(precision*100,2),
        recall=round(recall*100,2),
        f1=round(f1*100,2)
    )


if __name__ == "__main__":
    app.run(debug=True)
