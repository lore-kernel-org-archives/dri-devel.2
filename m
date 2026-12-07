Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FFD606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5ytVPSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04BC710F319;
	Mon,  7 Dec 2026 12:35:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 891DD10F31B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:35:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4479541333;
 Mon,  7 Dec 2026 12:35:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193C81F00A10;
 Mon,  7 Dec 2026 12:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796646925;
 bh=A5Tl3KcckSJwEywv6WvNwqJmiKxG8KGIJ2nsOOiqC90=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X5ytVPSpPrARNi/itnqPGsFUTgNtiNxkmYLnojvpMbLsyuqQFBH/Y3EnKhE2cGcJY
 5yvZANT58pkAIu/PP3BaHdb6HZFQ2yV6N9JQNHLouGdBP8I5zUAC5jQzfLt1o0GKrO
 QsjEwQwrIwXJWcpoHwfytNcJCZKA4i8XkAm79m/0albZO3TNFw4J4hFfZLJLWBy8pX
 tidc3Zz2baJ8wunMyaxbHcsg8uO9zRRTlhD5dTdOPU3OaF6YQJIKs19mL906jMJnsK
 XHJ6nlE8a1HkwTYsxnICRbElTFJL2cX+DbXfLwIujIKBk+b9hqy/YcJKOejajeSG0h
 SMF0UPp+VAnJg==
Message-ID: <sashiko-outbox-254028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/21] drm/bridge: analogix_dp: Move IRQ
 enable/disable to bind/unbind
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-17-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-17-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:35:24 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/bridge: analogix_dp: unconditional IRQ_HANDLED risks IRQ
  storm
- [High] drm/bridge: analogix_dp: IRQ left enabled across system suspend
  races MMIO
- [Medium] drm/bridge: analogix_dp: IRQ left enabled across
  pm_runtime_force_suspend()
--

commit 07c9991909c18a9eb8127ef432a6f5d1ecee0a70
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Move IRQ enable/disable to bind/unbind

This commit moves enable_irq()/disable_irq() from the bridge enable/disable
paths to analogix_dp_bind()/analogix_dp_unbind().  It also removes the
hardirq handler in favor of a threaded-only handler that takes a runtime PM
reference when using native HPD.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 7feb9dcdcf00c..e89c690984508 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -700,25 +700,17 @@ static int analogix_dp_enable_scramble(struct analo=
gix_dp_device *dp,
>  	return ret < 0 ? ret : 0;
>  }
> =20
> -static irqreturn_t analogix_dp_hardirq(int irq, void *arg)
> -{
> -	struct analogix_dp_device *dp =3D arg;
> -	irqreturn_t ret =3D IRQ_NONE;
> -	u32 irq_type;
> -
> -	irq_type =3D analogix_dp_get_irq_type(dp);
> -	if (irq_type)
> -		ret =3D IRQ_WAKE_THREAD;
> -
> -	return ret;
> -}
> -
>  static irqreturn_t analogix_dp_irq_thread(int irq, void *arg)
>  {
>  	struct analogix_dp_device *dp =3D arg;
>  	u32 irq_type;
>  	bool hpd_detected;
> =20
> +	if (!dp->hpd_gpiod) {
> +		if (pm_runtime_resume_and_get(dp->dev))
> +			return IRQ_HANDLED;
> +	}
> +
>  	irq_type =3D analogix_dp_get_irq_type(dp);
>  	if (!dp->hpd_gpiod && irq_type)
>  		analogix_dp_clear_hotplug_interrupts(dp, irq_type);

[ ... ]

> @@ -734,6 +726,9 @@ static irqreturn_t analogix_dp_irq_thread(int irq, vo=
id *arg)
>  			drm_helper_hpd_irq_event(dp->drm_dev);
>  	}
> =20
> +	if (!dp->hpd_gpiod)
> +		pm_runtime_put_autosuspend(dp->dev);
> +
>  	return IRQ_HANDLED;
>  }

[Severity: High]
Can returning IRQ_HANDLED unconditionally here cause an interrupt storm on
level-triggered native DP interrupts?

Before this change, analogix_dp_hardirq() returned IRQ_NONE when irq_type
was zero.  Now, returning IRQ_HANDLED when pm_runtime_resume_and_get()
fails or when irq_type is zero leaves an asserted IRQ_TYPE_LEVEL_HIGH line
uncleared while irq_thread_fn() still increments desc->threads_handled.

That defeats note_interrupt() spurious-IRQ shutoff, so unmasking the
IRQF_ONESHOT line immediately re-triggers the interrupt and livelocks the
CPU.  Returning IRQ_NONE when pm_runtime_resume_and_get() fails or when
!dp->hpd_gpiod && !irq_type would keep spurious-IRQ detection working.

[ ... ]

> @@ -1195,8 +1189,6 @@ static void analogix_dp_bridge_disable(struct drm_b=
ridge *bridge)
>  	if (dp->dpms_mode !=3D DRM_MODE_DPMS_ON)
>  		return;
> =20
> -	disable_irq(dp->irq);
> -
>  	analogix_dp_set_analog_power_down(dp, POWER_ALL, 1);
> =20
>  	pm_runtime_put_sync(dp->dev);

[Severity: High]
Does removing disable_irq() here allow analogix_dp_irq_thread() to perform
unclocked MMIO while system suspend gates the DP clocks?

Both rockchip_dp_pm_ops and exynos_dp_pm_ops use DEFINE_RUNTIME_DEV_PM_OPS,
so dpm_suspend() calls pm_runtime_force_suspend() before
dpm_suspend_noirq() calls suspend_device_irqs().  pm_runtime_disable() does
not wait for active runtime PM users to finish:

CPU0                              CPU1
dpm_suspend()                     analogix_dp_irq_thread()
  pm_runtime_force_suspend()        pm_runtime_resume_and_get()
    pm_runtime_disable()
    analogix_dp_suspend()
      phy_power_off()
      clk_disable_unprepare()
                                    analogix_dp_get_irq_type()
                                      readl(...)  <-- unclocked MMIO

On Rockchip and Exynos SoCs, reading or writing controller registers with
dp->pclk and dp->clock gated can trigger an external abort (SError) or hang
the bus.

[ ... ]

> @@ -1607,6 +1599,8 @@ int analogix_dp_bind(struct analogix_dp_device *dp,=
 struct drm_device *drm_dev)
>  		goto err_unregister_aux;
>  	}
> =20
> +	enable_irq(dp->irq);
> +
>  	return 0;

[Severity: Medium]
With dp->irq kept enabled across bind/unbind, can an interrupt arriving
while force-suspended also bypass pm_runtime_resume_and_get()?

When usage_count is greater than 1 during pm_runtime_force_suspend() (for
example once commit "drm/bridge: analogix_dp: Manage pm runtime and IRQ for
native HPD pin detection" holds a bind-lifetime reference on RK3576 and
RK3588), pm_runtime_need_not_resume() is false.

pm_runtime_force_suspend() then sets needs_force_resume and leaves
runtime_status and last_status as RPM_ACTIVE even though clocks are off.

If dp->irq fires before suspend_device_irqs() or after resume_device_irqs()
(before pm_runtime_force_resume()), rpm_resume() sees disable_depth > 0
with both statuses RPM_ACTIVE and returns 1, so pm_runtime_resume_and_get()
returns 0 and analogix_dp_irq_thread() accesses unclocked DP registers.

Disabling and synchronizing dp->irq before gating clocks in system suspend
(or in HPD disable/enable) would close both unclocked MMIO windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D16
