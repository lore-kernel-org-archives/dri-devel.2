Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EF2606A333
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJRu21mG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B20FD10E64E;
	Sat, 26 Dec 2026 18:19:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B93A10E64E
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:19:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FE39434F5;
 Sat, 26 Dec 2026 18:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EBA1F000D9;
 Sat, 26 Dec 2026 18:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798309161;
 bh=X9rhNc6oCgOUJdOdGWxAny/ZdO1fi6JgQ/bII43L5fw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FJRu21mGe9B0e0JRkDixoUz17Jd8vbEabuF3mk8wTYe45dz4quGxK0jgX91sLtNMQ
 pliNrqxMFg/UQUku7eyOQGrRDE6ZPWD3/UXr7ZzOTdZ7ofhDYhktl72pFJnDfouBcb
 y2Q1hWhp2lvSWuH9aI6K17L4ZAtM9vhk/htwvo7M7vlRNFfJoooKG+J6rYP15iw0f/
 3O6meyjWXEF2JlRTjN96bkbT8cgZNb8feZboV96MW3S7DpZCwafjgxddkORxioLvG1
 cc+0GMgeBNAF7YQMYOIVgPuKuDeNbGg1nWwTyEDSSeVPHxUnJJrJxhOktMueyURGxl
 f/voy2XgAdzMw==
Message-ID: <sashiko-outbox-289153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()
To: "Bin Kong" <0x200kb@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com>
References: <20261227-lumia-10-msm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:19:20 +0000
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
- [Low] drm/msm: Fixes trailers cite refactorings instead of introducing
  commits
--

commit 195e7063d7ece60b728ab2f758494fab1e1dafea
Author: Bin Kong <0x200kb@gmail.com>

> drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()
>
> a2xx, a3xx, a4xx, and a5xx submit paths skip
> MSM_SUBMIT_CMD_CTX_RESTORE_BUF when ring->cur_ctx_seqno matches
> submit->queue->ctx->seqno. While a6xx_gpu resets
> gpu->rb[i]->cur_ctx_seqno =3D 0 inside its hw_init(), a2xx through a5xx
> do not. After runtime suspend/resume or GPU recovery triggers
> msm_gpu_hw_init(), hardware state is reset, yet the first submit from
> the previously active context skips its context restore buffer.
>
> Reset cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init() once
> gpu->funcs->hw_init() succeeds so every Adreno generation restores
> context state on the next submit.
>
> Tested on Nokia Lumia 1020 (MSM8960v3 / Adreno 225) with runtime
> autosuspend enabled.
>
> Fixes: 1d054c9b8457 ("drm/msm: Drop priv->lastctx")
> Fixes: 3241504ea261 ("drm/msm/a6xx: Track current_ctx_seqno per ring")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>

[Severity: Low]
Are these the right Fixes tags?  1d054c9b8457 ("drm/msm: Drop priv->lastctx=
")
and 3241504ea261 ("drm/msm/a6xx: Track current_ctx_seqno per ring") only
refactored context tracking; priv->lastctx was already not cleared on GPU
re-initialization or recovery before them.

Citing the October 2024 commit can also prevent automated stable backporting
to older LTS kernels.  Should these be replaced with the commits that added
runtime PM re-initialization and GPU recovery:

  Fixes: eeb754746b14 ("drm/msm/gpu: use pm-runtime")
  Fixes: bd6f82d82894 ("drm/msm: add basic hangcheck/recovery mechanism")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-10-m=
sm-gpu-ctx-seqno-v1-1-660c6d08d9be@gmail.com?part=3D1
