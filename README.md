# Fuzzy Logic-Based RAG Retrieval

A six-person Fuzzy Logic course project at Yıldız Technical University. We explored how to score retrieved documents when semantic similarity, keyword overlap, and source reliability disagree.

[MATLAB model](RAG_Mamdani_Draft.fis) · [Run the scenarios](run_scenarios.m)

## Scoring model

```mermaid
flowchart TD
    A[Semantic similarity] --> D[Low, medium and high memberships]
    B[Keyword similarity] --> D
    C[Source reliability] --> D
    D --> E[27 Mamdani rules]
    E --> F[Maximum aggregation]
    F --> G[Centroid defuzzification]
    G --> H[Relevance score from 0 to 100]
```

Each input ranges from 0 to 1. Every combination of three linguistic levels has a rule. The system uses minimum for conjunction and implication, maximum for aggregation, and five output labels from VeryLow to VeryHigh.

## Run in MATLAB

Install Fuzzy Logic Toolbox. Open this repository as the current folder and run:

```matlab
run_scenarios
```

The script evaluates five illustrative scenarios. To isolate source reliability, compare rows 3 and 4. To isolate keyword similarity, compare rows 2 and 5.

## Expected behavior at the membership peaks

| Semantic | Keyword | Source | Active output label |
| ---: | ---: | ---: | --- |
| 0 | 0 | 0 | Very Low |
| 0.5 | 0.5 | 0.5 | Medium |
| 1 | 1 | 0 | High |
| 1 | 1 | 1 | Very High |

These labels follow directly from the rule table. The crisp output is the centroid of the resulting membership function.

## Scope

The supplied FIS is a draft course model. It accepts precomputed signals. Document retrieval, embeddings, and answer generation are outside this experiment. We have not measured retrieval gains on a labeled benchmark.
