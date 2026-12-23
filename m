Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C32606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh167cE8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1779910FC89;
	Wed, 23 Dec 2026 13:00:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC9F410FBFA
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 13:00:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E569662060;
 Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1031F008B4;
 Wed, 23 Dec 2026 13:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030828;
 bh=qoa2IK44tYA1zDjpsbjNf1xw4WLfrebAnD/oBl5f6xk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xh167cE8U2gqcGjFI2aG2E+A2k6gtmxkX7HzawgA1jn9Qx5wZHCsD9u5aMrpL/YRS
 llEWbrVhtsrhbRcc9aHPRXod3VkQLjtcSKY8ERkfzxkLzfygAMAdUMbNwG9rbGwWwI
 fTNy57VankCD9MNTxwf9kNZ/tMZ1tP5TDycJ047P7rGBTxx1VUhiNHLeOpGIER7Y9U
 /s7qymObrLROBYomxhJNByWN5SU2QebhtUJahf7NI4Jnh4PzDkTCXDxVCggwwcR1z6
 TAp7T5YyCnLeLmRy3f0na5XIEFCT7xyP/TH4fryd11x/XDidQ7/10wvLPf2en0PsMD
 SX8dTDzcpHZRQ==
Message-ID: <sashiko-outbox-286193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/27] drm/display: hdmi: Add FRL link training helpers
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-8-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-8-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 13:00:28 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/hdmi: clearing SCDC_FLT_UPDATE in LTS:P/MON breaks FRL
  retraining
- [Medium] drm/hdmi: unbounded FRL rate step-down in
  drm_connector_hdmi_frl_lts4()
- [Medium] drm/hdmi: drm_connector_hdmi_sync_scdc() races with async FRL
  training
- [Medium] drm/hdmi: ordering conflict between enable_scrambling() and
  enable_frl()
- [Medium] drm/hdmi: drm_connector_hdmi_sync_scdc() checks scrambling
  for FRL links
- [Medium] drm/hdmi: SCDC_CONFIG_1 written before SCDC_CONFIG_0 and
  stale FRL unreset
- [Medium] drm/hdmi: unlocked display_info reads in
  drm_scdc_sink_supports_frl()
- [Medium] drm/hdmi: UAF and cleanup hang in FRL work on unbind or
  unregister
- [Medium] drm/hdmi: unbounded synchronous loops in
  drm_connector_hdmi_frl_flt_work()
- [Medium] drm/hdmi: single SCDC read failure in frl_mon() tears down
  FRL link
- [Low] drm/hdmi: drm_connector_hdmi_frl_ltsl() discards
  frl_fallback_tmds() error
- [Low] drm/hdmi: unvalidated reserved LTP nibbles forwarded to
  frl_set_ltp()
- [Low] drm/hdmi: missing unbind shutdown requirement in enable_frl()
  kernel-doc
- [Low] drm/hdmi: missing locking and context docs for FRL helpers and
  callbacks
- [Low] drm/hdmi: long-running FRL training and polling queued on
  system_percpu_wq
- [Low] drm/hdmi: FRL_START priority and missing flt_no_timeout in
  frl_ltsp()
--

commit 1e26d3a323bfa241eb953ef7e11780054b507002
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/display: hdmi: Add FRL link training helpers

This commit adds an HDMI 2.1 FRL link training state machine running on the
existing SCDC delayed work item, along with drm_connector_hdmi_enable_frl()
and drm_connector_hdmi_disable_frl() helpers.  It also extends
drm_connector_hdmi_sync_scdc() to restore FRL links after sink resets.

> diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/=
display/drm_hdmi_helper.c
> index 278cfda38e188..44f7cf542cbc8 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_helper.c

[ ... ]

> @@ -470,6 +476,15 @@ static bool drm_scdc_sink_supports_scrambling(struct=
 drm_connector *connector)
>  	       info->hdmi.scdc.scrambling.supported;
>  }
> =20
> +static bool drm_scdc_sink_supports_frl(struct drm_connector *connector)
> +{
> +	const struct drm_display_info *info =3D &connector->display_info;
> +
> +	return info->is_hdmi &&
> +	       info->hdmi.max_frl_rate_per_lane &&
> +	       info->hdmi.max_lanes;
> +}

[Severity: Medium]
Can drm_scdc_sink_supports_frl() race with concurrent EDID updates on
connector->display_info?

connector->display_info is protected by dev->mode_config.mutex, and every
EDID refresh via drm_edid_connector_update() -> drm_reset_display_info()
zeroes info->is_hdmi and info->hdmi before reparsing the EDID:

CPU0                              CPU1
drm_edid_connector_update()
  drm_reset_display_info()
    info->is_hdmi =3D false
    memset(&info->hdmi, 0, ...)
                                  drm_connector_hdmi_enable_frl()
                                    drm_scdc_sink_supports_frl()
                                      reads 0 -> returns -EINVAL  <-- race
  reparse EDID

The same unlocked read also runs from drm_connector_hdmi_disable_frl() and
scdc_work (via drm_connector_hdmi_frl_reset_sink()), where a transient false
skips resetting the sink out of FRL mode.  Taking dev->mode_config.mutex
there would deadlock against drm_helper_probe_single_connector_modes() ->
drm_connector_hdmi_sync_scdc() -> drm_atomic_helper_reset_crtc() ->
drm_connector_hdmi_disable_frl() -> cancel_delayed_work_sync(), so the
teardown paths should infer sink FRL support from active FRL state instead.

[ ... ]

> @@ -529,6 +551,11 @@ static void drm_connector_hdmi_scdc_work(struct work=
_struct *work)
>  	if (drm_connector_is_unregistered(connector))
>  		return;
> =20
> +	if (drm_connector_hdmi_frl_active(connector)) {
> +		drm_connector_hdmi_frl_flt_work(connector);
> +		return;
> +	}

[Severity: Medium]
Can drm_connector_hdmi_frl_flt_work() hit a use-after-free on connector->ddc
and driver resources, or hang drm_connector_cleanup(), during unbind or
hot-unplug?

drm_connector_hdmi_scdc_work() checks drm_connector_is_unregistered() once
at entry without a drm_dev_enter()/drm_dev_exit() section, and neither
drm_connector_hdmi_frl_flt_work() nor its polling loops recheck it:

CPU0 (unbind / unplug)            kworker (scdc_work)
                                  drm_connector_is_unregistered() -> false
                                  drm_connector_hdmi_frl_flt_work()
                                    /* polling LTS:2 / LTS:3 / LTS:P */
drm_dev_unplug()
  drm_dev_synchronize_unplug()
  drm_connector_unregister()
devres_release_all()
  /* frees I2C adapter & priv */
                                    drm_scdc_readb(connector->ddc, ...)
                                      <-- use-after-free

When an open DRM fd keeps struct drm_connector alive past unbind and a
drm_dev_enter()-guarded disable path skips drm_connector_hdmi_disable_frl(),
scdc_work continues accessing the freed DDC adapter and calling frl_*()
callbacks.  In addition, drm_connector_cleanup() calls
cancel_delayed_work_sync(&connector->hdmi.scdc_work) without clearing
frl_enabled, which hangs forever if the work is in an unbounded FRL loop.

[ ... ]

> @@ -590,6 +617,8 @@ int drm_connector_hdmi_enable_scrambling(struct drm_c=
onnector *connector,
>  	if (!connector->ddc)
>  		return -EINVAL;
> =20
> +	drm_connector_hdmi_disable_frl(connector);
> +

[Severity: Medium]
Does the interaction between drm_connector_hdmi_enable_scrambling() and
drm_connector_hdmi_enable_frl() conflict regardless of which one a driver
calls first?

Both helpers document being called on every enable regardless of link mode.
In drm_connector_hdmi_enable_scrambling(), the !conn_state->hdmi.scrambler_=
needed
branch calls drm_connector_hdmi_reset_sink_scrambling() and returns early
before reaching drm_connector_hdmi_disable_frl(), so calling enable_frl()
first makes enable_scrambling() touch SCDC over DDC concurrently with the
newly scheduled FRL scdc_work (and on non-scrambled TMDS modes, stale FRL is
never disabled).

Calling enable_scrambling() first fails in the other direction: on a
scrambled HDMI 2.0 mode, enable_frl() enters its non-FRL branch and runs
drm_connector_hdmi_frl_ltsl(), writing SCDC_CONFIG_1 and invoking
frl_fallback_tmds() after scrambling and TMDS TX are already active.

[ ... ]

> @@ -700,21 +729,21 @@ int drm_connector_hdmi_sync_scdc(struct drm_connect=
or *connector, bool plugged,
>  	if (ret)
>  		return ret;
> =20
> -	/* TODO: Also handle HDMI 2.1 FRL link training */
> -
>  	conn_state =3D connector->state;
>  	if (!conn_state)
>  		return 0;
> =20
>  	/*
>  	 * Rely on the committed connector state rather than on the current
> -	 * scrambler status: a source driver may force scrambler_enabled at
> -	 * init to get a disable at boot (e.g. vc4), and that value would
> +	 * scrambler or FRL status: a source driver may force scrambler_enabled
> +	 * at init to get a disable at boot (e.g. vc4), and that value would
>  	 * remain stale until the first disable actually happens, leading to
>  	 * a spurious CRTC reset whenever the active mode needs no scrambling.
> +	 * Similarly, frl_enabled remains set after a link training failure.
>  	 */
>  	if (!drm_connector_hdmi_scrambler_supported(connector) ||
> -	    !conn_state->hdmi.scrambler_needed)
> +	    (!conn_state->hdmi.scrambler_needed &&
> +	     !conn_state->hdmi.frl_rate_per_lane))
>  		return 0;

[Severity: Medium]
Should drm_connector_hdmi_sync_scdc() check FRL support rather than TMDS
scrambling support when conn_state->hdmi.frl_rate_per_lane is non-zero?

Both the source check here (drm_connector_hdmi_scrambler_supported()) and
the sink check below (drm_scdc_sink_supports_scrambling()) gate the FRL
branch on TMDS scrambling support.  In drm_parse_hdmi_forum_scds(),
scdc.scrambling.supported is only set when Max_TMDS_Character_Rate is
non-zero, while max_frl_rate_per_lane and max_lanes are parsed independentl=
y,
so an HDMI 2.1 sink with Max_TMDS_Character_Rate =3D=3D 0 returns early and
never restores its FRL link on reconnect.

Conversely, hot-swapping an HDMI 2.1 FRL sink for an HDMI 2.0 scrambling
sink passes the scrambling check, reads SCDC_CONFIG_1 as 0, and triggers a
spurious CRTC reset.

> @@ -735,14 +764,29 @@ int drm_connector_hdmi_sync_scdc(struct drm_connect=
or *connector, bool plugged,
>  	    !try_wait_for_completion(&conn_state->commit->hw_done))
>  		return 0;
> =20
> -	ret =3D drm_scdc_readb(connector->ddc, SCDC_TMDS_CONFIG, &config);
> -	if (ret) {
> -		drm_dbg_kms(dev, "Failed to read TMDS config: %d\n", ret);
> -		return ret;
> -	}
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		/*
> +		 * Scrambling is not controlled via SCDC in FRL mode, hence
> +		 * check the FRL rate, which is cleared by the sink on reset.
> +		 */
> +		ret =3D drm_scdc_readb(connector->ddc, SCDC_CONFIG_1, &config);
> +		if (ret) {
> +			drm_dbg_kms(dev, "Failed to read FRL config: %d\n", ret);
> +			return ret;
> +		}
> =20
> -	if (config & SCDC_SCRAMBLING_ENABLE)
> -		return 0;
> +		if (config & SCDC_FRL_RATE)
> +			return 0;
> +	} else {

[Severity: Medium]
Can drm_connector_hdmi_sync_scdc() race with async FRL link training and
trigger spurious CRTC resets?

Unlike drm_connector_hdmi_enable_scrambling(), drm_connector_hdmi_enable_fr=
l()
schedules scdc_work and returns immediately, so conn_state->commit->hw_done
completes before drm_connector_hdmi_frl_lts2() writes SCDC_FRL_RATE to
SCDC_CONFIG_1 (which can wait up to 500 ms for FLT_READY):

CPU0 (commit / detect)            kworker (scdc_work)
drm_connector_hdmi_enable_frl()
  schedule_delayed_work(scdc_work)
drm_atomic_helper_commit_hw_done()
                                  drm_connector_hdmi_frl_lts1()
                                  drm_connector_hdmi_frl_lts2()
                                    /* polling SCDC_FLT_READY */
drm_connector_hdmi_sync_scdc()
  hw_done is signaled
  read SCDC_CONFIG_1 -> 0
  drm_atomic_helper_reset_crtc()  <-- aborts in-flight training

In addition, after an LTS:L fallback to TMDS clears SCDC_FRL_RATE while
conn_state->hdmi.frl_rate_per_lane remains non-zero, every subsequent
detect_ctx() probe sees SCDC_FRL_RATE =3D=3D 0 and triggers another full CR=
TC
reset.

[ ... ]

> +			/*
> +			 * Disable Read Requests and allow the sink to request
> +			 * re-training.
> +			 */
> +			if (drm_scdc_set_frl(connector, rate_per_lane, lanes, 0))
> +				ret =3D drm_scdc_writeb(connector->ddc, SCDC_CONFIG_0, 0);
> +			else
> +				ret =3D -EIO;

[Severity: Medium]
Should SCDC_CONFIG_0 be cleared before drm_scdc_set_frl() writes
SCDC_CONFIG_1?

In HDMI 2.1 LTS:2, writing a non-zero FRL_Rate to SCDC_CONFIG_1 is what
transitions the sink into LTS:3, so clearing SCDC_CONFIG_0 afterwards leaves
any stale RR_Enable or FLT_no_retrain bits active during that transition.

Also, on cold start when hdmi->frl_enabled is false (for example after
firmware FRL setup or kexec), drm_connector_hdmi_disable_frl() returns early
without resetting any pre-existing sink FRL_Rate or stale SCDC_FLT_UPDATE,
which can prevent the sink from asserting FLT_READY or cause LTS:3 to read
stale LTP_req values.

[ ... ]

> +	timeout =3D jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
> +
> +	while (true) {
> +		usleep_range(1000, 2000);
> +
> +		/* No timeout in test mode, restart the timer upon exit */
> +		if (hdmi->scdc_work_data.flt_no_timeout)
> +			timeout =3D jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
> +		else if (time_after(jiffies, timeout))
> +			break;

[Severity: Medium]
Can a sink keep drm_connector_hdmi_frl_flt_work() spinning in its
synchronous loop indefinitely?

When a sink sets SCDC_FLT_NO_TIMEOUT, this loop refreshes timeout on every
1-2 ms iteration and never yields back to the workqueue.  Even outside test
mode, an oscillating sink or marginal cable can cycle LTS:3 -> LTS:P (or
LTS:P -> MON) -> LTS:3 on SCDC_FLT_UPDATE with a fresh 500 ms timeout each
time and no retry cap or workqueue yield, permanently pinning a kworker
thread until a modeset disable calls drm_connector_hdmi_disable_frl().

[ ... ]

> +			if (drm_hdmi_frl_ltp_all(ltp, lanes, 0xf)) {
> +				drm_dbg_kms(dev, "FRL LTS:3 rate change request\n");
> +				return DRM_HDMI_FRL_LTS4;
> +			}
> +
> +			if (drm_hdmi_frl_ltp_any(ltp, lanes, 0xe)) {
> +				drm_err(dev, "FRL LTS:3 FFE level update not expected\n");
> +				return DRM_HDMI_FRL_LTSL;
> +			} else if (drm_hdmi_frl_ltp_any(ltp, lanes, 0x3) &&
> +				   !hdmi->scdc_work_data.flt_no_timeout) {
> +				drm_dbg_kms(dev, "FRL LTS:3 ignore Nyquist clock pattern\n");
> +			} else {
> +				ret =3D hdmi->funcs->frl_set_ltp(connector, ltp[0],
> +							       ltp[1], ltp[2], ltp[3]);

[Severity: Low]
Should drm_connector_hdmi_frl_lts3() reject reserved LTP nibbles (0x9..0xd),
partial 0xf requests, and mask ltp[3] in 3-lane mode before calling
frl_set_ltp()?

Valid HDMI 2.1 link training patterns are 0x0..0x8; any other 4-bit value
read over DDC currently falls through to the else branch and is passed
straight to hdmi->funcs->frl_set_ltp().

[ ... ]

> +static enum drm_hdmi_frl_lts
> +drm_connector_hdmi_frl_lts4(struct drm_connector *connector)
> +{
> +	u8 try_rate_per_lane, try_lanes;
> +	int ret;
> +
> +	if (!drm_scdc_calc_lower_frl(connector->hdmi.scdc_work_data.frl_rate_pe=
r_lane,
> +				     connector->hdmi.scdc_work_data.frl_lanes,
> +				     &try_rate_per_lane, &try_lanes)) {
> +		drm_err(connector->dev, "FRL LTS:4 no lower FRL rate available\n");
> +		return DRM_HDMI_FRL_LTSL;
> +	}
> +
> +	drm_dbg_kms(connector->dev, "FRL LTS:4 switching to %ux%u\n",
> +		    try_rate_per_lane, try_lanes);
> +
> +	ret =3D connector->hdmi.funcs->frl_configure(connector, try_rate_per_la=
ne,
> +						   try_lanes);

[Severity: Medium]
Can drm_connector_hdmi_frl_lts4() step down below the active mode's minimum
required FRL bandwidth?

hdmi_clock_valid() computes min_frl_gbps as a hard lower bound while
starting at max_frl_gbps, but drm_connector_hdmi_enable_frl() only snapshots
the initial frl_rate_per_lane and frl_lanes.  When a sink requests a rate
change, drm_scdc_calc_lower_frl() steps all the way down to 3x3 (9 Gbps),
allowing link training to succeed and call frl_tx_start() at a rate that
cannot carry the active video mode.

Also, if frl_configure() rejects an unsupported intermediate FRL rate, LTS:4
aborts straight to DRM_HDMI_FRL_LTSL instead of continuing to lower
supported rates that still satisfy the mode.

[ ... ]

> +	timeout =3D jiffies + msecs_to_jiffies(DRM_HDMI_FRL_TIMEOUT_MS);
> +
> +	while (true) {
> +		usleep_range(1000, 2000);
> +
> +		if (time_after(jiffies, timeout))
> +			break;
> +
> +		if (!drm_connector_hdmi_frl_active(connector)) {
> +			drm_dbg_kms(dev, "FRL LTS:P link disabled\n");
> +			return DRM_HDMI_FRL_STOP;
> +		}
> +
> +		ret =3D drm_scdc_readb(connector->ddc, SCDC_UPDATE_0, &val);
> +		if (ret) {
> +			drm_dbg_kms(dev, "FRL LTS:P SCDC read failed: %d\n", ret);
> +			return DRM_HDMI_FRL_LTSL;
> +		}
> +
> +		if (val & SCDC_FRL_START) {
> +			ret =3D connector->hdmi.funcs->frl_tx_start(connector);

[Severity: Low]
Should drm_connector_hdmi_frl_ltsp() check SCDC_FLT_UPDATE before
SCDC_FRL_START and honor flt_no_timeout?

If both bits are set when SCDC_UPDATE_0 is polled, checking SCDC_FRL_START
first calls frl_tx_start() onto a link that already needs retraining, only
for DRM_HDMI_FRL_MON to immediately call frl_tx_stop().  In addition,
enforcing DRM_HDMI_FRL_TIMEOUT_MS unconditionally aborts FRL to TMDS after
500 ms during compliance testing when SCDC_FLT_NO_TIMEOUT is active.

> +		if (val & SCDC_FLT_UPDATE) {
> +			ret =3D connector->hdmi.funcs->frl_tx_stop(connector);
> +			if (ret) {
> +				drm_err(dev, "FRL LTS:P tx_stop failed: %d\n", ret);
> +				return DRM_HDMI_FRL_LTSL;
> +			}
> +
> +			ret =3D drm_scdc_writeb(connector->ddc, SCDC_UPDATE_0,
> +					      SCDC_FLT_UPDATE);
> +			if (ret) {
> +				drm_dbg_kms(dev, "FRL LTS:P SCDC write failed: %d\n", ret);
> +				return DRM_HDMI_FRL_LTSL;
> +			}
> +
> +			return DRM_HDMI_FRL_LTS3;
> +		}

[Severity: High]
Does clearing SCDC_FLT_UPDATE here (and in drm_connector_hdmi_frl_mon())
break sink-initiated FRL retraining?

Both drm_connector_hdmi_frl_ltsp() and drm_connector_hdmi_frl_mon() clear
SCDC_FLT_UPDATE in SCDC_UPDATE_0 before returning DRM_HDMI_FRL_LTS3 without
reading SCDC_STATUS_FLAGS_1/2.  drm_connector_hdmi_frl_lts3() only calls
drm_scdc_get_ltp_req() when SCDC_FLT_UPDATE is set, so it sees the flag
already cleared, spins until the 500 ms timeout expires, and drops the
active FRL link to TMDS (DRM_HDMI_FRL_LTSL).

Leaving SCDC_FLT_UPDATE set across the transition to LTS:3 (as LTS:3 ->
LTS:4 and LTS:3 -> LTS:P already do) lets LTS:3 read the requested LTPs and
clear the flag once applied.

[ ... ]

> +	ret =3D drm_scdc_readb(connector->ddc, SCDC_UPDATE_0, &val);
> +	if (ret) {
> +		drm_dbg_kms(dev, "FRL LTS:P SCDC read failed: %d\n", ret);
> +		return DRM_HDMI_FRL_LTSL;
> +	}

[Severity: Medium]
Should drm_connector_hdmi_frl_mon() retry a bounded number of times before
falling back to DRM_HDMI_FRL_LTSL on an SCDC read error?

drm_scdc_readb() performs a single i2c_transfer() with no retries, while
drm_connector_hdmi_frl_mon() polls SCDC_UPDATE_0 continuously every 100 ms.
A single transient DDC glitch (for example from clock stretching or
concurrent EDID/HDCP activity) immediately tears down the FRL link and
switches to TMDS, permanently blacking out FRL-only modes until a full
modeset or reconnect.

[ ... ]

> +static void drm_connector_hdmi_frl_ltsl(struct drm_connector *connector)
> +{
> +	/* The FRL callbacks are only mandatory for HDMI 2.1+ sources */
> +	if (!drm_connector_hdmi_frl_supported(connector))
> +		return;
> +
> +	drm_connector_hdmi_frl_reset_sink(connector);
> +
> +	connector->hdmi.funcs->frl_fallback_tmds(connector);
> +}

[Severity: Low]
Does drm_connector_hdmi_frl_ltsl() silently discard errors returned by
frl_fallback_tmds()?

Unlike the other frl_*() callbacks, any negative error code from
frl_fallback_tmds() is neither logged in the async LTS:L path nor propagated
by drm_connector_hdmi_enable_frl(), which unconditionally returns 0 on the
non-FRL path despite documenting a negative error return on failure.

[ ... ]

> +/**
> + * drm_connector_hdmi_enable_frl() - Start the FRL link training state m=
achine
> + * @connector: HDMI connector
> + * @conn_state: connector state
> + *
> + * Schedules the FLT work item. Must be called from within the atomic
> + * enable path after the source-side FRL prerequisites are in place, e.g.
> + * PHY powered, OPMODE set to FRL, etc.

[Severity: Low]
The kernel-doc for drm_connector_hdmi_enable_frl() omits the unbind
pipeline-shutdown requirement that drm_connector_hdmi_enable_scrambling()
documents.  Because scdc_work re-arms itself every 100 ms until
drm_connector_hdmi_disable_frl() runs, drivers need to know they must shut
down the display pipeline on unbind (e.g. via drm_atomic_helper_shutdown())
so the work item does not outlive devres-managed resources.

[ ... ]

> +	WRITE_ONCE(hdmi->frl_enabled, true);
> +
> +	schedule_delayed_work(&hdmi->scdc_work, 0);
> +
> +	return 0;

[Severity: Low]
Should drm_connector_hdmi_enable_frl() (and drm_connector_hdmi_frl_mon())
queue scdc_work on system_long_wq or system_dfl_long_wq instead of
system_percpu_wq?

A single run of drm_connector_hdmi_frl_flt_work() can take up to 4 seconds
across LTS:2, LTS:3/LTS:4 fallbacks, and LTS:P (or run indefinitely in
SCDC_FLT_NO_TIMEOUT mode), violating system_percpu_wq's rule against
long-running work and pinning the 10 Hz monitoring timer to a single CPU.

> +int drm_connector_hdmi_disable_frl(struct drm_connector *connector)
> +{
> +	struct drm_connector_hdmi *hdmi =3D &connector->hdmi;
> +	struct drm_device *dev =3D connector->dev;
> +
> +	if (!drm_connector_hdmi_frl_active(connector))
> +		return 0;
> +
> +	drm_dbg_kms(dev, "Disabling FRL\n");
> +
> +	WRITE_ONCE(hdmi->frl_enabled, false);
> +
> +	if (hdmi->scdc_work_initialized)
> +		cancel_delayed_work_sync(&hdmi->scdc_work);

[Severity: Low]
The kernel-doc for drm_connector_hdmi_enable_frl(),
drm_connector_hdmi_disable_frl(), and the drm_connector_hdmi_funcs.frl_*()
callbacks does not document their locking and execution-context constraints.

Because both helpers call cancel_delayed_work_sync(&hdmi->scdc_work),
frl_*() callbacks run asynchronously from workqueue context without DRM
modeset locks, and frl_fallback_tmds() also runs synchronously inside
drm_connector_hdmi_enable_frl(), drivers must not hold any lock acquired by
a frl_*() callback across enable_frl() or disable_frl() to avoid ABBA or
self-deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D8
