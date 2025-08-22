local function scale(y)
    local scrW, scrH = ScrW(), ScrH()
    return math.Round(y * math.min(scrW, scrH) / 1080)
end

surface.CreateFont('sup_inv.2', {
    font = 'Mont Light',
    size = scale(32),
    antialias = true,
    extended = true,
    weight = 150,
})

surface.CreateFont('sup_inv.name', {
    font = 'Mont Light',
    size = scale(15),
    antialias = true,
    extended = true,
    weight = 150,
})

surface.CreateFont('sup_inv.selectorr', {
    font = 'Mont Light',
    size = scale(16),
    antialias = true,
    extended = true,
    weight = 150,
})

surface.CreateFont('sup_inv.desc', {
    font = 'Mont Light',
    size = scale(18),
    antialias = true,
    extended = true,
    weight = 600,
})

surface.CreateFont('sup_inv.kg_title', {
    font = 'Mont Light',
    size = scale(40),
    antialias = true,
    extended = true,
    weight = 1500,
})

surface.CreateFont('sup_inv.maininv', {
    font = 'Mont Light',
    size = scale(40),
    antialias = true,
    extended = true,
    weight = 1500,
})

surface.CreateFont('sup_inv.kg_desc', {
    font = 'Mont Light',
    size = scale(30),
    antialias = true,
    extended = true,
    weight = 900,
})

surface.CreateFont('sup_inv.kg_small', {
    font = 'Mont Light',
    size = scale(24),
    antialias = true,
    extended = true,
    weight = 900,
})

function LerpColor(t, from, to)
    return Color((1 - t) * from.r + t * to.r, (1 - t) * from.g + t * to.g, (1 - t) * from.b + t * to.b, (1 - t) * from.a + t * to.a)
end