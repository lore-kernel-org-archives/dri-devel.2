Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F1606A33F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xm2IPR68
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF9BB10E2DA;
	Thu, 10 Dec 2026 10:20:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BC3E10E2DA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:20:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7E346248E;
 Thu, 10 Dec 2026 10:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006B61F00936;
 Thu, 10 Dec 2026 10:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796898019;
 bh=ByV0bHzf37DaixqFruX10r5w6uePRM1WvYHBDqCIbiE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xm2IPR68AMa0XQVHcPZIui0GYzx+5fU/zq3Qeao6DF9CNfQNvmm2gJGSYFjj4/07r
 FQ0e+6J+mE6WfNpbQjwisuTess/KJ37bR29idDqLqvQ0MMHUkyfU4Q+FnbE1nq50hN
 YGBcJDICnh4vgruvHuQSKu2bC45usvn02Xr2hPXJORxb6GVdPCPiUwGuFqbwoW5Nf6
 94o+l89ClvhMgHsp5EZ0EHXqIES9y+fVXR6o5XQjTQIqRGxbRqQ351l1QkHDdbq4gJ
 6xgAIjR20ZXkpX+ZMnwj9wzXgLppg9lbyumdtc8mdVCyhs9c3AZm/rM6YHskZVdzt7
 nsTzVtUv98isQ==
Message-ID: <sashiko-outbox-260789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dp: don't change the plugged state from .detect()
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com>
References: <20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:20:17 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_bridge_detect() disables AUX transfers while
  plugged
- [High] drm/msm/dp: msm_dp_bridge_detect() PHY exit races with link
  training
- [High] drm/msm/dp: commit message is missing Signed-off-by trailer
--

commit b55e09e165b69c420544a5e5412af63efd78acd7
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

> drm/msm/dp: don't change the plugged state from .detect()
>
> Since commit c354a5ff0cef ("drm/msm/dp: don't take extra references on
> multiple plug events"), msm_dp_hpd_plug_handle() returns early when
> dp->plugged is already set. msm_dp_bridge_detect() sets plugged when it
> finds a DPRX, and drm_bridge_connector_detect_ctx() calls .hpd_notify()
> right after .detect(). With a sink that is already connected at boot,
> the first .detect() from the fbdev client runs before the first plug
> event, so the plug handler then skips msm_dp_display_process_hpd_high():
> neither the link capabilities nor the EDID are read, and the connector
> has no modes until the sink is replugged.
>
> plugged belongs to the HPD plug and unplug handlers, which set it while
> holding a runtime PM reference and clear it when dropping that
> reference. Make .detect() a pure query: leave plugged alone and drop the
> runtime PM reference it takes on every exit. The plug handler, which
> runs right after it from .hpd_notify() or from the HPD event, takes its
> own reference.
>
> This also fixes two runtime PM reference leaks present since commit
> 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged"): every
> .detect() while plugged took a reference that was never dropped, and a
> failed DPCD read while plugged cleared plugged, so the unplug handler
> returned early and leaked the plug handler's reference.
>
> Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple=
 plug events")
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Cc: stable@vger.kernel.org # v7.2+

[Severity: High]
The commit message is missing a Signed-off-by trailer.  In the submitted
patch it was placed below the "---" separator, so git strips it on apply.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..19be4733fc5c3 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -1025,19 +1021,13 @@ enum drm_connector_status msm_dp_bridge_detect(st=
ruct drm_bridge *bridge,
>  	}
> =20
>  end:
> -	/*
> -	 * If we detected the DPRX, leave the controller on so that it doesn't
> -	 * lose the state.
> -	 */
> -	if (!priv->plugged) {
> -		if (phy_deinit) {
> -			msm_dp_aux_enable_xfers(priv->aux, false);
> -			msm_dp_display_host_phy_exit(priv);
> -		}
> -
> -		pm_runtime_put_sync(&dp->pdev->dev);
> +	if (phy_deinit) {
> +		msm_dp_aux_enable_xfers(priv->aux, false);

[Severity: High]
Can this disable AUX transfers while a sink is still plugged?

When a connected external DP display is disabled (for example on DPMS
off), msm_dp_display_unprepare() calls msm_dp_display_host_phy_exit()
when sink_count is non-zero, clearing dp->phy_initialized while leaving
dp->plugged and aux->enable_xfers set.

A subsequent msm_dp_bridge_detect() then initializes the PHY
(phy_deinit =3D true) and disables AUX transfers here.  The following
msm_dp_hpd_plug_handle() returns early because dp->plugged is already
true, and msm_dp_display_prepare_link() never re-enables them.

Every external DP AUX transfer then fails with -ENXIO in
msm_dp_aux_transfer(), breaking link training on re-enable until the
cable is replugged.  Disabling AUX transfers should be gated on
!priv->plugged rather than phy_deinit.

> +		msm_dp_display_host_phy_exit(priv);
>  	}

[Severity: High]
Can this tear down the PHY while msm_dp_display_prepare_link() is
bringing up the link?

msm_dp_bridge_detect() holds priv->plugged_lock, while
msm_dp_display_prepare_link() runs from commit_work() without it.  From
a plugged but disabled state (dp->plugged =3D=3D true, dp->phy_initialized
=3D=3D false after msm_dp_display_unprepare()):

CPU0                                   CPU1
                                       msm_dp_bridge_detect()
                                         lock(&priv->plugged_lock)
                                         msm_dp_display_host_phy_init()
                                           phy_initialized =3D true
                                         drm_dp_read_dpcd_caps()
msm_dp_display_atomic_pre_enable()
  msm_dp_display_prepare_link()
    msm_dp_display_host_phy_init()
      (sees phy_initialized =3D=3D true)
    msm_dp_ctrl_on_link()
                                         msm_dp_display_host_phy_exit()
                                           msm_dp_ctrl_phy_reset()
                                           phy_exit()  <-- active link

Resetting and exiting the PHY beneath active mainlink clocks and link
training breaks display bring-up and leaves dp->phy_initialized false
while the link is active.

Because dp->phy_initialized is checked and updated without a shared
lock, concurrent msm_dp_display_host_phy_init() calls can also both
invoke phy_init() and leak a PHY init reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-msm-dp-pre=
bootfix-v1-1-e41513b19782@oss.qualcomm.com?part=3D1
