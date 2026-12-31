Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0EF606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3myOS5B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D95E10E848;
	Thu, 31 Dec 2026 20:42:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA2910E848
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:42:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CF9D6010F;
 Thu, 31 Dec 2026 20:42:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975C51F000C4;
 Thu, 31 Dec 2026 20:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749764;
 bh=XE5W/6te+x3bKpn9qC9SY594Hyg0eWeEjqKt5AyX9Ao=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V3myOS5Bcb+67prU5vW1Ce6mJiMNUkLvp3CLacPjkCvaSMAR3YQNUS4QD+dGkO5vv
 D6O75MEhyElzEzq4rDKyJZQyv2RSMUXC98bECDN7nids5eomG/6KbMK4tuRMOJwvWR
 k5mEJtzlQIjyWflH6kM4biaqGv7X8mGyR1Qw2aiQ2dK+64qEPiUTvQ0K8B5QgrdD/S
 bsGYQZKj8T2WXkQy3NBQUBILp1TMXDd19F+nPYNBTlI4OwmnoDPpU7CpQvH+EZmzsl
 i0yJ2fzkVitf/QRnow6WpKLHZVbQRg6Gc8yQJox/BZihLtWJhZwb8u4jSZNUaSoVe1
 ymQ+BWVYQQaYw==
Message-ID: <sashiko-outbox-294255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/hdmi: free the IRQ on unbind
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203115.3228281-1-0xbeac@gmail.com>
References: <20261231203115.3228281-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:42:44 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/hdmi: wrong hdmi->dev guard triggers devm_free_irq()
  WARN_ON
- [Low] drm/msm/hdmi: commit message misstates sub-device removal IRQ
  lifetime
--

commit 71937db7bece809ba94ce23c38d34177233b9759
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/msm/hdmi: free the IRQ on unbind

This commit frees the HDMI IRQ in msm_hdmi_unbind() before calling
msm_hdmi_destroy() so the IRQ cannot fire during HDMI teardown.

> The HDMI IRQ is registered against the aggregate DRM device during
> component bind, but msm_hdmi_unbind() destroys the workqueue and I2C
> adapter while the IRQ can still fire, and sub-device removal can free
> the hdmi structure with the IRQ still requested.

[Severity: Low]
Is the claim about sub-device removal freeing struct hdmi with the IRQ
still requested accurate?

On sub-device removal, msm_hdmi_dev_remove() calls component_del(), which
runs devres_release_group() on the aggregate device before returning.
The IRQ is therefore already freed before driver core frees struct hdmi;
the actual window is msm_hdmi_destroy() running before that release.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/h=
dmi.c
> index 6c41d064b440a..c4767149d2910 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -252,9 +252,12 @@ static void msm_hdmi_unbind(struct device *dev, stru=
ct device *master,
>  		void *data)
>  {
>  	struct msm_drm_private *priv =3D msm_drm_get_priv(master);
> +	struct hdmi *hdmi =3D priv->kms->hdmi;
> =20
> -	if (priv->kms->hdmi) {
> -		msm_hdmi_destroy(priv->kms->hdmi);
> +	if (hdmi) {
> +		if (hdmi->dev)
> +			devm_free_irq(master, hdmi->irq, hdmi);
> +		msm_hdmi_destroy(hdmi);
>  		priv->kms->hdmi =3D NULL;
>  	}
>  }

[Severity: Medium]
Can devm_free_irq() trigger a WARN_ON() here when the IRQ was never
registered?

msm_hdmi_modeset_init() sets hdmi->dev before bridge/connector setup and
devm_request_irq(), and its fail path leaves hdmi->dev non-NULL.  If any
of those fail, msm_drm_init() unwinds via component_unbind_all() ->
msm_hdmi_unbind(), hitting WARN_ON(devres_release(...)) in devm_free_irq().

Because struct hdmi persists across unbind and hdmi->dev is never cleared,
a subsequent bind that fails before devm_request_irq() hits the same
warning.  Tracking IRQ registration with a dedicated flag set only after
devm_request_irq() succeeds and cleared when freed would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203115.3228=
281-1-0xbeac@gmail.com?part=3D1
