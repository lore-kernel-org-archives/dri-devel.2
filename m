Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E33606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kviLkieH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F51B10E8CA;
	Fri, 25 Dec 2026 23:44:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A39310E8CA
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:44:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C768560CBF;
 Fri, 25 Dec 2026 23:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61BFA1F000D9;
 Fri, 25 Dec 2026 23:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798242243;
 bh=XOvXcJ8MKl42XVJvd/RZjU/qhkOVAnjAEyBzJOjgIC4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kviLkieH3ZuLoShy+438KMXyrJmbMGmi4lVAKF8Mlmsv6c05WQyGg1oofQrzoqTT+
 wok32YdyfGNRSaD7m3cD0bRwEkbhfEIyQ65kIcTkV6+d6vvby2/6IbUec7ozg3Dab5
 WHoaI5n8P59rUBKkSxuojEzvI1//zkEzLax/YCob1UzSrbYHBbaS2jZNuoJAKbpelb
 QFs6IguRjZo16kfHuY1vgJmAbd3rddvHrOoQHay9lE7MONLoemVrTwQwM0k8wufbXl
 Er5NViXYS66jnz4bjFlQF1rexnDTLVP40KzSoYVt2tZW+2TNNoRbfinjiwLK6LSrmP
 fj7slctfi6ofw==
Message-ID: <sashiko-outbox-288530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] drm/msm/dp: keep PHY initialized while plugged
 across link unprepare
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232936.23323-4-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
 <20261225232936.23323-4-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:44:02 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: unlocked PHY and plugged access in runtime PM
  callbacks
- [Low] drm/msm/dp: Fixes trailer cites code-move commit 1bda647ce61b
--

commit 38c519314c4c41b5647a759676fed654a9de4374
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

> drm/msm/dp: keep PHY initialized while plugged across link unprepare
>
> When a DisplayPort output is disabled while the monitor stays plugged in
> (such as DPMS off), msm_dp_display_unprepare() calls
> msm_dp_display_host_phy_exit() whenever sink_count !=3D 0. That leaves the
> PHY uninitialized while dp->plugged and AUX transfers remain enabled, so
> subsequent AUX reads from IRQ_HPD or connector detection time out. On
> the sink_count =3D=3D 0 path, msm_dp_ctrl_reinit_phy() and
> msm_dp_ctrl_deinitialize_mainlink() also skipped msm_dp_ctrl_phy_reset(),
> causing spurious DP_INTR_PLL_UNLOCKED interrupts.
>
> Coordinate PHY lifecycle with link_ready under dp->plugged_lock:
> - In msm_dp_display_unprepare() and on stream-prepare failure, replace
>   the sink_count split and msm_dp_ctrl_reinit_phy() with a full
>   host_phy_exit() + host_phy_init() cycle whenever dp->plugged or is_edp
>   is set, and pulse msm_dp_ctrl_phy_exit()/init() in
>   msm_dp_ctrl_deinitialize_mainlink().
> - In msm_dp_hpd_unplug_handle(), only exit the PHY when !link_ready and
>   !is_edp, and keep PHY init/exit balanced across runtime PM suspend and
>   resume.
> - Unwind phy_power_on() (and re-init the PHY so AUX stays powered) if
>   enabling mainlink clocks fails, and gate mainlink teardown on
>   ctrl->link_clks_on.
>
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_d=
isable to display_unprepare")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

[Severity: Low]
Should Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from
display_disable to display_unprepare") be replaced with:

  Fixes: f21c8a276c2d ("drm/msm/dp: handle irq_hpd with sink_count =3D 0 co=
rrectly")

It only moved the existing sink_count =3D=3D 0 teardown block verbatim from
msm_dp_display_disable() into msm_dp_display_unprepare().

The sink_count =3D=3D 0 PHY reinit/exit split originated in f21c8a276c2d
("drm/msm/dp: handle irq_hpd with sink_count =3D 0 correctly"), and
msm_dp_ctrl_deinitialize_mainlink() omitting phy_reset came from
231a04fcc6cb ("drm/msm/dp: deinitialize mainlink if link training failed").

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index ed271d52f20d6..fdaf91bcfbc94 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -1450,10 +1451,9 @@ static int msm_dp_pm_runtime_suspend(struct device=
 *dev)
> =20
>  	disable_irq(dp->irq);
> =20
> -	if (dp->msm_dp_display.is_edp) {
> -		msm_dp_display_host_phy_exit(dp);
> +	msm_dp_display_host_phy_exit(dp);
> +	if (dp->msm_dp_display.is_edp)
>  		msm_dp_aux_hpd_disable(dp->aux);
> -	}
>  	msm_dp_display_host_deinit(dp);
> =20
>  	return 0;
> @@ -1469,12 +1469,15 @@ static int msm_dp_pm_runtime_resume(struct device=
 *dev)
>  	 *
>  	 * for DP, only host controller is enabled here.
>  	 * HPD block is enabled at msm_dp_bridge_hpd_enable()
> -	 * PHY will be enabled at plugin handler later
> +	 * PHY will be enabled at plugin handler later, or restored here
> +	 * across system suspend if a sink is already plugged in
>  	 */
>  	msm_dp_display_host_init(dp);
>  	if (dp->msm_dp_display.is_edp) {
>  		msm_dp_aux_hpd_enable(dp->aux);
>  		msm_dp_display_host_phy_init(dp);
> +	} else if (dp->plugged) {
> +		msm_dp_display_host_phy_init(dp);
>  	}
> =20
>  	enable_irq(dp->irq);

[Severity: Medium]
Can msm_dp_pm_runtime_suspend() and msm_dp_pm_runtime_resume() race with
out-of-band hotplug on dp->phy_initialized and dp->plugged?

All other accesses to dp->plugged and dp->phy_initialized hold
dp->plugged_lock, but the runtime PM callbacks access them unlocked.

System sleep uses pm_runtime_force_suspend(), which calls
pm_runtime_disable() and invokes msm_dp_pm_runtime_suspend() directly.
pm_runtime_disable() only waits for in-flight PM transitions, not for
callers already past pm_runtime_resume_and_get().

USB-C DP AltMode runs dp_altmode_work on the non-freezable system_wq
without PM suspend callbacks, delivering events via
drm_connector_oob_hotplug_event() and bypassing both dp->irq and
drm_bridge_hpd_disable():

CPU0 (system suspend)             CPU1 (system_wq: dp_altmode_work)
drm_mode_config_helper_suspend()
  ... -> msm_dp_display_unprepare()
    link_ready =3D false
    (phy_initialized stays true)
                                  drm_connector_oob_hotplug_event()
                                    ... -> msm_dp_bridge_hpd_notify()
                                      pm_runtime_resume_and_get()
                                      lock(&dp->plugged_lock)
pm_runtime_force_suspend()
  pm_runtime_disable()
  msm_dp_pm_runtime_suspend()
    msm_dp_display_host_phy_exit()
      if (dp->phy_initialized)      msm_dp_hpd_unplug_handle_locked()
                                      if (!link_ready && !is_edp)
                                        msm_dp_display_host_phy_exit()
                                          if (dp->phy_initialized)
        phy_exit(phy)                       phy_exit(phy) <-- double exit
        dp->phy_initialized =3D false         dp->phy_initialized =3D false

phy_exit() unconditionally decrements phy->init_count, so a double call
drops init_count from 1 to -1.  The next phy_init() then skips
phy->ops->init(), leaving external DisplayPort broken until reload or
reboot.

msm_dp_pm_runtime_resume() has the same unlocked race when reading
dp->plugged and calling msm_dp_display_host_phy_init() against
concurrent out-of-band hotplug events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232936.2332=
3-1-gianfranco.mariotti94@gmail.com?part=3D3
