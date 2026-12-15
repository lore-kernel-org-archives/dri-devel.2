Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68292606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrIg5o4r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B901310E380;
	Tue, 15 Dec 2026 08:34:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C186210E380
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:34:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F61C418D7;
 Tue, 15 Dec 2026 08:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF591F00936;
 Tue, 15 Dec 2026 08:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797323692;
 bh=dTE1lhhMxVEnYDA40QD5kSdGJZRRozPH29kXXpkKN7c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XrIg5o4rTSP2tBrfV6hHZP6swCQxeumpfPdLiy3Wm6ZvMR455D9twHiH7LnEBmaQp
 hYxO5nEqP97skf6/c1lgAwIWL7WVb7wkgIlAUbi+LAyNW/e9VYzla/1Uen5IIbXJq0
 Zv5KHJ0Z2QSmqZLFK7txmLLcQMFHmRZCm9zn0upq3GMZw7mOMjNV54EBCpT4fDTUsS
 8MpTP12V7IC6eLxeWXdiVM+r7Rer+Gi+YRn883pIl64B+BxnCxyLMT1z8H0J1E8JVX
 sH5Fhcsh2OJiMqB2iuekobmLXCznTzHcqzzEjFQQDpm5cu1UxVcnJblvDLqBabYbTz
 7IboHkdrtZG8A==
Message-ID: <sashiko-outbox-270218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:34:52 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dp: use-after-free of dp->aux after
  msm_dp_display_remove()
- [Medium] drm/msm/dp: drm_dev UAF race between unbind and eDP AUX
  backlight
--

commit 43eacfc680d1edb8f410ba85b5a2d9bb526d8070
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/dp: don't depopulate the eDP AUX bus on component unbind

This commit removes the of_dp_aux_depopulate_bus() call from
msm_dp_display_unbind() so that the eDP AUX bus is only torn down by the
devm action registered at probe time.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..bcbcb1aa013fc 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev,=
 struct device *master,
>  	struct msm_dp_display_private *dp =3D dev_get_dp_display_private(dev);
>  	struct msm_drm_private *priv =3D msm_drm_get_priv(master);
> =20
> -	of_dp_aux_depopulate_bus(dp->aux);
> -

[Severity: High]
Can removing of_dp_aux_depopulate_bus() here cause a use-after-free of
dp->aux when the eDP driver is removed or the msm module is unloaded?

The driver core runs msm_dp_display_remove() before devres_release_all()
invokes the devm action of_dp_aux_depopulate_bus_void(dp->aux):

drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_display_remove() {
	component_del(&pdev->dev, &msm_dp_display_comp_ops);
	msm_dp_display_deinit_sub_modules(dp);
	platform_set_drvdata(pdev, NULL);
}

msm_dp_display_deinit_sub_modules() calls msm_dp_aux_put(dp->aux),
destroying aux->mutex and freeing dp->aux while panel-edp is still bound.
devres_release_all() then runs of_dp_aux_depopulate_bus(dp->aux), reading
aux->dev from freed memory and calling panel_edp_remove().

panel_edp_remove() then issues DP AUX transfers (via panel_edp_shutdown()
or pm_runtime_dont_use_autosuspend()), invoking aux->transfer() on freed
memory.  msm_dp_aux_transfer() also resumes runtime PM after drvdata was
cleared, causing msm_dp_pm_runtime_resume() to dereference a NULL offset.

Depopulating the AUX bus in msm_dp_display_remove() before
msm_dp_display_deinit_sub_modules() would keep dp->aux and drvdata valid
while the child device is torn down.

>  	msm_dp_aux_unregister(dp->aux);
>  	dp->drm_dev =3D NULL;
>  	dp->aux->drm_dev =3D NULL;

[Severity: Medium]
Does leaving the eDP AUX bus populated across unbind introduce a
use-after-free race on struct drm_device with DP AUX backlight writes?

Because panel-edp and its dp_aux_backlight sysfs device now remain live
across component unbind, a concurrent write to the backlight can race with
msm_dp_display_unbind() and drm_dev_put():

CPU0                                CPU1
dp_aux_backlight_update_status()
  drm_dp_dpcd_access()
    ...
      msm_dp_display_host_init()
        drm =3D dp->drm_dev;
                                    msm_drm_uninit()
                                      msm_dp_display_unbind()
                                        dp->drm_dev =3D NULL;
                                        dp->aux->drm_dev =3D NULL;
                                      drm_dev_put(ddev);  /* frees ddev */
        __drm_to_dev(drm)  <-- use-after-free

msm_dp_display_unbind() clears dp->drm_dev and dp->aux->drm_dev without
synchronizing with active AUX transfers or runtime PM.  Under
!CONFIG_DRM_USE_DYNAMIC_DEBUG, drm_dbg_dp() unconditionally evaluates
__drm_to_dev(drm), dereferencing freed ddev->dev even when debug is off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dpu_unbind=
_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com?part=3D1
