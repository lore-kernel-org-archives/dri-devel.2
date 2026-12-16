Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B56C606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYatlUGx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E72FD10E3BF;
	Wed, 16 Dec 2026 17:42:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C96FA10E3BF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:42:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 91CB944166;
 Wed, 16 Dec 2026 17:42:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B531F01562;
 Wed, 16 Dec 2026 17:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797442951;
 bh=KjULKMkm5Lh2u+u8GzPGELOuC1xvbrdR0hXPm0wJ5YY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DYatlUGxqiO2SRe8042xEbhQpK0D9DwXMLhXH1/IBSmjwoFvWfySH2tTKc0dhz8zk
 IBFTsXcoZD/zX+OL3ueBZ6W8SQyjVRzmQFcYH+5T3KTuagxXlHiOomuENgl7JMZc3f
 IHbMJYMX33cNQI3QEDDwnFF5W5kyJw8yC8FTcw9Vqr0Qwy/gfBMdhdeEVnFjzL4mAj
 GJY//+XbqSZw90vm8ko86vzUIV/9VXXWadx6NwVD8agZZEQEed4kitmOuiDB6s088t
 AinijBe6IMSBYnks1OoxCIjZXKYTIpxqPCBm0h1KwGBCh+vbWRVt/M4cIg+j7F6ESo
 7+yKxy3FdqcHg==
Message-ID: <sashiko-outbox-273606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: "Connor Abbott" <cwabbott0@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-2-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v1-2-cbbab670f691@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 17:42:30 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/msm: missing return in adreno_get_param() for
  MSM_PARAM_GMEM_BASE_V2
--

commit 2216bc882230c482292033da5e4d57a0a08caadf
Author: Connor Abbott <cwabbott0@gmail.com>

drm/msm: Add MSM_PARAM_GMEM_BASE_V2

This commit adds the MSM_PARAM_GMEM_BASE_V2 parameter to return
adreno_gpu->gmem_base and updates MSM_PARAM_GMEM_BASE to use
adreno_gpu->gmem_base where older userspace does not depend on 0.

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index 2c0f4d4dad918..c0cda17d9e2f7 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -383,13 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct ms=
m_context *ctx,

[ ... ]

>  		return 0;
> +	case MSM_PARAM_GMEM_BASE_V2:
> +		*value =3D adreno_gpu->gmem_base;
>  	case MSM_PARAM_CHIP_ID:
>  		*value =3D adreno_gpu->chip_id;
>  		if (!adreno_gpu->info->revn)

[Severity: High]
Is a return 0 missing here? Without it, MSM_PARAM_GMEM_BASE_V2 falls
through into MSM_PARAM_CHIP_ID and overwrites *value with the chip ID
(and triggers -Wimplicit-fallthrough).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-msm-gme=
m-base-a7xx-v1-0-cbbab670f691@gmail.com?part=3D2
