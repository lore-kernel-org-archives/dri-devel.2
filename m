Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D52F606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBLvjHFh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D33FD10F4A2;
	Mon, 21 Dec 2026 09:31:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A6D410F4A2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:31:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 363D640046;
 Mon, 21 Dec 2026 09:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049B91F000DC;
 Mon, 21 Dec 2026 09:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845483;
 bh=fzSA8CWYVizSWy4mLeOEAnONO4Q9hiMmSHgkc6xwZaM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aBLvjHFhrgHkWilvTadm2xX2hjmqiQ3K5NEowJwauGERxv9gx2LcT0vsNpt1VjtNJ
 jFNzV90MnoJ08jTWW/SI/KH9BxJAeebZSukHQLHKJeAeANYpaJjyheNw2PPOT5fLZM
 DD5KYOTlac6V2YlYmD/SrbehgcGMaYZDN5oX/1r8RWZUGWeEOX1qw4mYkRnIV5kbST
 J84t54IEA7RdgA/+OV85DLCIEE+aRvGVi/9cRRo7whxadYQpsfDZTFsiGAef0Lz7+T
 xDgAX8Y/WwUbcAFecdxEUVUqZKKwzYIc4Kux2cekYraF2tbIuFZNsoJxZnsLsH3ZS8
 UxHIBsMmP591g==
Message-ID: <sashiko-outbox-281342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:31:22 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: devm_irq_release() runs before
  pm_runtime_disable() on eDP remove
- [Medium] drm/msm/dp: UAF race on drm_dev between unbind and live eDP
  AUX users
--

commit 7a85ed0dc42ce7fe5624d51c2e6ea1a536c9f433
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/dp: don't depopulate the eDP AUX bus on component unbind

This commit stops depopulating the eDP AUX bus in msm_dp_display_unbind()
so devres handles teardown instead, and keeps the AUX structure and drvdata
alive past msm_dp_display_remove() for panel removal and runtime PM.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..aaabb953fdad7 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev,=
 struct device *master,
>  	struct msm_dp_display_private *dp =3D dev_get_dp_display_private(dev);
>  	struct msm_drm_private *priv =3D msm_drm_get_priv(master);
> =20
> -	of_dp_aux_depopulate_bus(dp->aux);

[Severity: Medium]
Can moving eDP AUX bus depopulation into devres cause devm_irq_release()
to free dp->irq while runtime PM is still enabled and active?

In msm_dp_display_probe(), devm_pm_runtime_enable() is registered before
msm_dp_display_request_irq(), which is before devm_of_dp_aux_populate_bus().
On eDP removal, reverse devres teardown runs of_dp_aux_depopulate_bus_void(=
),
then free_irq(dp->irq, dp), and only afterward pm_runtime_disable_action().

Removing the aux_ep child runtime-resumes the parent DP device, and when
aux_ep suspends, rpm_suspend() only queues an asynchronous parent suspend
on pm_wq before returning:

CPU0 (remove)                     pm_wq
of_dp_aux_depopulate_bus_void()
  ... -> pm_runtime_get_sync()
  ... -> rpm_suspend(aux_ep)
    rpm_idle(parent, RPM_ASYNC)
devm_irq_release()
  free_irq(dp->irq, dp)
                                  rpm_suspend(parent)
                                    msm_dp_pm_runtime_suspend()
                                      disable_irq(dp->irq) <-- freed IRQ
pm_runtime_disable_action()

If RPM_REQ_SUSPEND is still pending when pm_runtime_disable_action() runs,
__pm_runtime_barrier() cancels it without suspending, leaving clocks and
PHY enabled.  Any runtime resume between free_irq() and
pm_runtime_disable() also calls enable_irq(dp->irq) on the freed IRQ.

> =20
>  	msm_dp_aux_unregister(dp->aux);
>  	dp->drm_dev =3D NULL;
>  	dp->aux->drm_dev =3D NULL;

[Severity: Medium]
Can clearing dp->drm_dev and dp->aux->drm_dev here race with a live eDP
AUX backlight user and cause a use-after-free of struct drm_device?

With of_dp_aux_depopulate_bus() removed, panel-edp and its
dp_aux_backlight sysfs device remain active across component unbind, while
msm_dp_aux_unregister() only tears down the AUX chardev and i2c adapter.
msm_drm_uninit() then immediately frees ddev via drm_dev_put().

A concurrent write to dp_aux_backlight can load aux->drm_dev before unbind
clears it and then dereference freed ddev->dev in __drm_to_dev():

CPU0 (unbind)                     CPU1 (backlight sysfs)
                                  dp_aux_backlight_update_status()
                                    drm_edp_backlight_set_level()
                                      load aux->drm_dev
msm_dp_display_unbind()
  dp->drm_dev =3D NULL
  dp->aux->drm_dev =3D NULL
msm_drm_uninit()
  drm_dev_put(ddev)  /* freed */
                                      drm_err(aux->drm_dev, ...)
                                        __drm_to_dev() <-- use-after-free

The same race applies to dp->drm_dev in the runtime PM callbacks triggered
by those AUX transfers, where drm_dbg_dp() evaluates __drm_to_dev() even
when debug logging is disabled under !CONFIG_DRM_USE_DYNAMIC_DEBUG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D1
