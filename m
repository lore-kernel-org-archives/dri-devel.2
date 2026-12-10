Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A3C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avkwnu4Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF33F112F16;
	Thu, 10 Dec 2026 21:50:58 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D550112F16
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:50:48 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b546061d58so685256c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939447; cv=none;
 d=google.com; s=arc-20260327;
 b=eALPpD9iOTGuGIKYwo19AJmOJF5zrqI4B1Susa06sKdDHRMMkcKt1p+hoB7+OQ4T2R
 aOoEJvHhBYEsNoYt0dl7Tsi71pudzLuDUvtJqkxnH/g48tFDithcR9FlvEg2uaPNhN/r
 wzGyBdZ46e6gX3fPp0go3GGozJtYEK0PJvHY19fM08Mm/iiE9j/ps49RXGjwkJB9+EEN
 WzbVutWtiqeIvYV/TaBH+pdkVvkD8J+fd4KjFMTWA/An8ruPQJJCNy/4o02mtZeHNJoQ
 C+Uxjm4rUt3HyzQRhQb47vmmZFswLPHfPjnE8k6MrmA4RTGT4IwFb+jVzKXBW8JuwCOK
 sU5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
 fh=WzWavAznNjEV/OJbuG/Cu67Kacu2u7eyEQnyemMke9w=;
 b=T1/toq/YjDchyB+kBtz+aHZqH0KyFAbASv2Itt2D7yK01t5Ynqb9PSpqm6hxT3bg/s
 LJn+YwT5XKb1NswAEmHSUTjjdZ0cQAFYs2QZi9c0rv0aIU38e/+GMN2Yg2lwMQmc9XZs
 e5jfdXK2tL3rG5+MZDekVDH7XJoipCpk6k8WDwew8U87m9nc9qjfQTd/yKmCi30EDORg
 pe/aV/B7SKGcgv1rUjkDCWRSNN5tLYvKvqCSOd52/OIZqek8nblO6emvnD+/DMbh08nG
 t5iSLvZmrjAR48cNGD3gq1ESIzklmAfJHIyE1QNIkiCRuk/xX2URjwq9enrI7id5/VA0
 qV0Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796939447; x=1797544247; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
 b=Avkwnu4QHsQ9Xl2u6ZQZVTcVjogPo6mwqSBe0Df6Wwmq1g6C1FEnXJd1RhDDgLm1nh
 g2SzX3nxLqUYw1I4VwajWi2b7ULKxbPmbRL0vSFnSPw7f4J9kokx3OUOm50NWhH0qjIR
 HoI23JW5zCKnMJtu4hx5MDbZjjIh2VjvOLeIWtzY4RBP+a/dLE5hl9VIsfnntRqo22q6
 lzhqQ7nvsDcZ6hhuG4dZzv1ARj1/Wx4OPjTEQIJzVDFZcHutv+cKV1+q1e0KgEQTmwpl
 h7dZnMkICouIPSch6JgOEhRn8XFZfWcLVwh1HMCAyjG1PAxEqIErcTiO94JdBAXt6HcF
 4kyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939447; x=1797544247;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
 b=Wup7QucOwahjW+c5JjXyKHxLdK5x9NtjuljKe7+sgCio8o9kA/1LJ+mxFDZAqJya24
 agxpCOk7eaQ01R7SloqUmp1teZw+I6ZBIZIcINlPlg6tY9AYq7fOemZKNULBNniAGjdE
 yVrb6AGJ1sxcQAhd4wdjjrCzbYs/OvKisAZhANAnHtiLkW6JuhFBMMCC4wCjQsdq5vFH
 jlnZzFuaKU9JRzs6xbFw+ImOSEhxOMVfuGSh/ZAIcvfQctx8zwcCC//FUmjpFRo6d4D9
 RZrOvapxzb8LY8DXTQ0yMpVGlpie965+s65g8SlbrRjE8HYG3zCZHit/OSJLzxnwl6AC
 uWgg==
X-Forwarded-Encrypted: i=1;
 AL+hErHAVlITSMhLPGcnMND/b1fZE36aNFnpF4/3FY4dbyg0embcpTsD12vyfK/vuc79HzT3zafV7m8s6aM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCfjR7l2ybwrHHsDCWix7uC6q98evwb3ktN3vvRnGnXDXCqRAu
 RqQUVzFhgwB+lFRgqhak1KSJHQmbllnk2FwaSbY2hghJKNuJ9vHZIA9otwyUwRQFBgXMDANUTE6
 i5HP38TE5yJNkFf3YXf2n0SMC5/0z1AE=
X-Gm-Gg: AZFdTZfO1M9zozP3uDHFAnnd3ZwYhTpkjUOPOUtEObJsSW5E9HccmZXkkC7+1sxvKDH
 8l5uRXXdLrrJ+KjYzVnuKESAu6z+hgFooGWMQMqfYeToi0+0mt7y4sUvr9+AKZJe6obNZMTh7aO
 P/YaHNIcH4J8KcGfuuNYoeT5z4ejd+EzjKhfgU37ZxvGfmA5b1SRd7MtUD2DmDEAKamwHq2EQP2
 FN+043vHMr74yRij9oWRl2PTZK5qJz9nDwYbkonngKR9Oq8zbzx4sMhkFo8iM3k6biMDjjXQA7Q
 Lb/Z0qoiuOzNy2pSgsbhJb0PxY6q9BXHZ6HiZmahFW7X4j06BFGIVcO92ySGsBYXpl4ar9rDVKS
 iCf6gUBAAM8Tffo704CN6JDVH5Il7M5e/xne9XGn+din/f/n9IL5cORHJA/alc+HPK3GOJg==
X-Received: by 2002:a05:7300:4306:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-389e35a7231mr500788eec.6.1796939447124; Thu, 10 Dec 2026
 13:50:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
In-Reply-To: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 22:50:34 +0100
X-Gm-Features: Aa3M54rWsYB2yLcruBED0p57vn88fhLzxneG4_SYYBKkDKIZrVmLxhL3Gz89v5k
Message-ID: <CAH9NwWc1o+dDsrVRHi8RyYyzJ1Dap9CxFt+tMefG6wAc9CR-Tg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/etnaviv: hold the core in reset while runtime
 suspended
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 Simon Lenain <simon.lenain@thalesgroup.com>, 
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Kevin Hilman <khilman@baylibre.com>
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

Hi

> The reset is asserted at probe and released once, in etnaviv_gpu_init(),
> and is never asserted again. Runtime suspend only stops the clocks, and the
> power domain may then cut power to the core. On the next runtime resume,
> the domain powers the core up again while the reset is still deasserted.
>
> On the Amlogic A311D NPU, the power domain lifts isolation on a core that
> is out of reset, which locks up the SoC on the first runtime resume after
> a runtime suspend. Toggling the reset again solves the problem.
>
> From an existing comment in the driver, the reset must be deasserted with
> the clock running, so handle it together with the clocks. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Tested-by: Kevin Hilman <khilman@baylibre.com>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> This was found while running the MobileNetV1 demo with Teflon on the
> Khadas VIM3 (Amlogic A311D).
> ---
> Changes in v2:
> - Drop the _rst rename of the clock helpers and keep
>   etnaviv_gpu_reset_deassert() as suggested by Christian
> - rebased on drm-misc-next
> - Link to v1: https://patch.msgid.link/20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> index 2744a2b6e74e..9faf52889922 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -842,12 +842,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
>                 goto pm_put;
>         }
>
> -       ret = etnaviv_gpu_reset_deassert(gpu);
> -       if (ret) {
> -               dev_err(gpu->dev, "GPU reset deassert failed\n");
> -               goto fail;
> -       }
> -
>         etnaviv_hw_identify(gpu);
>
>         if (gpu->identity.model == 0) {
> @@ -1669,8 +1663,14 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         if (ret)
>                 goto disable_clk_core;
>
> +       ret = etnaviv_gpu_reset_deassert(gpu);
> +       if (ret)
> +               goto disable_clk_shader;
> +
>         return 0;
>
> +disable_clk_shader:
> +       clk_disable_unprepare(gpu->clk_shader);
>  disable_clk_core:
>         clk_disable_unprepare(gpu->clk_core);
>  disable_clk_bus:
> @@ -1683,6 +1683,9 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>
>  static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
>  {
> +       /* The core may lose power: keep it in reset until it is clocked again */
> +       reset_control_assert(gpu->rst);
> +
>         clk_disable_unprepare(gpu->clk_shader);
>         clk_disable_unprepare(gpu->clk_core);
>         clk_disable_unprepare(gpu->clk_bus);
>
> ---
> base-commit: 1fc19b0580073a577dd996939b57365958ce7354
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261023-etnaviv-rpm-reset-4259b2c517c4
>
> Best regards,
> --
> Jerome
>

Pushed to drm-misc-fixes.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
