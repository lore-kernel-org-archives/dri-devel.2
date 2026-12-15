Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8677C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9BNiJTz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4BF41121A7;
	Tue, 15 Dec 2026 18:09:43 +0000 (UTC)
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com
 [74.125.224.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C124811219F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:09:31 +0000 (UTC)
Received: by mail-yx1-f47.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so1115687d50.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358171; x=1797962971; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
 b=p9BNiJTz89A4N22sdsvd0NLkCAYuOzYLB6CMm5uPjnVq2lYO9TYWtOYR5NPsV/u/mN
 SwNVauK/tLw10UWpHikJzQzsg62DMJqy6ASMCKp0w1KES79ePNNS6Icf+cDIF06/M7ge
 dHAq3yohzEHhc6985ICKFkTPupbyJgNVAlxlvXSPsx0T5XX9v3vPEfKaH//FtHhloef7
 OA6AMDQSx19HsWBFVLHDPc7fpR6ahudtfcI4uorCb5tnqnv41zc49Ni/NNO+sSDZRG52
 vVBdtH0sJIWf5W1VthXVq6UHEz8L1fZDWaUfiw2K6MMSNcg86wKwVddOoQquWkX87Qee
 PPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358171; x=1797962971;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tv5EdNzZNQUDcN0nOlu8dcFeySHz3CKkeGLL4Sfz4iE=;
 b=z0Z7uXVE0lP98+ZUl/r25mu/RXmanYJncnuSeThUr8P84FwuvVxR0fKanRXXDoRDgK
 8ZuXYZGwK/sZ222J3+bQa4oCCvCDZcCwOXWON1WSTr3SPFJh+9NA2vCdcuekaIOazDRZ
 cGwXBN81TgONa7CNNMpMAGdyIMnNDj+7j8kdsH3KuNFO35mwa2BSqAiG8KusW17Lw+Oi
 9Hji6aPHs4zka5iolxgg27CK8E2pGTBaNWcqQXZFodHw7sbKlki3PIQIMrH+tFtmwlwC
 m/Xe9n3jF/QmYmRSoSxTK2Dwzr9W0kSSEzbWnvI0xGPqBBxaAzFatw1cqMVoK3Ixs/RD
 GZ7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFE+mzQVMzG1jLMAZfBtzIVOqf3ip0iZ5KTgMmvfXkfg0mmXuEvb+wME7e8lL1+rAOflpBR7bmfUI8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFymHtcoRnM7IpZLKtKzUxanS6L9hyutScstyGuHvgIs4FlLeZY
 aM7ksiBEY0PMGlQqmhToYylqFLwOwxjTCjjtxGwUrM8k301VtAUiPf8Ecr6IFT/E0CY=
X-Gm-Gg: AZFdTZdX1JitXdJPF1B3DLDcHnijuiH8NsDSrC2E1eX58p387XH7hoL05Ztm9GtNw22
 aVJf69ezD+U2xRWo+CRJ9W2VpRsHVoofG3NZ7i9Xdjfxydf9j6mt4EKxuBVrQybpfUmQgf5zFuJ
 3jIEnAGpLqlxcSmAFYZdxoI1699JCMadHt7TdpY6agftt/EkMcm/Luoj+PHsg510gD8qNg+bdjU
 I8pMQBk0w1heQ6xwa2gK2NUVbPAzcJ68Sf4KmceqX6zCX6bMZQJ4kqQIO8D1ga18tsfc0eW2wLC
 S0BqUYy+m7dFYVW6PEyA4PkJiPQ9sVU+bg/LL3x5oIfmksfy6A0ycFSs2iyGP3Ji16Zar85hTcK
 bM579zxgoqduVZktIezrHxEBszyI48VjFdymyUSAYGCSirSQsO72MasXoJf3ZLANRMZwTFUBuur
 Ue6Vhx/bEBlIPdNuwAGfVMAyqc5oexPuKkgI9dB5jisJFQ+yZWzmWRJC21q5Y3YWN17CyGaPFWy
 mQD6XUq1ZumC+ltE+uzL+C+56Tj8Bhcg/9eDze2VpRjb8YXW5rVTjMgp/NA9wEQHwNxh3okHUUR
 N4JQzY9oahOhFBUUukRaU96n87hvzuoR4HkZe+phl6A4W5c+SBP/99BWohZKGa6PGT547q9Xo71
 WFhsceX3XuwPsXhIKhebIPbpY3vLoyKBv0hRJsOwqDeKb5XTTUyk76AS0yUCG1eE=
X-Received: by 2002:a05:690e:c8a:b0:67d:b34c:9f08 with SMTP id
 956f58d0204a3-68067e20aecmr4549655d50.50.1797358170577; 
 Tue, 15 Dec 2026 10:09:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095382792sm979227d50.10.2026.12.15.10.09.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:09:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:24 -0500
Subject: [PATCH v6 5/5] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-5-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3534; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=A7anqQ0uYOmfYW0SgW5O0kZJgv4F3VxeGcAFNF3p8Kc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLyEysk27mdPVpOR24/ob5AlDVLpeiDy4OyOF89G
 ed9p2o6PrIwiHExzBRTZIlbr8gyq23HUp/T0r9g5rAygQyRFmlgAAIWBr7cxLxSIx0jPVNtQz1D
 IEPHKB4ip8egkVlcXJpapJtWUOSQl1+SWJKZn1esl1+QmleQXqCXlplWkpGRX1ScCjRCLy+1xNT
 V0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0pyBi1MA5prjcxj+ZxtrbHVZbJ
 1ZU3lWavrGM/Lp+y8UVfzVZ2jKl/tYavb5OsM/q0ilvrqp89vLmt6/t5rwlrmkyiRrSbIZ49R7E
 S4aeQK8AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added a
MES branch to amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq()
that unmaps the legacy queues through MES and returns before the KIQ
path, bypassing its check that skips the unmap after a job hang. That
check later became amdgpu_in_reset(), in commit 7b1ebbe856fc
("drm/amdgpu: Avoid kcq disable during reset") for
amdgpu_gfx_disable_kcq() and in commit 11815bb0e309 ("drm/amdgpu:
partially revert "reduce reset time"") for amdgpu_gfx_disable_kgq(),
since the reset tears down and rebuilds the queues anyway. The MES
branch never got a check at all.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. That runs after a reset too, when MES is
back up, and has to happen then as well, so do it through MES directly,
which gfx11 always uses.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 570f0f3a2ea5..49058043544f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQDs belong to the user queues.
+		 */
+		for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[i],
+						      PREEMPT_QUEUES, 0, 0, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

