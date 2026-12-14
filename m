Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13677606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6LLRiyR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7505010ECB1;
	Mon, 14 Dec 2026 21:26:55 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8486E10ECB1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:26:49 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso868085e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797283608; x=1797888408; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
 b=G6LLRiyR71wMuNw71mmOSskoyZbbSa7sn8cB/MGwC8nLdj2Tu13mIIx7ZzOqqCje7l
 gKnIeAkPG5mi5nDhwsvEngJVrSb0MCaUGL9R5qYiNai6vVwjjs3joa7tfGE0P7mMZfu6
 pR1HivkLNnsNQXzieuA6X6eLwlObD0SQb4X47ceGkuNX5k00+5jURlYP72u/4tcNyw01
 U+G/9KwgkjlKb2XVkjh3zlLCO2fmKHecfLkZHSa031//Xdjgrzu9KKEf3IJKZi++Au7/
 tdULcZeEFO+ND8q+P+OlCB6Yrpo1sHR3kgHjY4VB8C0nMJy/JP+ddeLLLFAz5MJmaoJq
 hh1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283608; x=1797888408;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T4HQHMgdeW8wVsDai/FkK4yb+fCxOWxgJXeam0rZzG8=;
 b=oUxtKDfggNbLxBed4D/+WasQ4UWzmFU+MqclE2xpSgY4f3qfwlv0ca5CeMzrAr6W7B
 Onf2opFunldn10o8rgH0bZdrNk9UDgGUCQsgh5nu0hGURxlSZ0LqINZVVW2NaQswgSKP
 GzXhMc16feeNtNv1EaA2B37TZjx4ctw7jZyTZop94mthXnf+B5if90T/zUBVYrR9Xntc
 4OZKBJp3jg3hd4ecPXYKj8DNK45rN+2KpUluFk3l1k8FWEgrXILb7p3MiBFVwvZDGMsL
 PxFba6lVnSIryryXYLblpfLble0QvfD5rtNbvZfPLDLEvUqGBD9PGIxkAJbjT17u4HtK
 s3Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErHMEA4GMYUDm4IqLfq31yago8+nYRHzVOb8J+uLvxa5SI2827b1cLDWiBE7yUV/HaowXKeUpXewOwg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Pb7u0wAwRpFH3LKPEFtoPRlIZCgbr/zsWdr+GSrmfkOKlvULL
 5O/X6yfs6iDzG/kDudYDYzbtIjG21UpZYcRe/e+pSZqQgfbVqeDo4PA=
X-Gm-Gg: AZFdTZdzaL9A56mnCAjdjirwWjEvqFILwbSfE2pVoNNssT8UZr2QzdfKHR9FI9ruJRj
 2I4jICZjctIba4SRfhS6VEF9e+/xKXSeGNqllEabkferzw+hCi/avg3YYlr1pvmQJsbEGVc6Wu2
 TrnaBsQoj99LCyTUz1JrwS9YBrY/pM+maD2j6MsWgjqdWryrehuhxpXUOMpx0+OqPL0XtXOGRhw
 w/8kayhVpq8gv78cSsc0W2+oeQ/nHm/8UUYX5EyHt/EYgRA0OGQDL9jVGQXB+ujpdi/8TdyN1DA
 qzVeacFTCSBvgXE7/4/uUsSvqCTllMWrCUAHHzOIDn8koz05NQ39Euqikp+PN8jM3UeapHTuthD
 INIegPiYzJGvd7o5gqbih6QuF6FUFDrtgow/5Ci0BLzDtoEWfhD9tvQgoV40Nce/MaX3JZHOiWB
 rCm+z+Ixr65kXiLe1eIiLLWbYxqEM0jtjVcFpmtlsIkeHat2dYN0kUqBb9QRnPShxUahI92KHup
 9gvbYxJHxDFyQnbzIYVA3PwdC3N6x4jorYVc0CxnHIPEN8q8WpbddiWcrknlTkWhE8f85Y180uu
 WOsfDYOUcMXh68U25gVWvhqupn3qby28vr0kkCSd89OXJPVAX12+ITeiPrKcC33YE04P2g==
X-Received: by 2002:a05:600c:8b55:b0:4bd:81fa:b086 with SMTP id
 5b1f17b1804b1-4bd81fab14cmr79466555e9.20.1797283607825; 
 Mon, 14 Dec 2026 13:26:47 -0800 (PST)
Received: from gm-5411 ([94.32.51.130]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd31e9sm906045e9.14.2026.12.14.13.26.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:26:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, gianfranco.mariotti94@gmail.com,
 robh@kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Date: Mon, 14 Dec 2026 22:26:35 +0100
Message-ID: <20261214212635.149556-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-269313@kernel.org>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
 <sashiko-outbox-269313@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:54:48PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Is it safe to power down and reprogram CPLL while CLK_CPLL_MODE in
> CRU_MODE_CON00 is still in normal PLL mode?
>
> On RK628F, CLK_CPLL_MODE resets to 1 and rk628_cru_init() leaves it in
> normal mode, so powering down CPLL here can glitch or halt CPLL-sourced
> clocks (and stall I2C/APB access if pclk_logic runs on CPLL).  For the
> same Rockchip PLL layout, rockchip_rk3036_pll_set_params() switches the
> PLL to slow mode before changing parameters and restores normal mode only
> after PLL_LOCK asserts.
>
> In addition, regmap_write() to the non-hiword-masked CRU_CPLL_CON2
> overwrites bits 31:24 instead of updating only PLL_FRAC_MASK with
> regmap_update_bits().  Also, PLL_PD(1) is written before the divider
> search loop, so if no divider matches, the function still programs
> fbdiv = 0 and clears PLL_PD instead of aborting before touching hardware.

pclk_logic is clocked from GPLL, not CPLL, and Rockchip's rk628_cru.c
reprograms CPLL without touching CRU_MODE_CON00. Moving PLL_PD(1) after
the divider loop and masking CRU_CPLL_CON2 with PLL_FRAC_MASK makes
sense though.

> [Severity: Medium]
> Does rk628f_hdmirx_phy_write() need to wait for the internal I2CM transfer
> to complete before returning?
>
> Writing 1 to HDMI_RX_I2CM_PHYG3_OPERATION starts an asynchronous I2C
> master transaction to the Gen3 PHY.  Without polling for completion (as
> dw_hdmi_phy_i2c_write() does), back-to-back calls or the immediate
> GRF_SW_HDMIRXPHY_CRTL write in rk628f_hdmirx_phy_power_on() can overtake
> an in-flight transfer on a fast host I2C bus and leave the HDMI RX PHY
> misconfigured.

This is the same sequence as hdmirx_phy_write() in Rockchip's driver,
which doesn't poll either. Each register write already goes over the
external 400 kHz I2C bus (~300 us for the three writes), so the internal
PHYG3 access finishes long before the next I2C transaction arrives.

> [Severity: Medium]
> Should the RK628F YCbCr path also set SW_Y2R_EN(1) and clear SW_R2Y_EN(0)
> in GRF_CSC_CTRL_CON?
>
> GRF_CSC_CTRL_CON is hiword-masked, and the RGB path in this function
> explicitly clears SW_R2Y_EN(0), SW_Y2R_EN(0), and SW_FROM_CSC_MATRIX_EN(0).
> Because this write omits bits 0 and 4, SW_Y2R_EN remains 0 after reset or
> after an RGB mode, which can leave YCbCr-to-RGB conversion bypassed and
> produce wrong colors on LVDS output.

SW_Y2R_EN and SW_R2Y_EN are only used for the fixed CSC on RK628D. On
RK628F, SW_FROM_CSC_MATRIX_EN(1) enables the programmable 13-bit matrix
instead (see rk628_post_process.c in Rockchip's 6.12 tree).

> [Severity: High]
> Can unbinding the I2C device while the bridge is attached cause a
> use-after-free of regmap and the other devm-managed resources?
>
> struct rk628 is allocated via devm_drm_bridge_alloc(), so it stays alive
> while attached to an encoder after I2C unbind.  However, regmap, supplies,
> ref_clk, reset_gpio, and rk628_power_off_action() are tied to the I2C
> device devres.  devm_drm_bridge_add() only calls drm_bridge_remove() on
> unbind rather than drm_bridge_unplug(), and the atomic bridge callbacks do
> not guard hardware access with drm_bridge_enter()/drm_bridge_exit():

Most I2C bridge drivers currently just use devm_drm_bridge_add(),
though I can switch to drm_bridge_add() + drm_bridge_unplug() on remove
and guard the hardware callbacks with drm_bridge_enter()/exit() if
preferred by the maintainers.

I'll address the remaining findings in v3.

Best regards,
Gianfranco
