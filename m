Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C657606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+MFZ+A4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C918C10E69E;
	Sat, 26 Dec 2026 18:45:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29D6F10E69E
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:45:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E78A342A96;
 Sat, 26 Dec 2026 18:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7791F000DA;
 Sat, 26 Dec 2026 18:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798310724;
 bh=RhOPirLHbV8qQVtcvnxP1aD/iJWu7nimJvtOE0rrCWE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W+MFZ+A4obn7zVn4ktu25ZtHtwE8TwA/vOpSs+zzO+56jPyX08PXJXeoP5csTEWHm
 +b/Rvol1MDcVNoIWIuyLc4CKr1yyYzMrd4tByJ7xBTWNoAA4L5Gq/QHJiy0TzKesRD
 plnZ3fNNIWWEIVYR9LHRLO8EnSTN0+FPYmLAHCoKWQiS9O72zjY32S5/KYc/DzEZzT
 tdd7mZOcALvqV34taKr0lXafhp9TSWEEmeJWzoRybDMdN4PFRSPvm155MKS57uLW6N
 bhw6WQ2Hp+7oFqNnnkVu/sc7uc7pn5efsvSmCPD8ssn9aaXL8PQcnvN9gMGU7UubpT
 8LLBxpaPhgbag==
Message-ID: <sashiko-outbox-289184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2] drm/msm: Reset per-ring cur_ctx_seqno on
 msm_gpu_hw_init()
To: "Bin Kong" <0x200kb@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com>
References: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:45:24 +0000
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
- [Low] drm/msm: redundant cur_ctx_seqno resets remain in a6xx and a8xx
  hw_init()
--

commit e6a4c6a0bc8baeea6788614ceacbd46348e40c48
Author: Bin Kong <0x200kb@gmail.com>

drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()

This commit resets cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init()
after gpu->funcs->hw_init() succeeds so that every Adreno generation
restores context state after runtime suspend/resume or GPU recovery.

> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
> index 1fa22d3d185ad..7a06902013e6b 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -169,6 +169,10 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
>  	disable_irq(gpu->irq);
>  	ret =3D gpu->funcs->hw_init(gpu);
>  	if (!ret) {
> +		int i;
> +
> +		for (i =3D 0; i < gpu->nr_rings; i++)
> +			gpu->rb[i]->cur_ctx_seqno =3D 0;
>  		msm_perfcntr_resume(gpu);
>  		gpu->needs_hw_init =3D false;
>  	}

[Severity: Low]
Now that msm_gpu_hw_init() resets cur_ctx_seqno for every ring, should the
duplicate resets in a6xx_hw_init() and a8xx_hw_init() be removed?

msm_gpu_hw_init() is the sole caller of gpu->funcs->hw_init() and no
hw_init() callback reads cur_ctx_seqno, so the assignment in a6xx_hw_init()
and the reset loop in a8xx_hw_init() are now redundant.

If keeping the fix confined to msm_gpu.c is intentional to simplify stable
backports, those redundant resets could be removed in a follow-up patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-10-m=
sm-gpu-ctx-seqno-v2-1-433c36e47c6a@gmail.com?part=3D1
