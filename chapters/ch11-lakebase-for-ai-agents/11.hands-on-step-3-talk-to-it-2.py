# Mastering Databricks Lakebase, January 2027 edition
# Chapter 11 hands-on, Step 3: Talk to it
# As printed in the book. See ERRATA.md for corrections.

r = agent.invoke({"messages": [("user", "What did I tell you about contacting me?")]}, thread)
print(r["messages"][-1].content)
