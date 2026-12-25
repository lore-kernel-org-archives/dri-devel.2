Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9657D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkhEIc6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0892510E8C2;
	Fri, 25 Dec 2026 23:38:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D662610E8C2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:38:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23E39609F3;
 Fri, 25 Dec 2026 23:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AF11F000D9;
 Fri, 25 Dec 2026 23:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241895;
 bh=h/i7OMF5pVRcvQStprbCDPQ9uAAj3yqgusKIjGMIaEM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SkhEIc6yfAmHHiVPtAtZv3mrZVI1zbWZOkS0TyQK5poAVsZIcA8E4bZbzJhp9VOhM
 6orNwflJsmHKC9+OhQiLu3XccfMXbs+9lJ95qleOYLOsvfAHmjA7wc1hAyfNx9eBP7
 DLsgVNVxx782QR9k78rau2CZls0ad+PZsX5/mUfKSzVT77bET3JXjFkjgapTSUa1yR
 JL/jHbyXCtcPpQEQRa6B28Vibw2QssomLY/04CzQier/J+89TKgAew2LOQWKZlx+fC
 6OapCXQYXfBZtwtJ3WT2MQRJNx6GHIOcH1diO4ZBHwenDBkHM39f++uhLziAl59b0v
 wXh6kvRii52Wg==
Message-ID: <sashiko-outbox-288522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] drm/msm/dp: keep training pattern active until
 stream video is ready
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-4-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-4-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:38:15 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dp: unsynchronized ctrl->dprx_train_active access
  with IRQ_HPD
- [Medium] drm/msm/dp: channel-eq check runs before pre-enable to enable
  training gap
- [Medium] drm/msm/dp: unlocked PHY reinit in
  msm_dp_display_prepare_link() races with HPD
- [Low] drm/msm/dp: wrong attribution and missing Fixes tag for double
  link training
--

commit 123abc8cc3eede4d2b62bdd3a46e800b451c3f65
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

> drm/msm/dp: keep training pattern active until stream video is ready
>
> Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
> parts") introduced two regressions on DisplayPort re-plug:
>
> 1. msm_dp_display_prepare_link() always passed force_link_train =3D true
>    after msm_dp_ctrl_on_link(), causing msm_dp_ctrl_prepare_stream_on()
>    to immediately train the link a second time. Drop force_link_train so
>    msm_dp_ctrl_prepare_stream_on() only retrains when channel
>    equalization is lost. Also check the return value of
>    drm_dp_dpcd_read_link_status() in msm_dp_ctrl_channel_eq_ok() and
>    unwind the link if msm_dp_ctrl_prepare_stream_on() fails.
>
> 2. msm_dp_ctrl_prepare_stream_on() cleared DP_TRAINING_PATTERN_SET
>    ~45 ms before msm_dp_ctrl_on_stream() enabled the pixel clock and
>    switched REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO. During that
>    gap the sink descrambler is re-enabled while the controller still
>    transmits unscrambled training symbols, causing SST monitors to lose
>    symbol lock.
>
> Track active DPRX training-pattern state in ctrl->dprx_train_active and
> clear DP_TRAINING_PATTERN_SET in msm_dp_ctrl_on_stream() right before
> switching to DP_STATE_CTRL_SEND_VIDEO on the first active stream, or in
> msm_dp_ctrl_off_link() on early teardown.
>
> Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two par=
ts")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

[Severity: Low]
Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
parts") only moved the existing force_link_train =3D true and
msm_dp_ctrl_on_link() sequence into msm_dp_display_prepare_link().  The
redundant double link training was introduced earlier by commit
6fe5a253d7ea ("drm/msm/dp: Move link training to atomic_enable()").

Should regression 1 be attributed to that commit with an additional tag?

  Fixes: 6fe5a253d7ea ("drm/msm/dp: Move link training to atomic_enable()")

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index c67c174e66a5f..dd28a26300b9a 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -1617,10 +1618,12 @@ static bool msm_dp_ctrl_train_pattern_set(struct =
msm_dp_ctrl_private *ctrl,
>  	if (pattern && pattern !=3D DP_TRAINING_PATTERN_4)
>  		buf |=3D DP_LINK_SCRAMBLING_DISABLE;
> =20
> -	if (dp_phy =3D=3D DP_PHY_DPRX)
> +	if (dp_phy =3D=3D DP_PHY_DPRX) {
>  		reg =3D DP_TRAINING_PATTERN_SET;
> -	else
> +		ctrl->dprx_train_active =3D (pattern !=3D DP_TRAINING_PATTERN_DISABLE);
> +	} else {
>  		reg =3D DP_TRAINING_PATTERN_SET_PHY_REPEATER(dp_phy);
> +	}
> =20
>  	ret =3D drm_dp_dpcd_writeb(ctrl->aux, reg, buf);
>  	return ret =3D=3D 1;

[Severity: Medium]
Can ctrl->dprx_train_active and link training state race between modeset
paths and IRQ_HPD handling?

Modeset paths (msm_dp_display_prepare_link(), msm_dp_display_enable(),
and msm_dp_display_unprepare()) never acquire dp->plugged_lock.  IRQ_HPD
handling runs via drm_bridge_connector_handle_hpd() after releasing
dev->mode_config.mutex and holds only dp->plugged_lock.  Once
msm_dp_ctrl_on_link() sets ctrl->link_clks_on =3D true, an IRQ_HPD arriving
during the pre-enable to enable window passes the link_clks_on check in
msm_dp_ctrl_handle_sink_request():

CPU0                                CPU1
msm_dp_display_prepare_link()
  msm_dp_ctrl_on_link()
    ctrl->dprx_train_active =3D true
    ctrl->link_clks_on =3D true
                                    msm_dp_irq_hpd_handle()
                                      lock(&dp->plugged_lock)
                                      msm_dp_ctrl_handle_sink_request()
                                        msm_dp_ctrl_process_phy_test_reques=
t()
msm_dp_ctrl_on_stream()
  if (ctrl->dprx_train_active)
    clear_training_pattern()          msm_dp_ctrl_off_link()  <-- data race
    write(DP_STATE_CTRL_SEND_VIDEO)     if (ctrl->dprx_train_active)
                                          clear_training_pattern()

This causes a data race on ctrl->dprx_train_active and concurrent link
training, video enable, or link teardown.  Later commit "drm/msm/dp:
reinit video_comp and guard stream state on link maintenance" adds
dp->plugged_lock to enable/disable and gates link maintenance on
stream_state, but leaves msm_dp_display_prepare_link() and
msm_dp_display_unprepare() unlocked and DP_TEST_LINK_PHY_TEST_PATTERN
ungated.

[ ... ]

> @@ -2893,11 +2896,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_c=
trl *msm_dp_ctrl,
>  		}
>  	}
> =20
> -	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
> -		msm_dp_ctrl_link_retrain(ctrl, panel);
> -
> -	/* stop txing train pattern to end link training */
> -	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
> +	if (!msm_dp_ctrl_channel_eq_ok(ctrl)) {
> +		ret =3D msm_dp_ctrl_link_retrain(ctrl, panel);
> +		if (ret && ctrl->dprx_train_active)
> +			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
> +	}
> =20
>  	return ret;
>  }
> @@ -2951,6 +2954,10 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_=
dp_ctrl, struct msm_dp_panel *
> =20
>  	msm_dp_ctrl_mst_stream_setup(ctrl, panel, slots);
> =20
> +	/* stop txing train pattern to end link training */
> +	if (ctrl->dprx_train_active)
> +		msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
> +
>  	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
> =20
>  	ret =3D msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);

[Severity: Medium]
Should the msm_dp_ctrl_channel_eq_ok() check and retrain move alongside
msm_dp_ctrl_clear_training_pattern() into msm_dp_ctrl_on_stream()?

msm_dp_display_prepare_link() calls msm_dp_ctrl_prepare_stream_on()
immediately after msm_dp_ctrl_on_link(), before the ~45 ms gap to
msm_dp_ctrl_on_stream().  As noted in commit 2e0adc765d88 ("drm/msm/dp:
do not end dp link training until video is ready"), some dongles lose
symbol lock while the training pattern stays active during that gap;
clearing DP_TRAINING_PATTERN_SET and sending video without rechecking
channel equalization first can leave the display blank or fail Link Layer
CTS.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 503808940aba0..c04672e61dbf5 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -679,9 +677,14 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_d=
p_display)
>  		}
>  	}
> =20
> -	rc =3D msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_tr=
ain);
> -	if (rc)
> +	rc =3D msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel);
> +	if (rc) {
> +		if (!msm_dp_display->active_stream_mask) {
> +			msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
> +			msm_dp_ctrl_reinit_phy(dp->ctrl);
> +		}
>  		goto err_pm_put;
> +	}
> =20
>  	msm_dp_display->link_ready =3D true;

[Severity: Medium]
Can this error unwind race with HPD unplug and underflow phy->init_count?

msm_dp_display_prepare_link() runs without dp->plugged_lock, while
msm_dp_hpd_unplug_handle() tears down the PHY under dp->plugged_lock:

CPU0                                CPU1
msm_dp_display_prepare_link()
  msm_dp_ctrl_on_link()
    /* init_count =3D=3D 1 */
                                    msm_dp_hpd_unplug_handle()
                                      lock(&dp->plugged_lock)
                                      /* disables AUX */
                                      msm_dp_display_host_phy_exit()
                                        phy_exit() /* init_count -> 0 */
                                        dp->phy_initialized =3D false
                                      unlock(&dp->plugged_lock)
  msm_dp_ctrl_prepare_stream_on()
    /* fails: AUX disabled */
  msm_dp_ctrl_off_link()
    phy_power_off()
  msm_dp_ctrl_reinit_phy()
    phy_exit()  <-- init_count underflows to -1
    phy_init()  <-- init_count -> 0, skips phy->ops->init()

Once phy->init_count underflows, the subsequent phy_init() only brings it
back to 0 without invoking phy->ops->init(), leaving dp->phy_initialized
out of sync with the PHY core and breaking subsequent DP bring-up.
Guarding this path with dp->plugged_lock and checking dp->phy_initialized
before reinitializing the PHY would prevent the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D3
