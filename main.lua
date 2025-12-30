-- Posição e tamanho da interface
local interfaceX, interfaceY = 100, 100  -- Posição inicial
local interfaceWidth, interfaceHeight = 300, 250  -- Tamanho

-- Variáveis para controlar o estado das funções
local aimbotEnabled = false
local aimlockEnabled = false
local noRecoilEnabled = false
local headTargetEnabled = false

-- Funções para desenhar a interface e os botões
function drawInterface()
    drawRectangle(interfaceX, interfaceY, interfaceWidth, interfaceHeight, "transparent", true)
    drawText("PAINEL XIT", interfaceX + 100, interfaceY + 20, "white", 24, true)

    -- Botões de Aimbot
    if aimbotEnabled then
        drawButton("Aimbot [OFF]", interfaceX + 10, interfaceY + 60, 180, 40, "green", toggleAimbot)
    else
        drawButton("Aimbot [ON]", interfaceX + 10, interfaceY + 60, 180, 40, "red", toggleAimbot)
    end

    -- Botões de Aimlock
    if aimlockEnabled then
        drawButton("Aimlock [OFF]", interfaceX + 10, interfaceY + 110, 180, 40, "green", toggleAimlock)
    else
        drawButton("Aimlock [ON]", interfaceX + 10, interfaceY + 110, 180, 40, "red", toggleAimlock)
    end

    -- Botões de No Recoil
    if noRecoilEnabled then
        drawButton("No Recoil [OFF]", interfaceX + 10, interfaceY + 160, 180, 40, "green", toggleNoRecoil)
    else
        drawButton("No Recoil [ON]", interfaceX + 10, interfaceY + 160, 180, 40, "red", toggleNoRecoil)
    end

    -- Botões de Head Target
    if headTargetEnabled then
        drawButton("Head Target [OFF]", interfaceX + 10, interfaceY + 210, 180, 40, "green", toggleHeadTarget)
    else
        drawButton("Head Target [ON]", interfaceX + 10, interfaceY + 210, 180, 40, "red", toggleHeadTarget)
    end
end

-- Funções para alternar o estado das funções
function toggleAimbot()
    aimbotEnabled = not aimbotEnabled
    if aimbotEnabled then
        player.setAimbot(true)
    else
        player.setAimbot(false)
    end
end

function toggleAimlock()
    aimlockEnabled = not aimlockEnabled
    if aimlockEnabled then
        player.setAimlock(true)
    else
        player.setAimlock(false)
    end
end

function toggleNoRecoil()
    noRecoilEnabled = not noRecoilEnabled
    if noRecoilEnabled then
        player.setNoRecoil(true)
    else
        player.setNoRecoil(false)
    end
end

function toggleHeadTarget()
    headTargetEnabled = not headTargetEnabled
    if headTargetEnabled then
        player.setHeadTarget(true)
    else
        player.setHeadTarget(false)
    end
end

-- Loop principal
while true do
    drawInterface()
    sleep(100)
end
