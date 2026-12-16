Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9D6606A332
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgChNXn0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8274A112BFA;
	Wed, 16 Dec 2026 20:17:47 +0000 (UTC)
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78AAF112BFA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:28 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b4d86f5328so20973977b3.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452247; x=1798057047; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
 b=EgChNXn0YNa06fzakQAGsb7N9B+wFdwjhiXD4hP9C6gRdr2Py3VYUEUcs1h6E7WZ8m
 cxa7yFPcllVYlnvz1+1xhW1Gb3aGMs18bl38M+mtitO3DvIegiRwrEae429G0IAHt/zt
 Q9xvkDGvHfswoLdzDxfusvyaE00rCZoCsWxnwSG4di1Z4FExbCfBje47kbX4gSHdNJWt
 An8JDARnaa4bJWyjNeWMgKRfGzKV7N1r1Na/rfqvdGt4QOfx7AuRLFFQ9OKqqmh2Fjoc
 YVqnwKlPUz7wXM8nBOlZZo45Uzc2F7QrONkAh1afJWjawUCsQfQcAi85A4rlilC9nxQT
 3JZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452247; x=1798057047;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xCSmYC3j9xMnM0caw85/vs4f0E1s7aH69AWrctVMsR4=;
 b=MLBWwYgD3dz8duDcReB/pG5KIhx3qwux5l3sslrMnSbEu8q/9tbTtzjl3mz4zv5/qZ
 bS1tZodQ50nt/JIJukOXPYvY6OdA0kN1pHfs8LvalC7Pjr2LJGCRfXsELJRKFDv3atCu
 rfwSuQr7CUwsgchquSitONflq2XPgzv8gTO0ZpY7Jq6n77XNaZY2g/WeydXtA79ZNxon
 ZEvoGh1njeiKKcc9K5dG7+ERZljZpozXp3nUA5iRDqhfXBKoySjX+nWRbvPh8ShCABsd
 fEdbu3QHharnuW/0iZxGIK4w6cqhw1UhIP+5dgW6coMY0Oh7CGAYgEUzqGFGp3zAhCwc
 1BNw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQVjjPRr/7c67iqsJzgu915P/JSbNIU0TSg9SQbXpC/Iqn0Ny3vs5MY9kkl7zp7iWqPrjOOiX9PNI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG71looaidj11veDIeu1MRmhgNrP2JVUQIUHUBnwag3edX0I1Un
 7n/FNCiHTGF4KgNgxloC60tSn2Hovkn28YPSgTVPyc9vbPEWn7rYmdfJ
X-Gm-Gg: AZFdTZegpZCJf4haoDpZ+qgS7OAklTzB/GbkD+xsQsA97NDX2tOAkwBmbJnOZj/1q5i
 6NlDaQdrody1tRzfPQcahFEqdnJ/iVVhq8rzKaC0+nE5cFzEbYu/Vr2ShcQoIAZ/c9QJk1l0QUD
 tJ6SVUteJBWdypRgAwwdVBk/0X/uNqhIswMLRzdwiPM9+N9mJbb+vjw8bKBG1E/nTh3Pubhkwvf
 Ct/HEBtREunGDgT3UQyRQ16JCbvBS5IhVFau/7DXi476xALhhJWT0/Owh/xFPjLkmQzTG/v2wiy
 iCf3CXw6b/jobkpuoHEP2A3npEVBcZ982gUbJpfZZjfkpM4GDb1471FbaBWgChOr7V6ANvgLKR2
 3gjduFr00omuX89Hf/ZLOoIOZSWpPJL7dLRddgXuRKKDhuZkLW3fYpvA21Ui+vJ5p05+ZgXfH7s
 CLUDQS7dvcyOZmX0J4kTQSLNNk+MfcxZ0SVurzjnFRkqhBKJWtvvNpIihs1aKt838on669PNl8I
 VI07A54gzKbHz2d18Uc7BuHhbwjBMrjA+q73k3ixG1V18gzj1POVmK6mwKg4dT/wA54VA1hvXoJ
 vDLvoAk4miahayNenlyAunbZXJYAF2WLzl8AMahvXEC6J+rH41wYZDVOeUeIQBhzUEOnXU0Wa5+
 o8F8pjSMYkwjSmxtbVHnyKpCRxv1HsQfLAfx6wi1OjgvBBBYZeIWph0mtwIVUTwXg9cpnh1OAmx
 rol5cXp9zm
X-Received: by 2002:a05:690c:74c5:b0:8ae:a9c6:2740 with SMTP id
 00721157ae682-8b7bb31d285mr16058887b3.48.1797452246984; 
 Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482551sm29330987b3.38.2026.12.16.12.17.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:26 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:25 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:15 -0500
Subject: [PATCH v7 8/8] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-8-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3404; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=MmWVHgSE/w7tqVwFXxQbIcmnIMpj1dVcVg5HtEGXXjY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh79a+C2iitgTuk3ueXLTtcfnymrva7+PIN12tPlx
 1VPKL6p65jIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPXNekaGL+xHpSWLU844bP9+bpZu66apFWqhJVcS5HWCn/Sz803cxPCHK/HHue9
 pCmzrPfl+TZPkPWU6x53j+cYv0ma3mTfbp0xhAwA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
branch never got one.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, stalling recovery by that much per queue.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps the gfx rings for
a moment to set up the clear state, then unmaps them again so that their
HQDs are free for user queues. This also runs after a reset, when MES
is back up, so unmap them through MES directly; gfx11 always uses MES.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 10 +++++++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..975ae534c4c3 100644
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
index 8a63c68e445a..fd4815df417c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4666,7 +4666,15 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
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

