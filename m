Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D8B606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCM6gwsB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDCC010F03D;
	Sat, 12 Dec 2026 18:50:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D940A10F03D
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:50:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B620843820;
 Sat, 12 Dec 2026 18:50:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6650C1F01562;
 Sat, 12 Dec 2026 18:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101404;
 bh=6wo9pGJ1AwvceyVuLtuI6psM4NBwsQAYFDbhKfCXJZc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OCM6gwsBR/oKwEYnOibwE89KMGPlcqqKdXB8KqrS+PS1MddfS6FgWW/34JEtpxkhv
 ixNFm72b6vUIQ5vthGZgZ/mCP+kN4NANgKU8+NPKbv352iDy3dmrPlzHk+3mAZ5pIh
 H2diHBLTQXwN7WTeuGbYaU0v9Ikgw0155ksaSrmUdjOYvDqWJXZYrOlYYDyl9gi2Fm
 75R6VDfJppqI4Lj4Z8Zy1XEio6vKW8cf0uIerCAW92kUuPHq77MomgSKbm5/tCubdR
 Cps8+i4/1MoCft+2Xk2N7A3/4E4dWHVhD9Wg76h0rz/k1NPV1NWRv7f9/1EcoUmhrq
 CgqiF3tMVvQGA==
Message-ID: <sashiko-outbox-265922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 16/23] drm/rockchip: dw_dp: Add system PM support
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-16-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:50:04 +0000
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
- [High] drm/rockchip: dw_dp: race between dw_dp_hpd_work() and
  pm_runtime_force_suspend()
- [Medium] drm/rockchip: dw_dp: race between dw_dp_bridge_oob_notify()
  and system PM
- [Medium] drm/rockchip: dw_dp: 200 ms synchronous resume_early stall
  per unplugged DP port
- [Medium] drm/rockchip: dw_dp loses native DP HPD events across system
  sleep
- [Medium] drm/bridge: dw-dp: double pm_runtime_disable() leaks
  disable_depth
--

commit fac207f72875ef95303fe4c2d2eb011b6cf174d1
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/rockchip: dw_dp: Add system PM support

This commit adds late system sleep PM callbacks to dw_dp_pm_ops using
pm_runtime_force_suspend() and pm_runtime_force_resume() so the DP
controller suspends and restores its state across system sleep.

> diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/=
rockchip/dw_dp-rockchip.c
> index 070d2a92e6c51..85f24128a614a 100644
> --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> @@ -280,6 +280,7 @@ static int dw_dp_rockchip_runtime_resume(struct devic=
e *dev)
> =20
>  static const struct dev_pm_ops dw_dp_pm_ops =3D {
>  	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime_r=
esume, NULL)
> +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_res=
ume)
>  };
> =20
>  static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data =3D {

[Severity: High]
Can dw_dp_hpd_work() access unclocked DP registers while
pm_runtime_force_suspend() is turning the controller off?

dw_dp_irq() schedules dp->hpd_work on the non-freezable system_percpu_wq,
and dp->irq stays enabled until dpm_suspend_late().  Inside
dw_dp_runtime_suspend(), dp->irq is disabled and aux_clk and apb_clk are
gated without flushing or canceling dp->hpd_work.

CPU0 (suspend_late)               CPU1 (kworker)
device_suspend_late()
  pm_runtime_disable()
  pm_runtime_force_suspend()
    dw_dp_runtime_suspend()
      disable_irq(dp->irq)
      clk_disable_unprepare(...)
                                  dw_dp_hpd_work()
                                    PM_RUNTIME_ACQUIRE_AUTOSUSPEND(...)
                                    // RPM_TRANSPARENT returns 0
                                    dw_dp_aux_transfer() <-- unclocked MMIO

Because PM_RUNTIME_ACQUIRE_AUTOSUSPEND() passes RPM_TRANSPARENT,
rpm_resume() returns 0 without resuming the controller whenever
dev->power.disable_depth > 0.  If dw_dp_hpd_work() is already running when
pm_runtime_force_suspend() executes, clocks are gated underneath it as
well.

Accessing DP registers after clocks and the VO0 power domain are disabled
can cause a bus hang or SError on RK3588/RK3576, or hang
dw_dp_aux_transfer() waiting on a disabled IRQ.

[Severity: Medium]
Can an asynchronous USB-C OOB HPD notification in dw_dp_bridge_oob_notify()
race with pm_runtime_force_suspend() and pm_runtime_force_resume()?

The Type-C DP altmode driver runs dp_altmode_work() on the non-freezable
system_percpu_wq with no system PM synchronization.  Like dw_dp_hpd_work(),
dw_dp_bridge_oob_notify() relies on PM_RUNTIME_ACQUIRE_AUTOSUSPEND(), which
does not resume the device or wait for an in-progress force-resume while
runtime PM is disabled across suspend_late through resume_early.

CPU0 (suspend_late)               CPU1 (kworker)
device_suspend_late()
  pm_runtime_disable()
  pm_runtime_force_suspend()
    dw_dp_runtime_suspend()
      clk_disable_unprepare(...)
                                  dp_altmode_work()
                                    dw_dp_bridge_oob_notify()
                                      PM_RUNTIME_ACQUIRE_AUTOSUSPEND(...)
                                      // RPM_TRANSPARENT returns 0
                                      regmap_read_poll_timeout(...)
                                        <-- unclocked DW_DP_HPD_STATUS read

Polling DW_DP_HPD_STATUS with apb_clk and the power domain off risks a bus
hang or SError.

During pm_runtime_force_resume(), dw_dp_runtime_resume() also reads
dp->usbc_hpd without locking and calls hpd_sw_cfg(), which can race with a
concurrent dw_dp_bridge_oob_notify() and overwrite a newer HPD state with a
stale value.

[Severity: Medium]
Will this add a synchronous 200 ms stall to dpm_resume_early() for every
unplugged native DisplayPort controller?

On non-USB-C boards, dw_dp_bridge_attach() holds a runtime PM reference
permanently, so usage_count is 2 during suspend_late.
pm_runtime_force_suspend() therefore sets needs_force_resume =3D true and
forces dw_dp_runtime_resume() to run during dpm_resume_early().

Because async suspend is not enabled on this device, dpm_resume_early()
runs synchronously on the main resume thread and hits the unconditional
200 ms HPD_HOT_PLUG poll in dw_dp_runtime_resume().  With no monitor
attached, HPD_HOT_PLUG never asserts, delaying every system resume by
200 ms per unplugged port (up to 400 ms on RK3588 with two controllers).

[Severity: Medium]
Are native DisplayPort plug and unplug events during system sleep lost on
resume?

When pm_runtime_force_resume() runs dw_dp_runtime_resume() on a non-USB-C
port, dw_dp_runtime_resume() polls DW_DP_HPD_STATUS and unconditionally
clears HPD_HOT_PLUG before calling enable_irq(dp->irq).  A monitor plugged
in during sleep has its hotplug interrupt swallowed, and a monitor
unplugged during sleep generates no unplug transition when the controller
powers back up.

Because dw-dp advertises DRM_BRIDGE_OP_HPD and does not implement
hpd_enable, drm_mode_config_helper_resume() -> drm_kms_helper_poll_enable()
skips polling the connector.  A newly attached display stays blank and a
disconnected one remains stuck as connected until re-plugged.

Notifying HPD on system resume, as dw_hdmi_qp_rockchip_resume() does with
dw_hdmi_qp_hpd_notify(), would recover plug state changes across sleep.

[Severity: Medium]
Do the new system sleep callbacks silently become no-ops after a driver
re-probe or unbind/rebind due to a leaked pm_runtime disable_depth?

dw_dp_probe() registers both devm_pm_runtime_enable(dev) and
devm_add_action_or_reset(dev, dw_dp_force_suspend, dp).  On teardown (such
as a late probe failure, sysfs unbind/rebind, or
CONFIG_DEBUG_TEST_DRIVER_REMOVE), dw_dp_force_suspend() calls
pm_runtime_force_suspend() -> pm_runtime_disable(), and then
devm_pm_runtime_enable()'s cleanup calls pm_runtime_disable() a second
time, leaving dev->power.disable_depth at 2.

pm_runtime_reinit() does not reset disable_depth, so on re-probe
devm_pm_runtime_enable() only decrements it from 2 to 1 and runtime PM
stays disabled.  dw_dp_probe() then falls back to calling
dw_dp_runtime_resume() manually while runtime_status stays RPM_SUSPENDED,
causing both pm_runtime_force_suspend() and pm_runtime_force_resume() to
return early without suspending clocks/IRQ or restoring USB-C HPD state.

Using raw pm_runtime_enable() alongside dw_dp_force_suspend() (or avoiding
pm_runtime_force_suspend() in the devm cleanup when using
devm_pm_runtime_enable()) would keep disable_depth balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D16
