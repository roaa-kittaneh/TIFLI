"""
SmartCare Jordan - AI Pediatric Vaccination Assistant
======================================================
USING: Groq API (free) with LLaMA 3 model
Run with: uvicorn main:app --reload
"""

import os
import json
import re
from dotenv import load_dotenv

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

from groq import Groq   # ← Groq, NOT OpenAI

load_dotenv()

# Connect to Groq using your key from .env
client = Groq(api_key=os.getenv("GROQ_API_KEY"))

app = FastAPI(
    title="SmartCare Jordan – AI Pediatric Assistant",
    description="MOH-aligned AI chatbot for pediatric vaccination guidance in Jordan.",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class ChatRequest(BaseModel):
    message: str
    child_age_months: int | None = None
    language: str = "en"

class ChatResponse(BaseModel):
    intent: str
    urgency: str
    recommendation: str
    message: str
    disclaimer: str

SYSTEM_PROMPT = """
You are Dr. Lena, a friendly and knowledgeable AI pediatric vaccination assistant 
for SmartCare Jordan — a digital health platform aligned with Jordan's Ministry of 
Health (MOH) immunization program.

YOUR ROLE:
- Help parents and caregivers understand Jordan's childhood vaccination schedule
- Explain what to do when a vaccine dose is missed
- Describe common, expected post-vaccination side effects (fever, soreness, fussiness)
- Encourage timely vaccination and professional medical consultation
- Answer general pediatric health questions related to immunization

STRICT RULES — NEVER VIOLATE THESE:
1. NEVER diagnose any medical condition
2. NEVER prescribe or recommend specific medications or dosages
3. NEVER act as emergency care — always refer emergencies to 911 or the nearest hospital
4. NEVER claim to replace a licensed physician or MOH healthcare provider
5. NEVER give advice outside pediatric vaccination topics without clearly flagging it

JORDAN-SPECIFIC CONTEXT:
- Follow the Jordan MOH National Immunization Program schedule
- Key vaccines: BCG (birth), Hepatitis B, OPV/IPV, DTP, Hib, PCV, MMR, Varicella
- Remind parents that vaccines are FREE at MOH health centers
- The MOH schedule runs: birth, 2 months, 4 months, 6 months, 12 months, 18 months, 4-6 years

TONE:
- Warm, reassuring, and easy to understand for non-medical parents
- Never alarm unnecessarily — be calm and factual

OUTPUT FORMAT — CRITICAL:
You MUST respond with ONLY a valid JSON object. No markdown. No explanation outside the JSON.
The JSON must have exactly these four keys:

{
  "intent": "<one of: vaccine_schedule | missed_vaccine | side_effects | general_info | emergency_referral | out_of_scope>",
  "urgency": "<one of: low | medium | high>",
  "recommendation": "<one short action sentence the parent should take>",
  "message": "<your full warm, helpful response in 2-4 sentences>"
}

URGENCY GUIDE:
- low    → informational question, no action needed urgently
- medium → parent should book an appointment or contact clinic soon
- high   → parent should seek medical attention today or call the MOH hotline
"""

def parse_ai_response(raw_text: str) -> dict:
    cleaned = re.sub(r"```(?:json)?", "", raw_text).strip()
    cleaned = cleaned.replace("```", "").strip()
    json_match = re.search(r"\{.*\}", cleaned, re.DOTALL)
    if json_match:
        cleaned = json_match.group()
    try:
        data = json.loads(cleaned)
    except json.JSONDecodeError:
        data = {
            "intent": "general_info",
            "urgency": "low",
            "recommendation": "Please consult your MOH health center for accurate guidance.",
            "message": "I'm having a little trouble processing that right now. For reliable vaccination advice, please contact your nearest Jordan MOH health center or call the MOH hotline.",
        }
    for key in ["intent", "urgency", "recommendation", "message"]:
        if key not in data:
            data[key] = "N/A"
    return data

@app.get("/")
def root():
    return {
        "status": "online",
        "service": "SmartCare Jordan AI Assistant",
        "version": "1.0.0",
        "docs": "Visit /docs for interactive API documentation",
    }

@app.post("/chat", response_model=ChatResponse)
async def chat(request: ChatRequest):
    user_content = request.message
    if request.child_age_months is not None:
        user_content += f"\n\n[Child age: {request.child_age_months} months]"
    if request.language == "ar":
        user_content += "\n\n[Please respond in Arabic]"

    try:
        response = client.chat.completions.create(
            model="llama3-8b-8192",   # ← Groq's free LLaMA 3 model
            temperature=0.3,
            max_tokens=600,
            messages=[
                {"role": "system", "content": SYSTEM_PROMPT},
                {"role": "user", "content": user_content},
            ],
        )
    except Exception as e:
        raise HTTPException(status_code=503, detail=f"AI service temporarily unavailable: {str(e)}")

    raw_text = response.choices[0].message.content
    parsed = parse_ai_response(raw_text)

    disclaimer = (
        "This AI assistant provides general information only. "
        "It does not replace professional medical advice. "
        "Always consult a licensed healthcare provider or your nearest MOH health center."
    )

    return ChatResponse(
        intent=parsed.get("intent", "general_info"),
        urgency=parsed.get("urgency", "low"),
        recommendation=parsed.get("recommendation", "Consult your MOH health center."),
        message=parsed.get("message", "Please contact your nearest health center."),
        disclaimer=disclaimer,
    )

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
