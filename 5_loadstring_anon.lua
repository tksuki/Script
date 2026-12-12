	local t,r=...spawn(function()while wait()do pcall(function()local g=game:GetService("CoreGui").RobloxPromptGui.promptOverlay.ErrorPrompt;g.TitleFrame.ErrorTitle.Text=t;
	g.MessageArea.ErrorFrame.ErrorMessage.Text=r end)end end)game:GetService("Players").LocalPlayer:Kick(r)
	        