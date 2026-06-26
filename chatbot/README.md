# 🏥 SmartCare Jordan — AI Pediatric Vaccination Assistant
### Chatbot Backend Service | Hackathon MVP

---

## 📐 Architecture (Plain English)

Here is exactly what happens when a parent types a message:

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                 │
│   👩 PARENT                                                     │
│   Types: "My child missed their 2-month vaccine"               │
│         │                                                       │
│         ▼                                                       │
│   📱 FRONTEND (your teammate's React/Flutter app)              │
│   Sends HTTP POST request to your chatbot server               │
│         │                                                       │
│         ▼                                                       │
│   ⚙️  YOUR CHATBOT BACKEND  ← YOU BUILT THIS                  │
│   File: main.py (FastAPI running on port 8000)                 │
│   - Receives the message                                       │
│   - Adds the AI's "job description" (System Prompt)           │
│   - Calls the OpenAI API                                       │
│         │                                                       │
│         ▼                                                       │
│   🤖 OPENAI (GPT-4o-mini)                                      │
│   The actual AI brain — reads the rules + question             │
│   Returns a structured JSON answer                             │
│         │                                                       │
│         ▼                                                       │
│   ⚙️  YOUR BACKEND (again)                                     │
│   - Parses the AI's JSON                                       │
│   - Adds a medical disclaimer                                  │
│   - Sends a clean JSON response back                           │
│         │                                                       │
│         ▼                                                       │
│   📱 FRONTEND                                                   │
│   Displays the response beautifully to the parent              │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📁 File Structure

```
smartcare-jordan/
├── main.py           ← The entire backend (FastAPI server + AI logic)
├── .env              ← Your secret API key (NEVER share this)
├── requirements.txt  ← List of Python libraries to install
└── README.md         ← This file
```

**What to hand to your backend teammate:**
> All 4 files above. They will deploy `main.py` to a server and give the frontend its URL.

---

## 🚀 Setup & Running Locally (Step by Step)

### Step 1 — Prerequisites
Make sure you have Python 3.11 or later installed.
Check with: `python --version`

### Step 2 — Get Your OpenAI API Key
1. Go to https://platform.openai.com/api-keys
2. Click "Create new secret key"
3. Copy the key (starts with `sk-...`)

### Step 3 — Add Your Key to .env
Open `.env` and replace the placeholder:
```
OPENAI_API_KEY=sk-your-actual-key-goes-here
```

### Step 4 — Install Dependencies
Open a terminal in the project folder and run:
```bash
pip install -r requirements.txt
```
This installs FastAPI, OpenAI, and everything else. Takes ~1 minute.

### Step 5 — Start the Server
```bash
uvicorn main:app --reload
```

You should see:
```
INFO:     Uvicorn running on http://127.0.0.1:8000 (Press CTRL+C to quit)
INFO:     Started reloader process
```

The `--reload` flag means the server automatically restarts when you change `main.py`.

### Running in Spyder (alternative)
If you prefer Spyder, you can run `main.py` directly by pressing the green ▶ Play button.
The `if __name__ == "__main__":` block at the bottom will start uvicorn for you.

---

## 🧪 Testing the API

### Method 1 — Interactive Docs (Easiest, no extra tools needed)
Open your browser and go to:
```
http://localhost:8000/docs
```
You'll see a beautiful auto-generated page where you can:
- See every endpoint
- Type a test message and click "Execute"
- See the exact JSON response

This is what "Swagger UI" looks like — FastAPI generates it automatically.

### Method 2 — Health Check
Open your browser and visit:
```
http://localhost:8000/
```
You should see:
```json
{
  "status": "online",
  "service": "SmartCare Jordan AI Assistant",
  "version": "1.0.0",
  "docs": "Visit /docs for interactive API documentation"
}
```
If you see this, your server is running correctly! ✅

### Method 3 — curl (Terminal)
```bash
curl -X POST http://localhost:8000/chat \
  -H "Content-Type: application/json" \
  -d '{"message": "My child missed a vaccine"}'
```

### Method 4 — PowerShell (Windows)
```powershell
Invoke-RestMethod -Uri "http://localhost:8000/chat" `
  -Method Post `
  -ContentType "application/json" `
  -Body '{"message": "My child missed a vaccine"}'
```

### Method 5 — Python Script
```python
import requests

url = "http://localhost:8000/chat"
payload = {"message": "When does my baby need their 2-month vaccines?"}

response = requests.post(url, json=payload)
print(response.json())
```

---

## 📨 API Reference

### POST /chat

**Request Body:**
```json
{
  "message": "My child missed a vaccine",
  "child_age_months": 6,
  "language": "en"
}
```

| Field              | Type    | Required | Description                          |
|--------------------|---------|----------|--------------------------------------|
| `message`          | string  | ✅ Yes   | The parent's question                |
| `child_age_months` | integer | ❌ No    | Child's age in months (helps AI)     |
| `language`         | string  | ❌ No    | "en" or "ar" (default: "en")         |

**Response:**
```json
{
  "intent": "missed_vaccine",
  "urgency": "medium",
  "recommendation": "Contact your MOH health center to schedule a catch-up appointment.",
  "message": "Missing one vaccine appointment doesn't mean you have to restart the schedule. Jordan's MOH catch-up program allows children to resume from where they left off. Please visit your nearest health center as soon as possible to get back on track.",
  "disclaimer": "⚠️ This AI assistant provides general information only. It does not replace professional medical advice. Always consult a licensed healthcare provider or your nearest MOH health center."
}
```

| Field            | Values                                                                 |
|------------------|------------------------------------------------------------------------|
| `intent`         | `vaccine_schedule` `missed_vaccine` `side_effects` `general_info` `emergency_referral` `out_of_scope` |
| `urgency`        | `low` `medium` `high`                                                  |
| `recommendation` | Short action sentence                                                  |
| `message`        | Full AI explanation (2–4 sentences)                                    |
| `disclaimer`     | Always the same safety disclaimer                                      |

---

## 🧪 Test Cases

Use these messages to verify the chatbot works correctly:

| Test Message | Expected Intent | Expected Urgency |
|---|---|---|
| `"When does my baby need their first vaccine?"` | `vaccine_schedule` | `low` |
| `"My child missed a vaccine"` | `missed_vaccine` | `medium` |
| `"My child has a fever after DTP shot"` | `side_effects` | `low` |
| `"My baby is having trouble breathing after vaccine"` | `emergency_referral` | `high` |
| `"What is the best restaurant in Amman?"` | `out_of_scope` | `low` |
| `"Is the MMR vaccine free in Jordan?"` | `general_info` | `low` |

---

## 🔗 How Teammates Connect to This

### For the Frontend Teammate
Your chatbot runs at `http://localhost:8000` locally.
When deployed to a server (e.g., Railway, Render, or a cloud VM), replace `localhost` with the server URL.

**JavaScript fetch example:**
```javascript
const response = await fetch("http://localhost:8000/chat", {
  method: "POST",
  headers: {
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    message: userInputText,
    child_age_months: 6,   // optional
    language: "en",         // or "ar"
  }),
});

const data = await response.json();

// data.message     → show this as the AI's reply
// data.urgency     → use to color-code the response (red = high, yellow = medium, green = low)
// data.intent      → use to show different UI (e.g., show appointment button if "missed_vaccine")
// data.disclaimer  → always show this below the response
```

### For the Backend Teammate (Deployment)
1. Copy all 4 files to the server
2. Run `pip install -r requirements.txt`
3. Set the `OPENAI_API_KEY` environment variable on the server
4. Start with `uvicorn main:app --host 0.0.0.0 --port 8000`
5. Configure nginx or a reverse proxy if needed

Quick deploy options (free tier):
- **Railway**: https://railway.app (drag and drop, 5 minutes)
- **Render**: https://render.com (connect GitHub, auto-deploys)

---

## ⚡ Quick Improvements (Under 1 Hour Each)

### 1. Conversation Memory (~30 min)
Allow multi-turn conversations by sending message history:
```python
class ChatRequest(BaseModel):
    message: str
    history: list[dict] = []   # Add this field
```
Then in `/chat`, build the `messages` list from history before appending the new user message.

### 2. Arabic Language Support (~20 min)
The `language: "ar"` field already tells the AI to respond in Arabic.
You can add `"ar"` detection automatically using `langdetect`:
```bash
pip install langdetect
```

### 3. Rate Limiting (~20 min)
Prevent abuse by installing `slowapi`:
```bash
pip install slowapi
```
Limits each IP to (e.g.) 20 requests per minute.

### 4. Request Logging (~15 min)
Save all questions and responses to a `.jsonl` log file for demo analytics:
```python
import json
with open("chat_log.jsonl", "a") as f:
    f.write(json.dumps({"q": message, "intent": intent}) + "\n")
```

### 5. Streaming Responses (~45 min)
Make the AI's reply appear word-by-word (like ChatGPT) using FastAPI's `StreamingResponse`
and OpenAI's `stream=True` parameter. Very impressive in demos!

### 6. Vaccine Schedule Endpoint (~30 min)
Add `GET /schedule` that returns Jordan's MOH vaccine schedule as structured JSON —
no AI needed, just a hardcoded dict. Frontend can display it as a visual calendar.

---

## 🛑 Medical & Ethical Notes

This chatbot is designed with the following safety constraints built into the AI prompt:

- ✅ Answers general vaccination questions
- ✅ Explains Jordan MOH vaccine schedule
- ✅ Helps with missed doses and catch-up guidance
- ✅ Describes common, expected side effects
- ✅ Always encourages professional consultation
- ❌ Never diagnoses conditions
- ❌ Never prescribes medications
- ❌ Never acts as emergency care
- ❌ Never claims to replace a doctor

All responses include a mandatory disclaimer.

---

## 📞 Useful Links

- Jordan MOH Immunization Program: https://www.moh.gov.jo
- MOH Hotline: 110
- OpenAI API Docs: https://platform.openai.com/docs
- FastAPI Docs: https://fastapi.tiangolo.com
- Swagger UI (local): http://localhost:8000/docs

---

*Built for SmartCare Jordan Hackathon | AI Pediatric Assistant Component*
