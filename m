Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060C0606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPy3l+3B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BD9810E9FF;
	Sun,  6 Dec 2026 19:48:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1232510EA37
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 19:48:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 680DE6014B;
 Sun,  6 Dec 2026 19:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1214D1F00A07;
 Sun,  6 Dec 2026 19:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796586493;
 bh=6C2BiGP8mUF8vLWRR/PtRXZMSZepidhmKRAWmEtTTWs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nPy3l+3BZP+Wt7MKSCWC/eBVgFibKMt1m9uwxVxaNWFZd+dt/R7zBcOX/Yq5OUtls
 JwlSzG8XgNI/I0kfMpi0wZSGdOsx2sR8VoGI0wCiR+sOvxcz8xwg46FnZs51DFoibl
 4VxGT82cfWQ67U3/Fz94OI/vJ+yscbUE7udLsfVuhfb5mZACjgtl31uSu0txdAYnIN
 NhTKojYu6TKKqVDo2FJL2lrvC2Zd+yxr/xyqjSydAeMotNKl+3gAtrgYs3H1k61yuS
 pcnLy+CpteD00ENK+473Ad7Qr5FZG2Y+A3/YKm707ibqK2U4k/yqn7u6cKKrQknxFZ
 dqd5ZPSKOSrnA==
Message-ID: <sashiko-outbox-252809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] drm/msm/dp: reset and recalibrate AUX on
 hardware DP_AUX_ERR_TOUT
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-4-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
 <20261206-drm-msm-dp-aux-resume-v4-4-d5de744e8e45@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:48:12 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dp: unclocked PHY write via phy_calibrate() on
  DP_AUX_ERR_TOUT
- [Low] drm/msm/dp: duplicate DP_AUX_ERR_TOUT handling in
  msm_dp_aux_transfer()
--

commit 7709156e8830cc9c73fb10b311af8d7797fbcd2c
Author: Robert Ijtsma <robertijtsma@gmail.com>

drm/msm/dp: reset and recalibrate AUX on hardware DP_AUX_ERR_TOUT

This commit converts hardware DP_AUX_ERR_TOUT completions in
msm_dp_aux_transfer() to -ETIMEDOUT before the ret < 0 check so that
they trigger retry accounting, periodic phy_calibrate(), and
msm_dp_aux_reset().

> diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_=
aux.c
> index 5ef67b93173bc..bf27f87c1c6b9 100644
> --- a/drivers/gpu/drm/msm/dp/dp_aux.c
> +++ b/drivers/gpu/drm/msm/dp/dp_aux.c
> @@ -426,6 +426,9 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux =
*msm_dp_aux,
>  	}
> =20
>  	ret =3D msm_dp_aux_cmd_fifo_tx(aux, msg);
> +	if (ret >=3D 0 && aux->aux_error_num =3D=3D DP_AUX_ERR_TOUT)
> +		ret =3D -ETIMEDOUT;
> +
>  	if (ret < 0) {
>  		if (aux->native) {
>  			aux->retry_cnt++;

[Severity: High]
Can routing DP_AUX_ERR_TOUT into the ret < 0 branch call
phy_calibrate(aux->phy) while the DP PHY is exited?

When a connected external DP display is disabled (for example via DPMS
off), msm_dp_display_unprepare() calls msm_dp_display_host_phy_exit()
while leaving aux->enable_xfers set.

A later native DPCD access, such as a short-pulse HPD IRQ via
msm_dp_irq_hpd_handle(), resumes only the DP host in
msm_dp_pm_runtime_resume() without re-initializing the PHY.  The AUX
transfer then hits DP_AUX_ERR_TOUT and calls phy_calibrate() on retry 5.

Neither phy_calibrate() nor qmp_combo_dp_calibrate() /
qmp_usbc_dp_calibrate() checks if the PHY is initialized before writing
QSERDES_DP_PHY_AUX_CFG1.  That unclocked MMIO write with clocks and
regulators off and resets asserted can cause a bus hang or SError panic.

Guarding calibration against an exited PHY in the QMP PHY drivers, or
disabling AUX transfers while the PHY is exited, would avoid this.

[Severity: Low]
Does converting DP_AUX_ERR_TOUT to -ETIMEDOUT here leave the
case DP_AUX_ERR_TOUT arm in the else branch unreachable?

Moving the if (ret >=3D 0) switch (aux->aux_error_num) block ahead of
if (ret < 0) would handle DP_AUX_ERR_TOUT in one place without dead code
while keeping exhaustive -Wswitch coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-drm-msm-dp=
-aux-resume-v4-0-d5de744e8e45@gmail.com?part=3D4
