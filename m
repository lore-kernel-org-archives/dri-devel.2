Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B684606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NbPadkbX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED51610F8AB;
	Mon, 14 Dec 2026 17:24:50 +0000 (UTC)
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EE8F10F667
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:01:19 +0000 (UTC)
Received: by mail-pi2-f7.google.com with SMTP id
 41be03b00d2f7-ce1babedddaso432617a12.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797256878; x=1797861678; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
 b=NbPadkbXZztDwGTsUfxWYGkeoUCgiCGU+Y3JTw4AQYIpIMFNm15UE5AkA+kO7DWWRk
 YuP/jUp0uXR3PpKVHmvxTexm765WLbVTeBDGKrx4IqGKyRWJhe2vjYIPOlUdqsqefx5i
 wMJo6FXauTuHyE+WOCs7cmHAk+buCC0ejoA48y9GQXrd+NZBD1RMFYD6L+3RsvI9p8Vf
 oBD/jiyM5bTXBLkMEFOkVeVEWM+IE57e8i7AD+7ickuB5vG/s3CPmdEawl4LM99Dx6dx
 gRxekKm1Lzd5Qvn/eaYytQ976Z2s24DAf9f0oY+h4UQ0r6ZeROU2V5/s7jJdex0ts50f
 Mu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256878; x=1797861678;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
 b=CPDA47m2ZTsX7fAN05zvpPS1CwZNRhcDoGaLWxBDKE5RxPZim1Nmgnq9OEF8qRwHas
 vRxgZdAkEuiS4SPKAv/8K63lx+LpC6jlJ9aF/JtJi3Z+T9vto/NTXxYf+Wlxchez70Vv
 rsHAsnNKhDqa72glkRs+ta6fZaql0FMEHIdeq2OeT/vftBMVsjJrvqCzESABbscY+Xtn
 ac2uWhUvjHYNA6O04feuidvFThcfTYKxoZI5fdoBztYmouaVOGcSuiNVR/zVarM3V2s0
 WPxzrMbgskBclx1/c403N4vRS4sj5rin1tJ/XxLWwwW9SoVe+CibuBlLLbb7H7DLYJOt
 ooTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHM6SbSODcNDPfzVFfA4FQJ//CA68YOPAP/GdZinYEV3QG4mgO4HUlaKd9ZftbPKtHOOjNBcOr4trQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPrgGuCl/U1mKmQ5upca8XGBe2Bph/TigXKz6egWpjqFDG9Lfb
 FvLtGPX2rICvWuDkWMCR8PPmkoU2iqnTUOujUwHSEDmw3M2BT1Jd/Kof
X-Gm-Gg: AZFdTZcbyud3/V1pUcyJwYkO70YLhtu3D6jCSdjo4c1ebVnO3hkyjTbVUm442SS58im
 9reCFbSh9gQH5hIb4VI47Jp+bvLDCjpaO+1lSGBn3hp4IbAwZykebO72K/vlTqVwR4tyw5SjBPS
 D29BCsSceQgO/mYIuKYm6fD7ErFHniCC32IIlVf20eVvQgkv6FcwHDcDJVO2jm/z3w9Bx4aj2Xe
 XQ329aEKThJ7J09V8Y6y/hsjlnEJvfiLB+g8iJXhsITMaXBvzsniCdw/cri4VViWZw8VvsTr8nx
 ctbdhUKC4tikpkeOLfp+d/txDm0lck6iW4zzKHemjbJWUop/Cw4E7PG3cHDUQ5XHAwXTMK92Z7h
 NFq2x2gIXb+yhbo/Hs4JKwMdBXu+nIvUV4B8+sqNuegXPESGYMmc+8zlgQjyvHma/leBcTGORSZ
 K9YY5iU8slgmv2EV9Vs4cciKZRaIlXbJ7jlkKc1BCRnrjxIldyj5LG0MWgp458Q+GkdSizXjM/u
 cuRRQoH2Uz2rTBg/IfvdDlgaRmUabWAW8Q415/QhuLFh5okvJXQxq2ST9GE7apesTCVGUrxM37C
 kWCRmbMYK/vs36HacIFQEfi3WgM+909QmCEKSG8mte/ynA7vGt8=
X-Received: by 2002:a05:6a00:2e93:b0:8e1:3062:d2c2 with SMTP id
 d2e1a72fcca58-8e9e97178dbmr4532808b3a.27.1797256878237; 
 Mon, 14 Dec 2026 06:01:18 -0800 (PST)
Received: from [0.0.0.0] ([129.126.71.118]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea451741d2sm3645516b3a.34.2026.12.14.06.01.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 06:01:17 -0800 (PST)
Message-ID: <d0ae66b8-582b-4bfa-9e92-ef25d5e04cf2@gmail.com>
Date: Mon, 14 Dec 2026 22:01:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
To: Ronald Claveau <linux-kernel-dev@aliel.fr>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu686@gmail.com>
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 12/13/2026 4:44 AM, Ronald Claveau wrote:
> Some Amlogic PLLs require an explicit enable bit to be set when the
> fractional divider is used.
> 
> Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
> update `meson_clk_pll_set_rate()` to set or clear it depending on
> whether the calculated `frac` value is non-zero.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/clk-pll.c | 3 +++
>   drivers/clk/meson/clk-pll.h | 1 +
>   2 files changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index c7ef84c8a23f..2caca36f7105 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
>   	if (MESON_PARM_APPLICABLE(&pll->frac)) {
>   		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
>   		meson_parm_write(clk->map, &pll->frac, frac);
> +
> +		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
> +			meson_parm_write(clk->map, &pll->frac_mode, !!frac);

For additional context:
   1. On older Amlogic SoCs, DCO-based PLLs supporting fractional 
division or Spread Spectrum (SS) typically have an explicit control bit 
to enable the fractional functionality. Newer SoCs have generally moved 
to VCO-based PLL designs, which do not have this control bit.
   2. The frac_mode bit enables the fractional functionality, which is 
needed in two scenarios:
     - To achieve finer PLL output frequency resolution.
     - To enable Spread Spectrum for EMI reduction, where the fractional 
value is dynamically modulated.

Since our PLL ops do not currently implement set_spread_spectrum() [0], 
setting frac_mode based on whether frac is non-zero is sufficient for 
the current implementation.

However, once SS support is added, this logic will need to be extended 
to account for the SS enable state as well. The condition would be 
conceptually similar to:

if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
     (frac || (MESON_PARM_APPLICABLE(&pll->ss_en) &&
               meson_parm_read(clk->map, &pll->ss_en))))
         meson_parm_write(clk->map, &pll->frac_mode, 1);

In other words, frac_mode must remain enabled when either fractional 
division is in use or SS is enabled.

[1] 
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/clk-provider.h#L293

>   	}
>   
>   	/* If the pll is stopped, bail out now */
> diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
> index 1100bd795056..c8ca0a037413 100644
> --- a/drivers/clk/meson/clk-pll.h
> +++ b/drivers/clk/meson/clk-pll.h
> @@ -24,6 +24,7 @@ struct meson_clk_pll_data {
>   	struct parm en;
>   	struct parm m;
>   	struct parm frac;
> +	struct parm frac_mode;
>   	struct parm l;
>   	struct parm rst;
>   	struct parm current_en;
> 

-- 
Best regards,
Chuan

