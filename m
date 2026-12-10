Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7CA606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUXCnJp1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35B88112DA7;
	Thu, 10 Dec 2026 18:22:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44363112D8F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:22:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4BFE660EEB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:22:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4FAD1F00A04;
 Thu, 10 Dec 2026 18:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926950;
 bh=rm0eyXpvlMpIGHFWXTofrHqkl6UNRUi0owvmt9H6OZM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aUXCnJp16wb6ym/KfCEmZZpQR6Sci7OTfSCtyjFpSde9/me+VI8Jm2I5rfObOXaKO
 LIhBr2j/etrhNC2w4k0rE8II7lBZdEx28rKQkiTfqrNPTN8KX8tzyPR8bo1sa8XKMF
 SIHV1KALfkNTN5B6/OCTUs9ntaDx3yNwbyrwHnv9x1EtQtRVVZ6Y37y9DYNLr/c5gp
 c6Hmxr5kxBB33RxoErz48bnAcM4MArBHMADmtwE3wBH1+przAuvAvm/LphwH9udZdn
 lp3FCCNl195NMw6kl4iYLbOKHAIbrUl8BJdcmPoJrrqtQFmwQiTboHdStSQ4pmxVdM
 fppB7dxOLXz1g==
Message-ID: <sashiko-outbox-261837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/16] drm/msm/a6xx: Wire up IFPC on A690
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-15-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-15-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:22:29 +0000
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
- [Medium] drm/msm/a6xx: data race on ifpc_counter_last and ifpc_count
  across hw_init()
--

commit e4f79cfaa27b7c37a882a4cf6fb38db20188909a
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Wire up IFPC on A690

This commit enables IFPC on Adreno A690 by setting ADRENO_QUIRK_IFPC and
reusing the A650 IFPC and power-up register lists.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 256eb56308040..3daef84830434 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -1437,7 +1437,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  		.gmem =3D SZ_4M,
>  		.inactive_period =3D DRM_MSM_INACTIVE_PERIOD,
>  		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> -			ADRENO_QUIRK_HAS_HW_APRIV,
> +			ADRENO_QUIRK_HAS_HW_APRIV |
> +			ADRENO_QUIRK_IFPC,

[Severity: Medium]
Can setting ADRENO_QUIRK_IFPC trigger a data race on
a6xx_gpu->ifpc_counter_last and a6xx_gpu->ifpc_count during GPU resume?

Enabling this quirk activates the IFPC counter tracking from commit
"drm/msm/a6xx: Expose GMU IFPC entry count in debugfs".  On runtime PM
resume, a6xx_gmu_pm_resume() resumes devfreq before hw_init() runs, so
a6xx_gpu_busy() (under df->lock) races with hw_init() (under gpu->lock):

CPU0                              CPU1
a6xx_gmu_pm_resume()
  msm_devfreq_resume()
    df->suspended =3D false
                                  msm_devfreq_get_dev_status()
                                    mutex_lock(&df->lock)
                                    a6xx_gpu_busy()
                                      a6xx_ifpc_count_update()
                                        if (cur >=3D ifpc_counter_last)
msm_gpu_hw_init() -> hw_init()
  ifpc_counter_last =3D gmu_read()
                                        ifpc_count +=3D cur - ifpc_counter_=
last
                                          <-- u32 underflow / data race

Because a6xx_ifpc_count_update() reads ifpc_counter_last twice without a
shared lock, a concurrent write from hw_init() between the two reads can
underflow the u32 subtraction and permanently corrupt ifpc_count, or
clobber the re-seeded baseline.

In addition, a6xx_debugfs_init() exposes a6xx_gpu->ifpc_count via
debugfs_create_u32(), so debugfs reads perform unlocked plain loads
concurrently with a6xx_ifpc_count_update().  Protecting both fields under
a common lock with a debugfs getter would prevent these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D15
