Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8666606A68A
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTE5bZTd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DABD10E2AB;
	Tue, 29 Dec 2026 15:59:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11D9910E2AB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:59:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ADB2A4132C;
 Tue, 29 Dec 2026 15:59:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7195E1F000D9;
 Tue, 29 Dec 2026 15:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798559992;
 bh=mgm236aa2H1ZOVg4Y+pBR5fblpHjwy+dR4z8tU92RAY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jTE5bZTdvJWuSxSsGW7pDNNKyf6PNracCDk2Rda0nM/zDMBjAy6MiFLIqcqwPyNIM
 YaCZBMoewfEoklZk4vhTuHDUJuy8+6Ld7GLY9M+XMlMG6WlR7X7jUDsQO7BhU/UPiM
 pC+Cpb/5qK4znTVY1jCBAY0NPzu8PGudOzMJ3VBpC16WeNuGl370JGHNZv0+leocAX
 SWwWOfFohe3hkMfLEYFnQ+dcHngd+L55EcVdKVrf9+hHKDIKx1A2lPuihEC28qBD8P
 okdDsTkOta2n/E6MkIheFStGmJ3v2AqE4pbnuydw6I6r0iNe05Ha/3o5QLputVstul
 78ikSBAnJR9jQ==
Message-ID: <sashiko-outbox-291752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/6] drm/msm/dpu: filter writeback modes using
 writeback maxlinewidth
To: "Mahadevan P" <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-lm_fixes_final-v5-5-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
 <20261229-lm_fixes_final-v5-5-a8f2cdba78cd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:59:52 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dpu: hardcode catalog->wb[0] in dpu_wb_conn_get_modes()
--

commit 3456a498f5c64c03dcd4f3a145fac8bc68c87709
Author: Jessica Zhang <jesszhan0024@gmail.com>

drm/msm/dpu: filter writeback modes using writeback maxlinewidth

This commit changes dpu_wb_conn_get_modes() to filter writeback modes
using the writeback block's maxlinewidth instead of max_mixer_width.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c b/drivers/gpu/=
drm/msm/disp/dpu1/dpu_writeback.c
> index 44797c9443ac0..25f8e47bc9d99 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c
> @@ -15,14 +15,7 @@ static int dpu_wb_conn_get_modes(struct drm_connector =
*connector)
>  	struct msm_drm_private *priv =3D dev->dev_private;
>  	struct dpu_kms *dpu_kms =3D to_dpu_kms(priv->kms);
> =20
> -	/*
> -	 * We should ideally be limiting the modes only to the maxlinewidth but
> -	 * on some chipsets this will allow even 4k modes to be added which will
> -	 * fail the per SSPP bandwidth checks. So, till we have dual-SSPP suppo=
rt
> -	 * and source split support added lets limit the modes based on max_mix=
er_width
> -	 * as 4K modes can then be supported.
> -	 */
> -	return drm_add_modes_noedid(connector, dpu_kms->catalog->caps->max_mixe=
r_width,
> +	return drm_add_modes_noedid(connector, dpu_kms->catalog->wb->maxlinewid=
th,
>  			dev->mode_config.max_height);
>  }

[Severity: Low]
Should dpu_wb_conn_get_modes() use to_dpu_wb_conn(connector)->maxlinewidth
instead of dpu_kms->catalog->wb->maxlinewidth?

dpu_kms->catalog->wb->maxlinewidth hardcodes catalog->wb[0], while
dpu_writeback_init() already stores the connector's resolved writeback
block limit in dpu_wb_conn->maxlinewidth (as used in
dpu_wb_conn_atomic_check()).

If a catalog lists another writeback block before WB_2 or defines multiple
writeback blocks with different limits, mode filtering and atomic check
will disagree.  Using dpu_wb_conn->maxlinewidth also drops the priv and
dpu_kms lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-lm_fixes_f=
inal-v5-0-a8f2cdba78cd@oss.qualcomm.com?part=3D5
