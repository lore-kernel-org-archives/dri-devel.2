Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93060606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUxj+sy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE35C10E74A;
	Wed,  9 Dec 2026 23:56:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B7C410E74A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 23:56:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBE8260E0A;
 Wed,  9 Dec 2026 23:56:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C761F00936;
 Wed,  9 Dec 2026 23:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796860583;
 bh=I+3p9WlVY15PJWYWfJY4nE3HPlS+KnVVlbKpNZOqRDM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NUxj+sy8SAxEOzYDnTSBx5D1W+myL89/U5DytQoAJGxCPstOO3Uf9MF+FIdMJrv3/
 Gl4xO0iKH4u1GUm5+Wsl9ph3YFYMuFNbr77/8iMigZlwCICNd1VH5u19sFyiOnjLhy
 ixlkP2fpW2c87C8pQU+qfEGVHoDDRVXX6aSlMjDHjovquaQ4SRQXV2LsasZZR6gUPe
 SdbkPSah/5cxaEAOs3an86m1CFY3pXtrWpPK2xjOxRc+R+VO1A0ewBkSFtmsYrPVHC
 FLcNTs6vEyebGFOkucGmTG6/OsawTOC8ePrn0QQBnCQKBmVStjeKeODE451e0MEiBY
 bB5FekYSF9OXg==
Message-ID: <sashiko-outbox-259874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/a6xx: Create preemption counter record
To: "Connor Abbott" <cwabbott0@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com>
References: <20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:56:23 +0000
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
- [Low] drm/msm/a6xx: duplicate PREEMPT_COUNTER_SIZE macro in a6xx_gpu.h
--

commit a51fcdbcd27ea2df7e1ac71d57c079fac0a16d8c
Author: Connor Abbott <cwabbott0@gmail.com>

drm/msm/a6xx: Create preemption counter record

This commit appends a preemption counter record to each ring's preemption
buffer and programs its GPU address in CP_SET_PSEUDO_REG so RBBM_PIPESTAT_*
counters are saved and restored across preemption.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.h
> index 703120f49db57..b9a3bb9b0a2bf 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h

[ ... ]

> @@ -216,6 +217,8 @@ struct a6xx_preempt_record {
> =20
>  #define PREEMPT_SMMU_INFO_SIZE 4096
> =20
> +#define PREEMPT_COUNTER_SIZE 4096
> +
>  #define PREEMPT_RECORD_SIZE(adreno_gpu) \
>  	((adreno_gpu->info->preempt_record_size) =3D=3D 0 ? \
>  	 4192 * SZ_1K : (adreno_gpu->info->preempt_record_size))

[Severity: Low]
Should this also remove or update the unused A6XX_PREEMPT_COUNTER_SIZE
definition right below PREEMPT_RECORD_SIZE()?

That macro is defined as (16 * 4) with a comment describing the same
appended preemption counter block and has no users, so keeping both leaves
two conflicting sizes for the same buffer side by side.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-drm-msm-pr=
eempt-counter-v1-1-105307c82aea@gmail.com?part=3D1
