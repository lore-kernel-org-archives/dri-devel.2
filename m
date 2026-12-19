Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA58D606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+QhCQry
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4401210EBFF;
	Sat, 19 Dec 2026 15:34:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4526F10EBF9
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:34:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDB5F44FB6;
 Sat, 19 Dec 2026 15:34:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADFEB1F000D9;
 Sat, 19 Dec 2026 15:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797694465;
 bh=z4KwKoK4gVK/EUheQWx0y0/bXsxeSIJBJxoNHCQh2r4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y+QhCQryDaHmiyUYy1yUbvU45AaR9UMNr5A1dzutfIrqDTLY/YfwKZnYwpKqgitRc
 33vnt9lZxUclsheWUlxIGKWr/a2Io/gZSpq71diympVrblVRfBeqYvSLuoiAODHpAo
 F4GEpuYLAbFnP0b4Pa69FcePbsDwl2Ol1wqqCqyNjmNoA9UxaerqqQMIR95+2BccEC
 9m1TeVVNmrDp0OELwFu1CGPZGe/6tw+DCdAsOoPVp7jl7igp++iyZ5K3igF2JlTAVt
 tSoausGjNk6ORTzc7t9uFmb5XH2uyXK7sjuA9TMat3qqEuVb2Yf/51X/DDDuY9pgVe
 Yk+DxNxo9KYdA==
Message-ID: <sashiko-outbox-279606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:34:25 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dpu: zeroing mixers skips disabling DSPP PCC/GC in
  hardware
--

commit 1d7ceccfc6f55bc1762345035e9650df4a0e742d
Author: Beat M. Liechti <beat@softbase.tech>

drm/msm/dpu: clear stale mixer state when reassigning CRTC resources

This commit zeros cstate->mixers before repopulating it with the newly
reserved hardware blocks in dpu_crtc_assign_resources().

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 42d0a529b4d51..0860f7bd8e91f 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1461,6 +1461,7 @@ static int dpu_crtc_assign_resources(struct drm_crt=
c *crtc,
>  		return ret;
> =20
>  	cstate =3D to_dpu_crtc_state(crtc_state);
> +	memset(cstate->mixers, 0, sizeof(cstate->mixers));
> =20
>  	num_ctl =3D dpu_rm_get_assigned_resources(&dpu_kms->rm, global_state,
>  						crtc_state->crtc,

[Severity: Medium]
Does zeroing cstate->mixers prevent _dpu_crtc_setup_cp_blocks() from
disabling PCC and GC in hardware when userspace clears CTM and GAMMA_LUT?

When both properties are cleared on a CRTC that previously had either
enabled, dpu_crtc_get_topology() sets num_dspp to 0 and dpu_rm_reserve()
can re-reserve the same layer mixer without reserving its inline DSPP.

With hw_dspp now NULL, _dpu_crtc_setup_cp_blocks() skips the mixer instead
of calling setup_pcc(dspp, NULL), setup_gc(dspp, NULL), and
update_pending_flush_dspp().

Because _dpu_crtc_setup_cp_blocks() is the only place that writes PCC_DIS
and GC_DIS, and dpu_kms_enable_commit() keeps MDSS powered across the
commit, the old color correction stays active in hardware until a full
MDSS power collapse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-dpu-no-res=
ource-swap-v3-v4-0-bc2ca86ca387@softbase.tech?part=3D1
