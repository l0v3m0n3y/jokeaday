# jokeaday
api for joke a day joke android app

# Example
```nim
import asyncdispatch, jokeaday, json

let data = waitFor get_joke("2025-10-25")
echo data["question"].getStr()
echo data["answer"].getStr()
echo data["date"].getStr()
```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
