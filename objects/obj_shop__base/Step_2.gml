if (state == ShopState.Buy or state == ShopState.BuyPrompt) {
    if (cursor.buy < array_length(buydata)) 
        shopinfo_progress++
    shopinfo_pos = animcurve_channel_evaluate(shopinfo_curve, shopinfo_progress / 15)
}