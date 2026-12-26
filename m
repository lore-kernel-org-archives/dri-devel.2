Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C76606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iih3mrcR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 783B810E2EF;
	Sat, 26 Dec 2026 11:31:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86FA110E233
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:31:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6022861129;
 Sat, 26 Dec 2026 11:31:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069581F000D9;
 Sat, 26 Dec 2026 11:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798284665;
 bh=9y461IwOfrG7UM4+D3Xwb5jVJ/wIewHFPaWSkguhT+g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Iih3mrcRyTTpf8sKTsMuPHc0Rsolgvv2QuK+fgaj3lMNEfXl9fZlJGQ53YMOPvBl0
 U1wKbzGmy2nVQia7S/tcLNHzZCzckp2yCITvlrhG18h1qN24Xjr/kKu/EMvu4l+ZyD
 DrllFynmptyUZoirC2Z5naBKF4h6nhvfUJ0Zj2lCMcG2/CJO6JgvAS46+9d+aAZfdl
 egj/fOu1HFXYAtDUc+Czo6QbSMUhxFPW/lTOsL4oD7VyhJj8VBC86jdyI1U6wlqNOa
 2v7eSzQqDVHI4YtS+7STi1rebbXOZIBX4oxWWKp888ahM10vdcn0M8kQnUArdu7mvP
 GZ34bm1jV3N4Q==
Message-ID: <sashiko-outbox-288842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <264634545fd15ac5d96b85317920ed79b474e3cb.1798282399.git.j@gnu.org>
References: <cover.1798282399.git.j@gnu.org>
 <264634545fd15ac5d96b85317920ed79b474e3cb.1798282399.git.j@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:31:04 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/fb-helper: forced restore leaves displays dark after
  failed stale commit
--

commit 6d05323b3636da9bf26a4db6de5f05ac3db23bb8
Author: Anush Veeranala <j@gnu.org>

drm/fb-helper: Keep blanked outputs off across restores

This commit records the last requested DPMS mode in drm_fb_helper and, on
atomic drivers, restores unforced modesets in that mode so blanked outputs
stay off across lastclose and hotplug restores.

Link: https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWr=
GAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=3D@protonm=
ail.com

> diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm=
/clients/drm_fbdev_helper.c
> index 415764ee086a8..73f0db14c84fa 100644
> --- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
> +++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c

[ ... ]

> @@ -105,6 +107,23 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct d=
rm_fb_helper *fb_helper,
>  		 * racing here, see drm_fb_helper_set_par().
>  		 */
>  		ret =3D drm_client_modeset_commit_locked(&fb_helper->client);
> +		/*
> +		 * Forced restores light the outputs, blanked or not: fbcon
> +		 * forces one when switching back to text mode and then
> +		 * unblanks, and sysrq forces one to show the console. Later
> +		 * restores, such as the delayed hotplug's below, keep them on.
> +		 * A failed commit leaves them as they were.
> +		 */
> +		if (!ret)
> +			WRITE_ONCE(fb_helper->dpms_mode, DRM_MODE_DPMS_ON);
> +	} else if (dpms_mode !=3D DRM_MODE_DPMS_ON &&
> +		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
> +		/*
> +		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
> +		 * configuration, so legacy drivers keep committing it with the
> +		 * outputs on.
> +		 */
> +		ret =3D drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
>  	} else {
>  		ret =3D drm_client_modeset_commit(&fb_helper->client);
>  	}

[Severity: Medium]
Can skipping the fb_helper->dpms_mode reset on a failed forced commit leave
remaining displays dark after a delayed hotplug?

If fbdev is blanked and a DP MST connector in fb_helper->client.modesets is
unplugged under an active DRM master, drm_fb_helper_hotplug_event() sets
delayed_hotplug without re-probing.  If master is dropped while another fd
stays open, the unregistered connector remains in the cached modesets.

When SysRq-v triggers a forced restore, drm_client_modeset_commit_locked()
fails with -EINVAL in update_connector_routing() on the stale connector,
leaving dpms_mode blanked.  The delayed drm_fb_helper_hotplug_event() below
then re-probes and restores unforced, committing the valid outputs inactive.

Unlike an fbcon VT switch, SysRq-v performs no follow-up unblank, so the
remaining displays stay dark on atomic drivers.  Resetting dpms_mode to
DRM_MODE_DPMS_ON when do_delayed is set would let the re-probed restore
turn them on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798282399.gi=
t.j@gnu.org?part=3D2
