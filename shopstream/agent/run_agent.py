# Chapter 11, hands-on Step 3: talk to the agent, then run it again with --second
# in a new Python process to prove the conversation was reloaded from Lakebase.
import sys
from agent import agent

thread = {"configurable": {"thread_id": "ticket-1001"}}

if "--second" not in sys.argv:
    r = agent.invoke({"messages": [("user",
            "I'm customer42@example.com. My last parcel arrived damaged. "
            "Please only contact me by email.")]}, thread)
else:
    r = agent.invoke({"messages": [("user", "What did I tell you about contacting me?")]}, thread)
print(r["messages"][-1].content)
