# Task 01: Multi-Lingual Chatbot Strategy and Gemini API Prototype

## Overview
This task delivers an executive transition pitch for **GlobalTech Retail**, moving from a legacy rule-based (discriminative) customer service system to a multi-lingual generative AI chatbot powered by the Google Gemini API. It pairs a leadership-facing strategy memo with a Python prototype enforcing brand safety through negative prompting.

## Objectives
- Compare discriminative (rule-based/classification) and generative models and justify generative AI for multi-lingual support.
- Define a dual evaluation pipeline using BLEU for machine translation (`data/sample_translations.csv`) and Human-in-the-Loop (HITL) / A-B testing for open-ended chat.
- Build a Python prototype (`src/gemini_bot_prototype.py`) that securely loads `GEMINI_API_KEY` from the environment, applies negative prompting constraints, handles API errors with `try-except`, and prints the generated output.

## Technologies & Concepts
- **Language & Config:** Python, environment variables (`.env.example`)
- **AI SDK:** Google Generative AI Python SDK (`google-generativeai` as required by the assignment specification; note that this legacy SDK has been deprecated in favor of `google-genai`)
- **Documentation:** Markdown
- **Core Concepts:** Generative vs. Discriminative Models, Negative Prompting, BLEU Score, Human-in-the-Loop (HITL), A/B Testing, Secure Credential Management

## Project Structure
- `docs/strategy_memo.md` — Completed executive strategy memo (Architecture, Negative Prompting, and Evaluation Plan)
- `src/gemini_bot_prototype.py` — Working Gemini API prototype with line-by-line comments and `try-except` error handling
- `data/sample_translations.csv` — Reference translation dataset used to frame BLEU evaluation
- `.env.example` — Template for required environment variables
- `README.md` — Task documentation

## How to Run
1. Install the required SDK in your virtual environment:
   pip install google-generativeai
2. Export your API key (or load it from a local `.env` file, which must not be committed):
   export GEMINI_API_KEY="your_actual_api_key"
3. Run the prototype from the project folder:
   python src/gemini_bot_prototype.py

## Key Learnings
- **Negative Prompting as First-Line Guardrail:** Explicitly forbidding slang, profanity, legal advice, and hostile mirroring keeps prototype outputs professional under adversarial queries, though production systems require layered platform safety filters and server-side validation.
- **Matching Metrics to Tasks:** BLEU works as a fast regression check for constrained translation tasks against reference datasets, while open-ended customer conversations require human-in-the-loop rubrics and A/B testing.