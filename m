Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837A4606A337
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahpgt1y4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D45C910EB7A;
	Thu, 24 Dec 2026 18:38:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDDC710EB7A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:38:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D9F940BEB;
 Thu, 24 Dec 2026 18:38:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1608D1F000D9;
 Thu, 24 Dec 2026 18:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798137514;
 bh=MU+6BKzSwjWsbl6ddLwOsrTcVhA34+8X95rL1PSrFwE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ahpgt1y48WyS6KC0PyC971f35bGDV2bRqijKyuJRDEjMLArRD9am0NVdXSIu/IBU4
 cpx4FTR5mKp1kWF22cA2b2RpdO01kIN/9GkZ6HKDUT3KvZnKa69wGE8Cx2AmEhfJhH
 /o/XVH/NzfntXwLEx4T7GywXbOYpwZj+pmRyEbkblsrSbTeIxz0yad5IG1Bon4EX0c
 8G4OxeSbAMRg+qKjlyi/DNVDJmUDRRi47LBRx2zv/OSiZES1DrYsHowewo4BafGHlb
 SpNp9wNlFkGUKw5EV5U918N24U7bMjrlt6wtvhPVDFPzYJYsHI2v85nMZRreaSqgu7
 gpIt8qCvIQkuQ==
Message-ID: <sashiko-outbox-287592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] drm/msm/dpu: always reserve the DSPPs wired to
 the mixers of a CRTC
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
 <20261224-dpu-no-resource-swap-v3-v5-1-986dfb46f037@softbase.tech>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 18:38:33 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: _dpu_rm_reserve_lms() exposes stale hw_dspp
  before patch 2
--

commit e26560c7c57bc6307a2d284b273586706c8edffa
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm/dpu: always reserve the DSPPs wired to the mixers of a CRTC

This commit changes _dpu_rm_check_lm_and_get_connected_blks() and
_dpu_rm_reserve_lms() to reserve the DSPP hardwired to each assigned layer
mixer even when CTM and GAMMA_LUT are unused.

Link: https://lore.kernel.org/r/179812256487.2039800.15463528572196046351@o=
ss.qualcomm.com

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm=
/disp/dpu1/dpu_rm.c
> index 7e77d88f89592..d905af876d0a7 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c

[ ... ]

> @@ -418,8 +416,8 @@ static int _dpu_rm_reserve_lms(struct dpu_rm *rm,
>  	for (i =3D 0; i < lm_count; i++) {
>  		global_state->mixer_to_crtc_id[lm_idx[i]] =3D crtc_id;
>  		global_state->pingpong_to_crtc_id[pp_idx[i]] =3D crtc_id;
> -		global_state->dspp_to_crtc_id[dspp_idx[i]] =3D
> -			topology->num_dspp ? crtc_id : 0;
> +		if (dspp_idx[i] >=3D 0)
> +			global_state->dspp_to_crtc_id[dspp_idx[i]] =3D crtc_id;
> =20
>  		trace_dpu_rm_reserve_lms(lm_idx[i] + LM_0, crtc_id,
>  					 pp_idx[i] + PINGPONG_0);

[Severity: Medium]
Can always reserving the mixer's DSPP here expose a stale mixers[i].hw_dspp
pointer before the next patch in the series is applied?

Previously, a CRTC without CTM or GAMMA_LUT left mixers[i].hw_dspp NULL.
With this change, assigning a DSPP-equipped mixer (such as LM_0 on sc7280)
populates it.

If a later modeset moves that CRTC to DSPP-less mixers,
dpu_crtc_duplicate_state() copies the old pointer, dpu_rm_release() frees
the DSPP for another CRTC, and dpu_crtc_assign_resources() leaves the stale
mixers[i].hw_dspp entry behind for i >=3D num_dspp.

Once a second CRTC reserves that DSPP, both CRTCs alias the same
dpu_hw_dspp.  Because lock_crtcs() serializes commits per CRTC, the first
CRTC's _dpu_crtc_setup_cp_blocks() can write PCC_DIS and GC_DIS into the
second CRTC's active DSPP and stage DSPP flush bits on the wrong CTL.

Commit "drm/msm/dpu: clear stale mixer state when reassigning CRTC resource=
s"
later in this series fixes this and does not depend on this patch.  Since
this commit carries Cc: stable@vger.kernel.org, should that patch be ordered
first to avoid breaking git bisect and standalone stable backports?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dpu-no-res=
ource-swap-v3-v5-0-986dfb46f037@softbase.tech?part=3D1
