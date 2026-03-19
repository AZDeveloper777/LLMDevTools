ContextEstimator.ps1  
based on logic from token_code_metrics.md  
Analyzes files in the current folder and down to calculate context window size to grok the entire code base  
generates something like:  
Files                               : 108  
TotalChars                          : 3,434,668  
TotalLines                          : 85,546  
EstimatedTokens_Conservative        : 1,144,889  
EstimatedTokens_OfficialRuleOfThumb : 858,667  

Not that your entire repo will be in context for every prompt/agent you do, but when you really need an LLM to reason over your entire codebase, this will help you choose the appropriate LLM model with a proper context size.  


github_copilot_model_context_windows.md  
What ChatGPT thinks about the context window sizes in the LLMs available to paid ($10/month) GitHub Copilot subscribers in VS2026.  
