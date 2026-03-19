ContextEstimator.ps1  
based on logic from token_code_metrics.md  
Analyzes files in the current folder and down to calculate context window size to grok the entire code base  
generates something like:  
Files                               : 108  
TotalChars                          : 3,434,668  
TotalLines                          : 85,546  
EstimatedTokens_Conservative        : 1,144,889  
EstimatedTokens_OfficialRuleOfThumb : 858,667  
