Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2674B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9fZnwAC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8707A10F046;
	Sat, 12 Dec 2026 18:50:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6296410F046
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:50:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45C52434A7;
 Sat, 12 Dec 2026 18:50:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7771F00936;
 Sat, 12 Dec 2026 18:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101437;
 bh=Rt3JEo4btr0XUorHdrmII5OedJBau5n+EUWVNjnlBWI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=I9fZnwACkT9ShNQWUuudbmaAomJWJveH098pH1vqyT0+C/ZqzPqrUZF8Y1Co4XuIM
 eMWfD+Ku+5b7Am07K3DWs0T8zjgdLyBgFKyIKJvGAL1AguyZF0TBYYwnepcH6CnsfE
 zk2r6rq20qRLwEt7bQW08YG2xp+3yKUqWIqTd43eC5RvmaT8/GV9iRxaXJJyg/nCWI
 rrWq+b8yPt1vJJfEDlAON0qMRZih1eXE5UsSgLbpHsBVOjzYVNTMOIPmDDTKOAQFfY
 AxRQevWB80EFZ202HYMa0ncQXTl87qRhKAO5DvvKEgJJ5CWR4hjFSFGni67sRohqZM
 6X/27ub1JbpTw==
Message-ID: <sashiko-outbox-265924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 14/23] drm/bridge: synopsys: dw-dp: Add Runtime PM
 support
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-14-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:50:36 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/bridge: dw-dp: double pm_runtime_disable() in dw_dp_probe()
- [Medium] drm/bridge: dw-dp: RPM_TRANSPARENT allows unclocked MMIO when
  suspended
- [Medium] drm/bridge: dw-dp: unconditional 200ms HPD_HOT_PLUG poll on
  resume
- [Low] drm/bridge: dw-dp: data race on dp->usbc_hpd during runtime
  resume
- [Low] drm/bridge: dw-dp: unaddressed v12 review on runtime PM and IRQ
  handling
--

commit 2703ce98db9d7a036323831e922f32ec6f2daac1
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Add Runtime PM support

This commit splits dw_dp_probe() into dw_dp_alloc() and dw_dp_probe() and
adds runtime PM suspend/resume helpers and runtime PM acquisitions to the
Synopsys DesignWare DisplayPort bridge driver.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index a8373782e338e..9b3fc19e1f0ee 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -1466,6 +1469,11 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_au=
x *aux,
>  	if (WARN_ON(msg->size > 16))
>  		return -E2BIG;
> =20
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return ret;
> +
>  	reinit_completion(&dp->complete);

[Severity: Medium]
Can PM_RUNTIME_ACQUIRE_AUTOSUSPEND() (and pm_runtime_get_active() with
RPM_TRANSPARENT in the other callbacks) allow unclocked register accesses
when the controller is suspended?

In rpm_resume(), RPM_TRANSPARENT returns 0 without resuming whenever
dev->power.disable_depth > 0, even if runtime_status is RPM_SUSPENDED.
During system suspend, device_suspend() (direct-complete) or
device_suspend_late() disables runtime PM while the device remains
suspended, so a concurrent dw_dp_bridge_oob_notify() or dw_dp_hpd_work()
proceeds to access dp->regmap with apb_clk, aux_clk, and the power domain
off, risking an SError or bus hang.

Calling pm_runtime_set_active(dev) in the !pm_runtime_enabled(dev) fallback
of dw_dp_probe() and using pm_runtime_resume_and_get() or
PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() instead would return -EACCES
when the device is genuinely suspended and disabled.

[ ... ]

> @@ -1679,6 +1687,13 @@ static void dw_dp_bridge_atomic_enable(struct drm_=
bridge *bridge,
>  	struct drm_connector_state *conn_state;
>  	int ret;
> =20
> +	ret =3D pm_runtime_get_active(dp->dev, RPM_TRANSPARENT);
> +	if (ret) {
> +		dev_err(dp->dev, "runtime PM failure\n");
> +		return;
> +	}
> +	dp->pm_active =3D true;
> +
>  	connector =3D drm_atomic_get_new_connector_for_encoder(state, bridge->e=
ncoder);
>  	if (!connector) {
>  		dev_err(dp->dev, "failed to get connector\n");
> @@ -1729,10 +1744,15 @@ static void dw_dp_bridge_atomic_disable(struct dr=
m_bridge *bridge,
>  {
>  	struct dw_dp *dp =3D bridge_to_dp(bridge);
> =20
> +	if (!dp->pm_active)
> +		return;
> +	dp->pm_active =3D false;
> +
>  	dw_dp_video_disable(dp);
>  	dw_dp_link_disable(dp);
>  	bitmap_zero(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
>  	dw_dp_reset(dp);
> +	pm_runtime_put_autosuspend(dp->dev);
>  }

[Severity: Low]
As reported by Laurent Pinchart on v12 [1], why is
pm_runtime_get_active(dp->dev, RPM_TRANSPARENT) used here and in
dw_dp_bridge_attach() instead of the standard pm_runtime_resume_and_get(),
and why is the manual dp->pm_active flag needed on top of reference-counted
runtime PM?

Also, dw_dp_runtime_suspend() and dw_dp_runtime_resume() still manually
toggle dp->irq with disable_irq() / enable_irq() (requiring a second
disable_irq() and dw_dp_enable_irq() devm action in dw_dp_probe()) without
explaining why this is required.  If these are needed, documenting the
rationale in comments or the commit message would help.

[ ... ]

> @@ -1950,11 +1992,18 @@ static void dw_dp_bridge_oob_notify(struct drm_br=
idge *bridge,
>  	u32 value;
>  	int ret;
> =20
> +	dp->usbc_hpd =3D hpd_high;
> +
>  	if (!dp->plat_data.hpd_sw_cfg) {
>  		dev_err_once(dp->dev, "Missing platform handler for OOB HPD handling\n=
");
>  		return;
>  	}
> =20
> +	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(dp->dev, pm);
> +	ret =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (ret)
> +		return;
> +
>  	dev_dbg(dp->dev, "Force HPD connected=3D%s\n", str_yes_no(hpd_high));
>  	dp->plat_data.hpd_sw_cfg(dp->plat_data.data, hpd_high);

[Severity: Low]
Is there a data race on dp->usbc_hpd between dw_dp_bridge_oob_notify() and
dw_dp_runtime_resume()?

CPU0                                CPU1
dw_dp_bridge_oob_notify()           dw_dp_bridge_detect()
  dp->usbc_hpd =3D hpd_high;            ...
  PM_RUNTIME_ACQUIRE_AUTOSUSPEND()    dw_dp_runtime_resume()
                                        hpd_sw_cfg(..., dp->usbc_hpd);
                                          <-- data race

dw_dp_bridge_oob_notify() writes dp->usbc_hpd under
encoder->bridge_chain_mutex before waiting for any in-progress resume, while
dw_dp_runtime_resume() reads it without holding that lock.  The hardware
state converges once dw_dp_bridge_oob_notify() re-applies hpd_sw_cfg() after
resume completes, but the unsynchronized access still triggers KCSAN.

[ ... ]

> +static void dw_dp_force_suspend(void *data)
> +{
> +	struct dw_dp *dp =3D data;
> +
> +	pm_runtime_force_suspend(dp->dev);
> +}

[ ... ]

> +	if (dp->plat_data.autosuspend_delay > 0) {
> +		pm_runtime_use_autosuspend(dev);
> +		pm_runtime_set_autosuspend_delay(dev, dp->plat_data.autosuspend_delay);
> +		ret =3D devm_pm_runtime_enable(dev);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D devm_add_action_or_reset(dev, dw_dp_force_suspend, dp);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (!pm_runtime_enabled(dev)) {

[Severity: High]
Does registering dw_dp_force_suspend() alongside devm_pm_runtime_enable()
call pm_runtime_disable() twice for a single pm_runtime_enable()?

pm_runtime_force_suspend() unconditionally calls pm_runtime_disable(dev) and
leaves runtime PM disabled on return, and pm_runtime_disable_action() from
devm_pm_runtime_enable() then calls pm_runtime_disable() a second time
during devres teardown.

Because pm_runtime_reinit() does not reset dev->power.disable_depth, any
probe failure after this point or driver unbind/rebind leaks disable_depth
by one.  On reprobe, devm_pm_runtime_enable() leaves pm_runtime_enabled(dev)
false, so dw_dp_probe() falls through into the manual resume branch and
runtime PM stays permanently broken for the device until reboot.

[ ... ]

> +	dw_dp_init_hw(dp);
> +
> +	/* Wait for controller HPD debounce */
> +	regmap_read_poll_timeout(dp->regmap, DW_DP_HPD_STATUS, value,
> +				 FIELD_GET(HPD_HOT_PLUG, value), 1000, 200000);
> +	regmap_write(dp->regmap, DW_DP_HPD_STATUS, HPD_HOT_PLUG);
> +
> +	enable_irq(dp->irq);

[Severity: Medium]
Does this unconditional poll on HPD_HOT_PLUG cause a 200ms blocking stall
whenever no rising HPD edge occurs?

HPD_HOT_PLUG is a write-1-to-clear edge bit, so it never asserts when no
sink is connected or when the controller shares a power domain that stays
powered across suspend (such as RK3588_PD_VO0 shared by dp0 and dp1).  This
adds a 200ms stall during boot probe when !pm_runtime_enabled(dev), and
holds global dev->mode_config.mutex and connection_mutex for 200ms on every
dw_dp_bridge_detect() call for an unplugged suspended USB-C port.

On USB-C OOB disconnect while suspended, dw_dp_bridge_oob_notify() sets
dp->usbc_hpd =3D false before resuming, so dw_dp_runtime_resume() drives HPD
low, stalls 200ms polling HPD_HOT_PLUG, and leaves HPD_HOT_UNPLUG uncleared
to fire a spurious interrupt once enable_irq(dp->irq) runs.

[1] https://lore.kernel.org/r/20261122152148.GC2881876@killaraus.ideasonboa=
rd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D14
