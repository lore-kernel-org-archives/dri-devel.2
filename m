Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC69606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sfv7U8Z6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0D8E10E9DC;
	Sun,  6 Dec 2026 19:45:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BE9D10E90D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 19:45:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1744642002;
 Sun,  6 Dec 2026 19:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1161F0092B;
 Sun,  6 Dec 2026 19:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796586317;
 bh=+GI/VZOwLXbd2gGGTO7YDGwsQn2tIL43OfUZh1ZZfjQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sfv7U8Z6IntV0rgfYp3b/CzR/kP/gCgmRPkS8KURyIwLDgNo/c3rviK5TOkX2ai7b
 spYLxlJEc3+hlNqTG6Eg1lx0LTyHH/U0qExXhVi5w5onBrTfHvlGL4IqgarKabp3V4
 FyruztE1c+YYTFc4bK1rzhyBst2YptC7tijrvWYeqkVliyQECn2ivwyuj4Jb7YqvXC
 v364VOAqcKOsw6z3KC1PUoRZl1A+fZLBUr1257209U7HJOc3fzSKR2cUHdOv2mPyQR
 hEps9+0wsa8CcOL/tYDe84qMxfsaqjMI1UKKJOqQb/uir5zpNt4LEFHRT0bvuLraKv
 Ri6T5JGx4yxmg==
Message-ID: <sashiko-outbox-252805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] drm/msm/dp: allow AUX reset when internal HPD is
 not used
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-3-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
 <20261206-drm-msm-dp-aux-resume-v4-3-d5de744e8e45@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:45:16 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: data race on enable_xfers in
  msm_dp_aux_should_reset()
--

commit 13efad4384655a20eeb9bfd1f8eb14c917eac3f0
Author: Robert Ijtsma <robertijtsma@gmail.com>

drm/msm/dp: allow AUX reset when internal HPD is not used

This commit adds msm_dp_aux_should_reset() so msm_dp_aux_transfer() can
still reset the AUX controller after a failed transfer on eDP panels and
DP ports using external HPD bridges, falling back to aux->enable_xfers
when internal HPD_CTRL is disabled.

> diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_=
aux.c
> index f16717fb328c0..5ef67b93173bc 100644
> --- a/drivers/gpu/drm/msm/dp/dp_aux.c
> +++ b/drivers/gpu/drm/msm/dp/dp_aux.c
> @@ -118,6 +118,17 @@ static void msm_dp_aux_disable(struct msm_dp_aux_pri=
vate *aux)
>  	msm_dp_write_aux(aux, REG_DP_DP_HPD_REFTIMER, reftimer);
>  }
> =20
> +static bool msm_dp_aux_should_reset(struct msm_dp_aux_private *aux)
> +{
> +	if (aux->is_edp)
> +		return true;
> +
> +	if (msm_dp_read_aux(aux, REG_DP_DP_HPD_CTRL) & DP_DP_HPD_CTRL_HPD_EN)
> +		return msm_dp_aux_is_link_connected(&aux->msm_dp_aux);
> +
> +	return aux->enable_xfers;
> +}

[Severity: Low]
Is this plain read of aux->enable_xfers a data race against
msm_dp_aux_enable_xfers()?

msm_dp_aux_transfer() already returns -ENXIO earlier if aux->enable_xfers
is false, so msm_dp_aux_should_reset() can only see false if an external
HPD unplug updates it while msm_dp_aux_cmd_fifo_tx() is in flight:

CPU0                              CPU1
msm_dp_aux_transfer()
  mutex_lock(&aux->mutex)
  /* aux->enable_xfers is true */
  msm_dp_aux_cmd_fifo_tx()
                                  msm_dp_bridge_hpd_notify()
                                    ...
                                    msm_dp_hpd_unplug_handle()
                                      mutex_lock(&dp->plugged_lock)
                                      msm_dp_aux_enable_xfers(..., false)
                                        aux->enable_xfers =3D false;
  msm_dp_aux_should_reset()
    return aux->enable_xfers;  <-- data race

The two paths hold different locks (aux->mutex vs dp->plugged_lock), so
this is an unmarked data race that KCSAN will flag.  Using READ_ONCE()
and WRITE_ONCE() on aux->enable_xfers in msm_dp_aux_should_reset(),
msm_dp_aux_transfer(), and msm_dp_aux_enable_xfers() would avoid it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-drm-msm-dp=
-aux-resume-v4-0-d5de744e8e45@gmail.com?part=3D3
