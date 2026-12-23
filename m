Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C71606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiXjVO7j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9063A10E171;
	Wed, 23 Dec 2026 07:50:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24D6D10E171
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:50:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F64761872;
 Wed, 23 Dec 2026 07:50:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C921F000D9;
 Wed, 23 Dec 2026 07:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012239;
 bh=/ooZihKrm+ycW7LQ6OBaOo9SnUEFF9txi8qBzDS6y2A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QiXjVO7j1vINIKd8YACjKOkxTPq+VBYx9Xs/gL43AhbhXxPgWuLlqM8bGk59nccfl
 kYNSxct/wjMEZSu22t/lem/HjR65AaGnz/+b0ZnHxLNw90lsSW9czq5TVQXrUdXj0v
 agnFejtjolwPURcp6AWPSNLFL3B7m82L/3Dwp+TMsMzmUiQ1ur+8V1FcmMtuEDZQKI
 +4ylQHIn7cSBdMTHtX+D3om0qypr96DdvPl3VAKvf4juq/8GZshQcTaEccsSUlOqOv
 wKHrPU41E7N5OxwcuutCFvytNhEsdJL6WI0WfmB2Fg/UEJhl4MJ4Q++FaAdOLibGFz
 dz/mDJeOPsaOg==
Message-ID: <sashiko-outbox-285744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dp: power down the sink before turning off the
 link
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-msm-dp-sink-d3-v1-1-c36ed0ea3736@oss.qualcomm.com>
References: <20261223-msm-dp-sink-d3-v1-1-c36ed0ea3736@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 07:50:38 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/msm/dp: msm_dp_display_downstream_hpd_needs_d0() checks
  only port 0
- [Medium] drm/msm/dp: stale downstream_ports[0] read in
  msm_dp_display_unprepare()
- [Medium] drm/msm/dp: msm_dp_display_prepare_link() leaves sink in D0
  on error
- [Medium] drm/msm/dp: msm_dp_display_unprepare() reads dp->plugged
  without lock
- [Low] drm/msm/dp: missing Fixes trailer for commit 8ede2ecc3e5e
--

commit 64e2b25c0fd5a153f56cdef0c5f1d0569ecf85db
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

> drm/msm/dp: power down the sink before turning off the link
>
> When the DP display is disabled the mainlink is turned off while the
> sink is left in D0, as DP_SET_POWER_D3 is only written when the sink
> count is zero. The sink sees the link go down and raises IRQ_HPD.
>
> On Hamoa and Purwa with an external DP monitor over USB-C, this
> IRQ_HPD is delivered through pmic_glink altmode, which is a wakeup
> source. If it arrives after the system has entered suspend, including
> deep suspend, it wakes the system up again.
>
> Put the sink in D3 before turning off the link whenever it is plugged,
> and set it back to D0 before link training. Keep DPCD 1.1 branch
> devices with downstream HPD in D0, as they may miss downstream hotplug
> while in D3; i915 does the same in downstream_hpd_needs_d0().
>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

[Severity: Low]
This fixes a suspend-wakeup regression introduced when commit 8ede2ecc3e5e
("drm/msm/dp: Add DP compliance tests on Snapdragon Chipsets") dropped the
dp_link_psm_config(..., true) call on disable.  Should this include:

  Fixes: 8ede2ecc3e5e ("drm/msm/dp: Add DP compliance tests on Snapdragon C=
hipsets")

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..4c67393bc814f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -645,6 +645,14 @@ static int msm_dp_display_set_mode(struct msm_dp *ms=
m_dp_display,
>  	return 0;
>  }
> =20
> +static bool msm_dp_display_downstream_hpd_needs_d0(struct msm_dp_display=
_private *dp)
> +{
> +	/* DPCD 1.1 branch devices may miss downstream HPD while in D3 */
> +	return dp->panel->dpcd[DP_DPCD_REV] =3D=3D 0x11 &&
> +		drm_dp_is_branch(dp->panel->dpcd) &&
> +		dp->panel->downstream_ports[0] & DP_DS_PORT_HPD;
> +}
> +
>  int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
>  {
>  	struct msm_dp_display_private *dp;

[Severity: Medium]
Can msm_dp_display_downstream_hpd_needs_d0() miss HPD-capable ports on
multi-port DPCD 1.1 branch devices?

drm_dp_read_downstream_info() fills drm_dp_downstream_port_count() entries
in downstream_ports[] using a 1-byte stride, or a 4-byte stride when
DP_DETAILED_CAP_INFO_AVAILABLE is set.  If port 0 lacks DP_DS_PORT_HPD
(such as a VGA port) while a later port advertises it, this returns false
and msm_dp_display_unprepare() puts the branch device into D3, where it
can miss downstream hotplug events.

> @@ -672,6 +680,8 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp=
_display)
>  		msm_dp_display_host_phy_init(dp);
>  		force_link_train =3D true;
> =20
> +		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, false);
> +
>  		rc =3D msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
>  		if (rc) {
>  			DRM_ERROR("Failed link training (rc=3D%d)\n", rc);

[Severity: Medium]
Does the error path here leave the sink stuck in D0 if
msm_dp_ctrl_on_link() or msm_dp_ctrl_prepare_stream_on() fails?

On link training failure, msm_dp_ctrl_on_link() turns off the mainlink and
PHY via msm_dp_ctrl_deinitialize_mainlink(), and err_pm_put releases
runtime PM while leaving link_ready false.  Because
msm_dp_display_unprepare() returns early when !link_ready, the sink stays
in D0 with the mainlink off, re-exposing the spurious IRQ_HPD wakeups
until a later enable/disable cycle succeeds.

> @@ -1656,8 +1666,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp=
_display)
>  		return;
>  	}
> =20
> -	/* dongle is still connected but sinks are disconnected */
> -	if (dp->link->sink_count =3D=3D 0)
> +	/* Power down the sink first, otherwise it reports link loss via IRQ_HP=
D */
> +	if (dp->plugged && !msm_dp_display_downstream_hpd_needs_d0(dp))
>  		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
> =20
>  	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);

[Severity: Medium]
Can msm_dp_display_downstream_hpd_needs_d0() read stale
downstream_ports[0] from a previously attached device?

If an active monitor is unplugged and an empty DPCD 1.1 branch dongle
(sink_count =3D=3D 0) is plugged in before userspace disables the CRTC,
msm_dp_panel_read_link_caps() overwrites dp->panel->dpcd[] and then
returns -ENOTCONN before drm_dp_read_downstream_info() runs.
msm_dp_hpd_plug_handle() ignores that return value and sets dp->plugged =3D
true, so msm_dp_display_unprepare() pairs the new dongle's dpcd[] with the
old device's downstream_ports[0] and can put an HPD-capable dongle into
D3.

[Severity: Medium]
Should dp->plugged, the panel DPCD state, and msm_dp_link_psm_config() be
serialized with dp->plugged_lock here?

Every other reader and writer of dp->plugged and panel->downstream_ports
holds dp->plugged_lock, and drm_bridge_connector_handle_hpd() drops
mode_config.mutex before invoking HPD handlers, so they can run
concurrently with atomic post-disable:

CPU0 (atomic post-disable)        CPU1 (HPD / IRQ_HPD)
msm_dp_display_unprepare()        msm_dp_irq_hpd_handle()
                                    mutex_lock(&dp->plugged_lock)
                                    ...
                                    drm_dp_read_downstream_info()
                                      memset(downstream_ports, 0, ...)
                                      drm_dp_dpcd_read_data() [sleeps]
  if (dp->plugged &&
      !msm_dp_display_downstream_hpd_needs_d0(dp))
    <-- reads zeroed downstream_ports[0]
    msm_dp_link_psm_config(..., true)
                                      /* AUX read completes */
                                    mutex_unlock(&dp->plugged_lock)

This puts a DPCD 1.1 branch device with downstream HPD into D3.  The same
missing lock also lets msm_dp_display_unprepare() observe dp->plugged =3D=3D
true while msm_dp_hpd_unplug_handle() has already disabled AUX transfers
and is exiting the PHY.  Taking dp->plugged_lock around the check and
msm_dp_link_psm_config(..., true) matches the existing lock order
(plugged_lock outside link->psm_mutex).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-msm-dp-sin=
k-d3-v1-1-c36ed0ea3736@oss.qualcomm.com?part=3D1
