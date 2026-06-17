pragma circom 2.1.8;

template DiscountCheck() {
    signal input price;
    signal input discount;
    signal input hasCoupon;
    signal output finalPrice;
    signal appliedDiscount;

    hasCoupon * (hasCoupon - 1) === 0;
    appliedDiscount <-- hasCoupon * discount;
    finalPrice <== price - appliedDiscount;
}

component main { public [price, discount, hasCoupon] } = DiscountCheck();