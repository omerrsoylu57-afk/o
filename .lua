local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Window = Rayfield:CreateWindow({
   Name = "Nihai Bypass | Bathtub Universe",
   LoadingTitle = "Kanallar İzleniyor...",
   ConfigurationSaving = { Enabled = false },
})

local Tab = Window:CreateTab("Saldırı Modu", nil)

Tab:CreateButton({
   Name = "Tüm Kanallara 65.000 Enjekte Et",
   Callback = function()
      local target = 65000
      local count = 0
      
      -- ReplicatedStorage altındaki her şeyi tara
      for _, v in pairs(ReplicatedStorage:GetDescendants()) do
         if v:IsA("RemoteEvent") then
            -- Para ve satın alma ile ilgili olabilecek tüm kanalları zorla
            pcall(function()
               v:FireServer(target)
               v:FireServer("TitanKameraAdamı") -- İsim bazlı tetikleme
               count = count + 1
               print("Sinyal gönderildi: " .. v.Name)
            end)
         end
      end
      
      Rayfield:Notify({Title = "İşlem", Content = count .. " kanal tetiklendi! Mağazayı kontrol et.", Duration = 5})
   end,
})

Tab:CreateButton({
   Name = "Dinleyiciyi (Spy) Aktif Et",
   Callback = function()
      for _, v in pairs(ReplicatedStorage:GetDescendants()) do
         if v:IsA("RemoteEvent") then
            v.OnClientEvent:Connect(function(...)
               print("Erişilen Kanal: " .. v.Name .. " | Veri: ", ...)
            end)
         end
      end
      Rayfield:Notify({Title = "Spy", Content = "Tüm kanallar izleniyor, konsola bak!", Duration = 5})
   end,
})
