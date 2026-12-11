Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A6E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8eKM4RC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1BF110E09E;
	Fri, 11 Dec 2026 10:12:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00EE710E09E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:12:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F41660223;
 Fri, 11 Dec 2026 10:12:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82B21F0093B;
 Fri, 11 Dec 2026 10:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796983968;
 bh=beWvwgu/UmuIgI7dhZ3QzFFiQGYyjrSOWkjXRETb8BQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F8eKM4RCRIhm04JJ/qFda9/qDGMMMd32cuo8uZUMowg8OVOeJLuOxFwYbrH5iTgSD
 K10lLmMMvS6KZ9eqTGA51C+Jvo1NW/GiCknenvzIn3e228s8tKDYSt2W+rYRbFZzh5
 VZE1Al7xaDp6o51xNLmU1I+1HR/yGex3do9luzUnE8D4gRRoj+2krP6vdz+eAeanlN
 8kXjMio7YHf5BxRng78buio/c+AQSJr3BxO84s3KzaBDpW3p78Ma4gwfiQHMo8lWAF
 i2cnkwsZXtoIMaElPMS7n4wbz4ziv88OpQWKKX2lPNSiz+C3HKd/o4pqZyl6oD3mV+
 SDR2ojoKp9rkw==
Message-ID: <sashiko-outbox-263053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/v3d: request the IRQ after the runtime PM resume
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:12:48 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/v3d: v3d_irq_enable() skips core IRQs while v3d->cores is 0
  in probe
- [Medium] drm/v3d: probe runtime_pm_put leaks power/clock under
  CONFIG_PM=3Dn
- [Low] drm/v3d: Fixes trailer cites wrong introducing commit
--

commit b96bf8a8c62b458dcdc31d6f4160954db86b3ad2
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> drm/v3d: request the IRQ after the runtime PM resume
>
> v3d_platform_drm_probe() registers the v3d_irq() handler with IRQF_SHARED
> through v3d_irq_init() before devm_pm_runtime_enable() and
> pm_runtime_resume_and_get() have powered the GPU.  A shared interrupt
> delivered in that window runs the handler on unpowered hardware: the
> status register access itself can fault on ARM64, and when the status
> read reports V3D_INT_FLDONE, v3d_irq_signal_fence() dereferences
> queue->active_job =3D=3D NULL.
>
> Request the interrupt after the runtime PM resume that powers the GPU and
> runs v3d_irq_enable(), so pending interrupts are cleared before the
> handler can be invoked.  Failures after the resume go through
> runtime_pm_put() to undo the pm_runtime_resume_and_get().
>
> The crash seen when the interrupt arrives during the window:
>
>  BUG: KASAN: null-ptr-deref in v3d_irq+0x22e/0x670 [v3d]
>  Read of size 8 at addr 0000000000000128 by task insmod/79
>  Call Trace:
>   <IRQ>
>   v3d_irq+0x22e/0x670 [v3d]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   b244_timer_fn+0x3a/0x50 [b244_forge]
>   __hrtimer_run_queues+0xf0/0x4e0
>   </IRQ>
>
> Fixes: 458f2a712ab42b7d3615208862922dc35fe90ef9 ("drm/v3d: Introduce Runt=
ime Power Management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
Does the Fixes tag point to the right commit?  Moving v3d_irq_init() before
powering the GPU happened in commit ffd7371ed417 ("drm/v3d: Allocate all
resources before enabling the clock"), while 458f2a712ab4 ("drm/v3d:
Introduce Runtime Power Management") left v3d_irq_init() untouched.

Should this be:

  Fixes: ffd7371ed417 ("drm/v3d: Allocate all resources before enabling the=
 clock")

> diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
> index b790be8a7face..0f667720b1f7a 100644
> --- a/drivers/gpu/drm/v3d/v3d_drv.c
> +++ b/drivers/gpu/drm/v3d/v3d_drv.c

[ ... ]

> @@ -403,6 +399,10 @@ static int v3d_platform_drm_probe(struct platform_de=
vice *pdev)
>  			goto gem_destroy;
>  	}
> =20
> +	ret =3D v3d_irq_init(v3d);

[Severity: High]
Has v3d_irq_enable() actually cleared or enabled core interrupts by this
point?  v3d->cores is still 0 during the initial v3d_power_resume() and is
only read from V3D_HUB_IDENT1 later in v3d_platform_drm_probe(), so the
core loops in v3d_irq_enable() execute zero times:

drivers/gpu/drm/v3d/v3d_irq.c:v3d_irq_enable() {
	...
	for (core =3D 0; core < v3d->cores; core++)
		V3D_CORE_WRITE(core, V3D_CTL_INT_CLR, V3D_CORE_IRQS(v3d->ver));
	...
}

With core 0 pending interrupts still uncleared and masked, a latched or
shared core interrupt can still dereference NULL queue->active_job in
v3d_irq_signal_fence(), and core 0 completion interrupts stay disabled
until a later runtime suspend/resume cycle (breaking CONFIG_PM=3Dn).

Probe failures jumping to runtime_pm_put before v3d->cores is set also
skip masking core 0 in v3d_irq_disable().  Initializing the DMA mask and
v3d->cores from V3D_MMU_DEBUG_INFO and V3D_HUB_IDENT1 before enabling
core IRQs and calling v3d_irq_init() would avoid this.

> +	if (ret)
> +		goto runtime_pm_put;

[Severity: Medium]
Does jumping to runtime_pm_put leak the clock and leave the GPU powered on
when CONFIG_PM is disabled?  Under CONFIG_PM=3Dn, v3d_platform_drm_probe()
calls v3d_power_resume() manually just above, while
pm_runtime_put_sync_suspend() at runtime_pm_put is a no-op stub.

An IRQ setup failure or -EPROBE_DEFER from v3d_irq_init() then leaks a
v3d->clk enable reference and frees v3d->pt and v3d->mmu_scratch while the
MMU still references them.  Calling v3d_power_suspend(dev) at runtime_pm_put
under !IS_ENABLED(CONFIG_PM) would match v3d_platform_drm_remove().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211091933.5578=
55-1-yuanfuxie@stu.pku.edu.cn?part=3D1
