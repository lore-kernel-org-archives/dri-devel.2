Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26823606A331
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCOrEmcF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 972FB10E9F3;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C58B810E9F3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:03:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE4A04166D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:03:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA0D1F0092B;
 Thu, 10 Dec 2026 18:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796925839;
 bh=NVNsnoHblem025As3rkicIDbwWOaMcGC8t7afvRWWzw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PCOrEmcFqYph4+uWQsEC9ECVHD9B5NspUA20a6rXDDBJCty59AHk6KxEe63lhfkeN
 GHKcUVOwqkFUFV5YCoJNxbLDua3cVh++gRNF7PyOWa9uQzwpw0UlsTHDMgWfkTDvkg
 TJVTdjHZ6WzryRcwy7MQf3W34xJ3uwS2DYfQ2EQ7YdFS80zmcQk604NvgY2+nH50gb
 pq08asAPmfa5KwfaQy6u/9tDw8SC0dj5YpuL9v9pZKYiM+Un+fF/8EXshMrladcs8d
 c5it9fHFP8lddS7Ol8TN+9iEi8vpV0+s7yX4t9TYN1pCS+eCJCd7yBdSwyoToRn346
 Zo0CVPemMWhhw==
Message-ID: <sashiko-outbox-261804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/16] drm/msm/a6xx: Clear boot slumber before legacy
 GMU shutdown
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-7-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-7-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:03:59 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/a6xx: missing Fixes trailer for legacy GMU shutdown OOB
  fix
--

commit cf72858fe5b1061be09762c57d78f0da7e0f0673
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> drm/msm/a6xx: Clear boot slumber before legacy GMU shutdown
>
> Clear GMU_OOB_BOOT_SLUMBER when a legacy GMU shuts down after a
> resume that did not complete hw_init(), before waiting for idle.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
This fixes a bug in the needs_hw_init shutdown path added by commit
f561db72a663 ("drm/msm/a6xx: Fix stale rpmh votes from GPU"), which
left GMU_OOB_BOOT_SLUMBER set on legacy GMUs.  Should this include:

  Fixes: f561db72a663 ("drm/msm/a6xx: Fix stale rpmh votes from GPU")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D7
