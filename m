Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964B0606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E/cCD5J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 067BB10E497;
	Thu,  3 Dec 2026 09:27:07 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D578610E51E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:27:00 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38747f42472so372712eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 01:27:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290020; cv=none;
 d=google.com; s=arc-20260327;
 b=WoiGj08StqL1fplfWEeMA/8/sjHPz2w4wk9OQtwprXF/sITf5+WytlHOum2qx0iVs1
 F7kHbq+PWaaUe4+ZZ5jU6DUABDl74RdrO4TGfGbChz4s36Vuuq/fbsgRAIIGZQi2Immn
 KEjlhvOgscjzBFqrht7Go1RGEe25XhzW3X6zMDnPaYj05upkKUNWa5KqnB9p+ZmDqh7a
 ZpVSEo+yCqu/epo6jyKG+y0vUiHW5BVnLKAwx/Kbp/I9mgxRtgEE45i2GkZW3hRSUY8B
 ys0wQqXK5PgXfnPrFsLYOrAAToD0cUdZ1pLmbHcJ+IMqYgX+CeQGee2U1q6BFZ3hCo0w
 uFYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
 fh=QS8vIBaoktiYt9WWDTABzrFQhZ+2gelIUDkOLL8O6zs=;
 b=mqzlhtcvEnLspLJm9A/Y1jrRr5r4o8rudFwcOpkd+QipnOP0g1f1V+ks999RjP4O/K
 XVyH1pYGWDd2ZY6YuF97+pY3lS5AT2wpcRvPYp9/jTbrWUoM9NH4Hx4xgPjhAQwoDzIC
 Jg8ZHS9obUe29v4N37naH08Y4w6KFJFPi/S6fXVabe2pL23pNH6Z59Tvjk2a0LRnEETJ
 GNZ7tSmqv7EiH8lEwox4yAeBMvcHm3zB+vn8oodnphO3yvwgVCSl7Nc+j/USax94nwKX
 9REemD3KpVLeWnMk0ibO9T5zaMT6PP0O5kLilaJuC0k0bm057P9KIHU3b4zXhI17unPk
 hbvA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290020; x=1796894820; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
 b=0E/cCD5Js0UmsJpuQ9gTfKhb7Ky6PTjtCtPCrLeDIJduzDnE6frBjrc9qHStYHKRFH
 h6V+f0L4B/l7vuHZNqooioxXA0yPs+qZk9LUsmuYVleyLWEG333nEYVSPtp4a+vaGbET
 aYh86cxiVwoI6puODyTM1UUU9ZALoG4m4MWxDrJzdv/ljR2jq3JzBec3ZbAlAaFYP/lh
 lSr/EmNJWJsZWv50EySyMCM3ZlW/mkxbQunB/AMTYgkkc/+M7pscXjO6ivofeftByDd2
 8I0qGS6PF3mszFfc4JCJ6Xvw+xraR04xpJEp250e80YgUfTN1ipmEj58Au6jyLw2VXft
 MWlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290020; x=1796894820;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
 b=mSwvkU/rJ3LQu0hmrOEw7b57SKa52Zwv6RLyXO0Tvh06eavDvSsoPKFE6q2WHojZlU
 TcB+eo2SETjHf61qVP0OkZCS9f6oA+uc6zPbbum7nBDcMrLD28ySJmmLpDVwZb/HVFDn
 es17N5JpjWRYY1R/9LXaXTwOmLXQgJNwRT6OR0wiJ7U86LgRb08Xd8m40MmDZUCX2fpa
 OvDcq4Io186n5Z9aq5JgBk3Y00dazIrIJDXTAcv1BydXWyquagX3f5+VSv6c2Fbx6O9z
 PVjXi3bAg6gcEA0Gw7T28nspPIbjTlu68tGKMr+l8KhtemQimtp2XagdCGqri0Zv7scP
 s+sA==
X-Forwarded-Encrypted: i=1;
 AL+hErED+GID1ORmgAXaroYcu7Bvl039R3SFh2xAA1g7egR5zP540YSvASF3ubbDpFYIMalKpZdBWgoTn4w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8XaxXqn/FqBnP1zLVwf59Q0l7My80YITyscYOvMRxKWVnqsz6w
 Rbf2RXPMvewRdtFJtLeyMXPteOBU1/kCmbgwogr7IvlxF9sPe7D5ADQZNDXNY0anKW64Fb+Cosx
 H5T+3WZzGIx4XtmKjvPl/HdjFcf7cJKQ=
X-Gm-Gg: AZFdTZep/RUKWQF+dsBaq+1bfa+euAmvFHNf1zDdX00+8sQu62E0uC/X60LO+ejHvcR
 Zs06D3BHGd+OG8pd0aE2xqUiIovqcZhcMLn+d+8Hzi9ZFMHMMZ3TuomMcVX65TZnjcS2plgPYtn
 Nwag8M3GJLsRneuDSatzdGBuTZ4xuBdfRXERurmuBCaz7n74f4sY4qDappaLyIoOqM2dGxbzChP
 5+APmM5SHptvxgORQgezBc1f5nrJQk+/ME3rz1OcNlR0nuQxcgO9PhV5kMUokF8/FqjNUXOylLB
 pC+JhLYOsreHszuhLHbvu7FPHi5+6scSlwVC0Ajj4VAtOk2O6VxdQaY75UuI2RlG/k1i/HilnKj
 /UyGK8hu68m03yJJ+ZMfjnqS3q0CVlrteqQDdxbuUZUVMMf02WzcsP7GTi4gj1zt3wMCazQ==
X-Received: by 2002:a05:7023:e41:10b0:1b5:43f6:74ee with SMTP id
 a92af1059eb24-1b5567c1250mr37965581c88.1.1796290019859; Thu, 03 Dec 2026
 01:26:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com>
In-Reply-To: <20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 3 Dec 2026 10:26:48 +0100
X-Gm-Features: Aa3M54oJ4_VVZt5tCQH7xAok5s8bPbSLgsbBsXaKlTwJTEJOq9TOhkaA5XprgWM
Message-ID: <CAH9NwWdwAtfCBwW=O4TcD8vNaOmLzHacW__ccq5CnGxdX73KwA@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: hold the core in reset while runtime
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
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

Thanks for the patch!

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
> the clock running, so handle it together with the clocks. Rename the clock
> helpers accordingly, as they now handle the reset as well. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> This was found while running the MobileNetV1 demo with Teflon on the
> Khadas VIM3 (Amlogic A311D).
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 64 +++++++++++++++--------------------
>  1 file changed, 28 insertions(+), 36 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> index e75dab5e407d..b372f454f676 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -175,29 +175,6 @@ int etnaviv_gpu_get_param(struct etnaviv_gpu *gpu, u32 param, u64 *value)
>         return 0;
>  }
>
> -static int etnaviv_gpu_reset_deassert(struct etnaviv_gpu *gpu)
> -{
> -       int ret;
> -
> -       /*
> -        * 32 core clock cycles (slowest clock) required before deassertion
> -        * 1 microsecond might match all implementations without computation
> -        */
> -       usleep_range(1, 2);
> -
> -       ret = reset_control_deassert(gpu->rst);
> -       if (ret)
> -               return ret;
> -
> -       /*
> -        * 128 core clock cycles (slowest clock) required before any activity on AHB
> -        * 1 microsecond might match all implementations without computation
> -        */
> -       usleep_range(1, 2);
> -
> -       return 0;
> -}
> -
>  static inline bool etnaviv_is_model_rev(struct etnaviv_gpu *gpu, u32 model, u32 revision)
>  {
>         return gpu->identity.model == model &&
> @@ -842,12 +819,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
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
> @@ -1649,7 +1620,7 @@ static irqreturn_t irq_handler(int irq, void *data)
>         return ret;
>  }
>
> -static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
> +static int etnaviv_gpu_clk_rst_enable(struct etnaviv_gpu *gpu)

I am not a big fan of this rename. etnaviv_gpu_clk_rst_enable(..)
reads now like "enable the reset",
but it does the opposite.

Can you drop the whole _rst rename thing?

>  {
>         int ret;
>
> @@ -1669,8 +1640,26 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         if (ret)
>                 goto disable_clk_core;
>
> +       /*
> +        * 32 core clock cycles (slowest clock) required before deassertion
> +        * 1 microsecond might match all implementations without computation
> +        */
> +       usleep_range(1, 2);
> +
> +       ret = reset_control_deassert(gpu->rst);
> +       if (ret)
> +               goto disable_clk_shader;
> +
> +       /*
> +        * 128 core clock cycles (slowest clock) required before any activity on AHB
> +        * 1 microsecond might match all implementations without computation
> +        */
> +       usleep_range(1, 2);
> +
>         return 0;
>
> +disable_clk_shader:
> +       clk_disable_unprepare(gpu->clk_shader);
>  disable_clk_core:
>         clk_disable_unprepare(gpu->clk_core);
>  disable_clk_bus:
> @@ -1681,8 +1670,11 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         return ret;
>  }
>
> -static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
> +static int etnaviv_gpu_clk_rst_disable(struct etnaviv_gpu *gpu)
>  {
> +       /* The core may lose power: keep it in reset until it is clocked again */
> +       reset_control_assert(gpu->rst);
> +
>         clk_disable_unprepare(gpu->clk_shader);
>         clk_disable_unprepare(gpu->clk_core);
>         clk_disable_unprepare(gpu->clk_bus);
> @@ -1817,7 +1809,7 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
>                 goto out_workqueue;
>
>         if (!IS_ENABLED(CONFIG_PM)) {
> -               ret = etnaviv_gpu_clk_enable(gpu);
> +               ret = etnaviv_gpu_clk_rst_enable(gpu);
>                 if (ret < 0)
>                         goto out_sched;
>         }
> @@ -1863,7 +1855,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
>                 pm_runtime_put_sync_suspend(gpu->dev);
>         } else {
>                 etnaviv_gpu_hw_suspend(gpu);
> -               etnaviv_gpu_clk_disable(gpu);
> +               etnaviv_gpu_clk_rst_disable(gpu);
>         }
>
>         if (gpu->mmu_context)
> @@ -2013,7 +2005,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
>
>         gpu->state = ETNA_GPU_STATE_IDENTIFIED;
>
> -       return etnaviv_gpu_clk_disable(gpu);
> +       return etnaviv_gpu_clk_rst_disable(gpu);
>  }
>
>  static int etnaviv_gpu_rpm_resume(struct device *dev)
> @@ -2021,7 +2013,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
>         struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
>         int ret;
>
> -       ret = etnaviv_gpu_clk_enable(gpu);
> +       ret = etnaviv_gpu_clk_rst_enable(gpu);
>         if (ret)
>                 return ret;
>
> @@ -2029,7 +2021,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
>         if (gpu->state == ETNA_GPU_STATE_IDENTIFIED) {
>                 ret = etnaviv_gpu_hw_resume(gpu);
>                 if (ret) {
> -                       etnaviv_gpu_clk_disable(gpu);
> +                       etnaviv_gpu_clk_rst_disable(gpu);
>                         return ret;
>                 }
>         }
>

We could also keep etnaviv_gpu_reset_deassert(..) and do the following:

static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
{
        ...
        ret = clk_prepare_enable(gpu->clk_shader);
        if (ret)
                goto disable_clk_core;

        ret = etnaviv_gpu_reset_deassert(gpu);
        if (ret) {
                dev_err(gpu->dev, "GPU reset deassert failed\n");
                goto disable_clk_shader;
        }

        return 0;

disable_clk_shader:
        clk_disable_unprepare(gpu->clk_shader);
disable_clk_core:
        ...
}

and

static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
{
        int ret;

        /* The core may lose power: keep it in reset until it is
clocked again */
        ret = reset_control_assert(gpu->rst);
        if (ret)
                dev_err(gpu->dev, "GPU reset assert failed: %d\n", ret);

        clk_disable_unprepare(gpu->clk_shader);
        ...
        return 0;
}

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
