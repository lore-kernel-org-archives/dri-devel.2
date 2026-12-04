Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0583606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUEN03F/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D3A4112DD5;
	Fri,  4 Dec 2026 09:29:00 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087DB112E50
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:28:54 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-386d1859e1cso732565eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 01:28:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376533; cv=none;
 d=google.com; s=arc-20260327;
 b=PGN/RzYapx1OZ3kwmyZH8SZiC4FoUFk0UDOkyg8ORz4RhW80nV7LwZbBMwJc9CVKqe
 VXpInUQyaAELJ3hGGL6Meb3QW8J1p45R4vLNQ42tt1WM8TI+0b+CZXy1zjSooIvaxmsg
 mrF/U+BDuheL8YGpWZc8cldKI1EpLOBszIsu0IPZVuJij51P0JNoElzZhnUCF8a2ldtK
 5wvGP4Pc9Qf9zi79gfRCKlbhBtXyzgtDUDPINbKWtO76Cr1b+zzMB/LS1CNlCovocyS2
 BIqM17phBZeQIMA1LHLiIkOGJTMgsC7m0vsW1nHDk4CQFbF4xD4J99wGtfKqxN2DV/U4
 xIVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
 fh=mnn6hFi5iYHqezhU0q2/PWXMBgifjCEBZbMzSUj1GWg=;
 b=re5Uj4ZfYJPttS7cG4lj7VqwyfoDLED8h03dhC8wltz8kzWq3s6OZ/hX7lw+mHz5B0
 xXEx2taCTuJPJ7sRBUzexwz8H8XEfIYMkUThf8F844fqtBwmOO3PL9FFu7eRsoQheizr
 Has3MBIlydG/b9oT/nPB+j103VDwlGg/dbMzEvf4NDpg0a7f/IrAZXGSrC0qZM+2hRS/
 FpT7va1KvdWT6H8X0KJIGCCjo7PRqH14aYxB3FZ8HZzuGoeR4+9mWeRp6I5B4mLr+oJT
 IwGmHhKCvoXEY1Dv+wkNutXXKNSWOGcniCcLVU/43jVQhqSv+k4UuNrxBmnGE5xQJbbT
 SsrQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796376533; x=1796981333; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
 b=UUEN03F/qUAUZy09Gjsn5B4XG5iADMq1h+ZAeziuR/fx6KAjIXY6p10mlksEsZqVku
 Hnd89rs641mSXgYg11F1KRTYDoe06O71T69jSbEJneq8z4Zu65w80FAirtVJM2tyVJM4
 dAD33iWlLCz0iADUc5mec+n70kx6RshtE3BN+Ow2mG+5LEVpA1CPLzRdOUnQ5mYDo5Z6
 6HGXSFWKkXkaFot6AS6H3eBHarASg6z+hi9qVL8JBp2h8eOvUPG+VCtNibt0IpR4xBF8
 ZGxVmJEispVEIuS9h8jAUCx1NuhzDpyUSoYQ0ahIiTPBg6/DrlxrxE81grFlKtZylynH
 CEJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796376533; x=1796981333;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gSRDwDi6ojLeCvY43Sp5wm4WOnjF5EO3xHFwj31b8dE=;
 b=EBbp4ThTuM1niwlaYyNFaBXsDvow/6hGLr/8iRhr/7FLJ84uLtxaoyNKpF+nwrbYJI
 dy1C8sNyUnSgUmA1nobsMqE9ZpuZt3lahRuSzfMf9EPi7tGoEJQ3gAJe8WqDqm+KBTPv
 sJSjAO2yZL1d/zSY3gyb68f5Bz9z8+eBCYyDW0iTKeB2PPrIPow1BZmc99gM3v8GQCKw
 f40m58I9DgiOTL2JrwWZPzZpeANE4ey/prwfHvmWQg7HUxeeuw7aDxMPgZlv83Rxnv8L
 3YbkdnQPzCaW7WVZti6M7OEbI57g09i0z3GIHiIMqr4r0ayXEOHW2yQBP7KdM+sWBM06
 xHtg==
X-Forwarded-Encrypted: i=1;
 AL+hErH+zKL9gCL3+vd/R5Oa6AKYnlrRPQ4etGYi1KZ0TlxRPOVoz9f21E75bU0Xg4b0W+6S11O0H/7oy18=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/WUeTVrkr4kbjhkP6GyRy4EcckwiCvtcSmivP0jCrtMz/zoZuS
 FLFL5QP4hHWrjlngxYvSrMki8wXvCS8+q4aTHuqEZ8DlKoomPAq+oVaqyneWmFBv/EG45IiDDG/
 GJQ/sLp6y0b/paMrGnWUqyTnPmyJkZpg=
X-Gm-Gg: AZFdTZffOuWW6/v6QU5Iuq8QEsiwzDFoeFc7MfYHw4q2PCjh4f0l12qsdEA4+0taJj9
 LeHwEkGVYImMoYWEy8/+4FTp4JooIiekgyGk8gQSEGjJAUqQyjNpI9mw2kv4e8B21HbVumiygNt
 D7lTIEo96ahOdPjKWIS61jLfrBeNhOyLCbfahEeErKdaKPUWY0m9xyJANDL2IEZzTonGr5lpUOt
 ZmX2cAeW8s1XDXuAt38aBKSpJLS5h66VSaOPDOqlFm3+ZNzrznJ3By8HAhzcRZQMi4ur7mSHuSi
 gILu7J6dfzkVkg2wAQLxORnTKW/emG5HV+qeDpcnsZwpSFeVjGV5c2h0W8uobZ/815x1UDfqlpm
 vhuACJ9TEgXieA7KoKLZYUgQ/S/Gl7tmkb/wpy/e1NteU4Jwuj01IouKO7rqnRvPhqdnvkGL9a+
 nyji56xR5GYvHxLWk=
X-Received: by 2002:a05:693c:8096:b0:386:a10b:f709 with SMTP id
 5a478bee46e88-38742db7b14mr4547119eec.21.1796376533080; Fri, 04 Dec 2026
 01:28:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
In-Reply-To: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 4 Dec 2026 10:28:41 +0100
X-Gm-Features: Aa3M54qI-wtJynAot-TJOY6Q-ie4dOMjJ1l78Mo3AZxFlw2vk-bmUPt04T-90rk
Message-ID: <CAH9NwWdRCHXxw-_4_XxdvEnBVNt9oNg027kL8j7JgU86u5PYgg@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Add HWDB entry for VIPPico v3
To: Daniel Drake <ddrake@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel

Thanks for the patch - applied to drm-misc-next.

>
> This is the NPU found in the Amlogic S905D3 SoC.
>
> Feature bits taken from the Khadas common_drivers vendor driver, branch
> khadas-vims-5.15.y head 3a11a86a02e7.
>
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
> This NPU will be supported by Mesa after a few changes:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_hwdb.c | 32 ++++++++++++++++++++++++++++++++
>  1 file changed, 32 insertions(+)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> index 54e353d61be2..666040d48667 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
> @@ -260,6 +260,38 @@ static const struct etnaviv_chip_identity etnaviv_chip_identities[] = {
>                 .minor_features10 = 0x108048c0,
>                 .minor_features11 = 0x00000010,
>         },
> +       {
> +               .model = 0x8000,
> +               .revision = 0x7131,
> +               .product_id = 0x8000001,
> +               .customer_id = 0x99,
> +               .eco_id = 0x2000000,
> +               .stream_count = 8,
> +               .register_max = 64,
> +               .thread_count = 256,
> +               .shader_core_count = 1,
> +               .nn_core_count = 2,
> +               .vertex_cache_size = 16,
> +               .vertex_output_buffer_size = 1024,
> +               .pixel_pipes = 1,
> +               .instruction_count = 512,
> +               .num_constants = 320,
> +               .buffer_size = 0,
> +               .varyings_count = 16,
> +               .features = 0xe0287cac,
> +               .minor_features0 = 0xc1799eff,
> +               .minor_features1 = 0xfefbfadb,
> +               .minor_features2 = 0xeb9d6fbf,
> +               .minor_features3 = 0xedfffced,
> +               .minor_features4 = 0xd30dafc7,
> +               .minor_features5 = 0x7b5ac333,
> +               .minor_features6 = 0xfc8ee200,
> +               .minor_features7 = 0x03fffa6f,
> +               .minor_features8 = 0x00fe0ef0,
> +               .minor_features9 = 0x0088003c,
> +               .minor_features10 = 0x108048c0,
> +               .minor_features11 = 0x00000010,
> +       },
>         {
>                 .model = 0x8000,
>                 .revision = 0x8002,
>
> ---
> base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
> change-id: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
