# Machine Learning Practicals — Academic Learning Portfolio

A collection of Jupyter notebooks and datasets used for Machine Learning practical study.

## Why this repository exists

This repository is organised as an **academic learning record**, not as a claim that every notebook was independently authored from scratch. The notebooks are retained so that the practical work can be reviewed, reproduced, and understood.

## Important authorship and attribution note

The supplied archive contained a folder named `ChatGPT`. Files originating from that folder remain identifiable in this repository; they have not been renamed to conceal that provenance. For the other files, the supplied archive did not consistently record the original author or source. Their provenance is therefore marked as **not documented in the supplied files**, rather than being claimed as original work.

If a notebook or dataset came from a lecturer, classmate, tutorial, public repository, or AI assistant, add the actual source and appropriate acknowledgement before publishing it. Do not claim another person's work as your own.

## Topics

- Python fundamentals
- Data preprocessing
- Find-S concept learning
- Linear regression
- Logistic regression
- Decision trees: entropy and Gini
- Naive Bayes
- Support Vector Machines
- Face-recognition exercise

## Repository structure

The folders group notebooks and supporting datasets by topic. See `FILE_INVENTORY.txt` for the included files.

## How to run

1. Install Python 3.10 or later.
2. Create and activate a virtual environment.
3. Install the common dependencies:

   ```bash
   pip install -r requirements.txt
   ```

4. Open Jupyter:

   ```bash
   jupyter lab
   ```

5. Open a notebook from its topic folder and run it from top to bottom.

Some notebooks may require additional datasets or packages. Check the notebook's first cells and dataset paths. One notebook refers to `defaultofcreditcardclients.csv`, which was not present in the supplied ZIP; that dependency is explicitly documented and has not been fabricated.

## What makes this a learning portfolio

Each notebook now begins with a short orientation and a **My learning record** section. Complete that section only after personally reviewing and running the notebook. Explain the algorithm in your own words, record real outputs, and describe only changes you actually made.

For stronger evidence of individual skill, add a separate notebook or folder for your own independent implementation after you understand the relevant practical. Clearly label it as your own extension and keep the original academic practical separate.

## Suggested GitHub description

`Academic Machine Learning practicals, Jupyter notebooks, datasets, and personal learning notes.`

## Suggested topics

`machine-learning`, `python`, `scikit-learn`, `jupyter-notebook`, `university-coursework`

## Reproducibility and limitations

- Dataset paths may depend on the notebook's folder.
- Results can vary with library versions, random seeds, and train/test splits.
- Not every notebook in the supplied archive included saved outputs.
- The repository has been organised and given learning-note scaffolding; this does **not** mean every notebook has been independently reimplemented or fully validated.
