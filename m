Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F29606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC/MsMnQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3D8F10E6D1;
	Sun, 20 Dec 2026 13:50:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A784510E6D1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:50:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E880C61246;
 Sun, 20 Dec 2026 13:50:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905141F000D9;
 Sun, 20 Dec 2026 13:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774652;
 bh=P6JcDOJrapx7FjFf0GoS/cxRpMGTJWtj7Z5v29/HENM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jC/MsMnQxg03llSMxwuK1oMP0oTYM48kS/Hfd65wfQ6UrlXU0WSadCv3kkqwPsY2Q
 48iYS7ic+lVIY2gNV2f2Vt5xFGTner01zFauo1ivt4gL4aIQQcQc5eG9YnubiR8xMB
 8sidYLimXy9qVviFp+XjWh6v8DIBGza/jDy02pr3fdsem10EfeQOTM8UDX5Pbqtte6
 ctAWykAG5iW6o0wEpjxyP3bK9F0mNOA9Q/E9RDAdXJjhFt3VyGlFaaewgqQ14Ado3p
 gQNKt43BbiAi5eU+3d+pD40jtQTK8k9B87EyzsSoIl+mMphmaz4bJDkEZpcFFrZyZ/
 vKwq5IaBhPThg==
Message-ID: <sashiko-outbox-280391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/15] drm/msm/dp: add configure mainlink_levels base
 on lane number
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-1-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-1-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:50:52 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: unsynchronized REG_DP_MAINLINK_LEVELS RMW race
  with dp_audio
- [Low] drm/msm/dp: duplicate mainlink levels writer in dp_ctrl.c and
  dp_audio.c
--

commit 8482fdeb57ccdeef63ff0a2d880cbe0c39d0ee30
Author: Kuogee Hsieh <quic_khsieh@quicinc.com>

drm/msm/dp: add configure mainlink_levels base on lane number

This commit adds msm_dp_ctrl_configure_mainlink_levels() to program the
safe-to-exit level in REG_DP_MAINLINK_LEVELS based on the active lane
count when setting up the main link.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 30d3ed89fa0b9..8a6c600b1242d 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -498,6 +498,30 @@ static void msm_dp_ctrl_mainlink_enable(struct msm_d=
p_ctrl_private *ctrl)
>  	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
>  }
> =20
> +static void msm_dp_ctrl_configure_mainlink_levels(struct msm_dp_ctrl_pri=
vate *ctrl)
> +{
> +	u32 value, safe_to_exit_level;
> +
> +	switch (ctrl->link->link_params.num_lanes) {
> +	case 4:
> +		safe_to_exit_level =3D DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES;
> +		break;
> +	case 2:
> +		safe_to_exit_level =3D DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES;
> +		break;
> +	case 1:
> +		safe_to_exit_level =3D DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE;
> +		break;
> +	default:
> +		return;
> +	}
> +
> +	value =3D msm_dp_read_link(ctrl, REG_DP_MAINLINK_LEVELS);
> +	value &=3D ~DP_MAINLINK_SAFE_TO_EXIT_LEVEL;
> +	value |=3D FIELD_PREP(DP_MAINLINK_SAFE_TO_EXIT_LEVEL, safe_to_exit_leve=
l);
> +	msm_dp_write_link(ctrl, REG_DP_MAINLINK_LEVELS, value);
> +}

[Severity: Low]
Does this duplicate msm_dp_audio_safe_to_exit_level() in dp_audio.c?

msm_dp_audio_safe_to_exit_level() writes the same lane-count mapping to
REG_DP_MAINLINK_LEVELS, using hardcoded values and a 0xFE0 mask that
clears bits 31:12.  It also reads audio->lane_count, which is only
updated in msm_dp_display_post_enable().

If sink-triggered link retraining changes link_params.num_lanes, a
subsequent msm_dp_audio_prepare() overwrites REG_DP_MAINLINK_LEVELS with
that stale lane count.  Since msm_dp_audio_prepare() only runs with an
active stream, can msm_dp_audio_safe_to_exit_level() be removed instead?

[ ... ]

> @@ -1915,6 +1939,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_d=
p_ctrl_private *ctrl,
>  {
>  	int ret =3D 0;
> =20
> +	msm_dp_ctrl_configure_mainlink_levels(ctrl);
>  	msm_dp_ctrl_mainlink_enable(ctrl);

[Severity: Medium]
Can msm_dp_ctrl_configure_mainlink_levels() race with
msm_dp_audio_safe_to_exit_level() on REG_DP_MAINLINK_LEVELS?

While a video stream is active, the threaded HPD IRQ handler can run link
maintenance under dp->plugged_lock while ALSA PCM prepare runs
msm_dp_audio_prepare() with no shared lock:

CPU0 (HPD IRQ thread)              CPU1 (ALSA prepare)
msm_dp_irq_hpd_handle()
  mutex_lock(&dp->plugged_lock)
  ...
  msm_dp_ctrl_setup_main_link()
    read REG_DP_MAINLINK_LEVELS
                                   msm_dp_audio_prepare()
                                     msm_dp_audio_safe_to_exit_level()
                                       read REG_DP_MAINLINK_LEVELS
    write REG_DP_MAINLINK_LEVELS
                                       write REG_DP_MAINLINK_LEVELS
                                         <-- clobbers new level

Because the two read-modify-write sequences share no lock, the audio
write can lose the updated safe_to_exit_level or clear upper bits with
its 0xFE0 mask.  Removing msm_dp_audio_safe_to_exit_level() would also
eliminate this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D1
