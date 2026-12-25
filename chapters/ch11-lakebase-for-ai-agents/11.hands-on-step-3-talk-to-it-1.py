# Mastering Databricks Lakebase, January 2027 edition
# Chapter 11 hands-on, Step 3: Talk to it
# As printed in the book. See ERRATA.md for corrections.

from agent import agent

thread = {"configurable": {"thread_id": "ticket-1001"}}

r = agent.invoke({"messages": [("user",
        "I'm customer42@example.com. My last parcel arrived damaged. "
        "Please only contact me by email.")]}, thread)
print(r["messages"][-1].content)
