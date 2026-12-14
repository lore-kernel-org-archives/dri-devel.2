Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA0A606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H42au3I6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7378010EB36;
	Mon, 14 Dec 2026 14:24:10 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42BED10F64C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:24:03 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4dd5cb4f6so22977557b3.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258242; x=1797863042; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
 b=H42au3I67h10DB/O8WneB6Fx4nvwpg0qxHwqS5b8m9eiAI6fsJurch3SHTm09xOYNw
 aQwgbt/iV0yJbsbrbbBt8xCmv2e84U/ees8nEGLsYohyKp53aNtVLdElHjaoh+DDZ0L1
 Onjb23MxK+mjo9AqufYAufx1ib3fxAqCY20F5xrZ//u/P855+U6Q6Y427J6ZWzEs8Ltd
 EUUDYcT4DIzx4R2eGD9NCN/el3GV/a3mnmGgTk4MjJbPnmmjf9KXuoQcNN/Mo96TjFNY
 h9BvOLIpXWCWHz+oP0V3PZSgFhXT43IC0YwYCR4JeW4QJkO1/smocnkAh0A2OR/x1ieM
 shuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258242; x=1797863042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WOufqQOCYcCztxT+lVxdizividyOVJe9iJL0rvWHNRY=;
 b=D6gBWMksYQZQyDn8r0+uS689fAJcWNtYq9Foda034WLikrkcrhSYtb8Zn89AxY/cwr
 7LC8gDO3x31yO2+EvjtEyJoGzhOmNJD/Yxb/cxdZr450qQ1wThOiFLvL0cdFE2DhCW6H
 pCFYT3stWS1X+wPM0c920wmCWZSUd9S52GHDvsTHPadHsusIBXytoYvQaQdg+DPmdZsN
 jcAPxNqRD5fHu/XGXyiBzoDwr5j7DW5D8TarlALHkdnvg9uTxNZ5cZxUL9WOUBAwpUZW
 0QxGnG6rj2C9SEc8Z55pJGRWqCESd3C1nN9Heesw4LE61OHn+ohf5N6VbWtu/D1C2xKl
 sjiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH1v500oWq7x3KkVceoGCLqJuSeJPAUu07rrE2976GIcesSC64XFOQ4wdrQJnM3RVAsC4tSNgrNW18=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2t7nFRfV/rWziWK2lzaEa5wwrGBcdmszEePemA0+dKYwRIv4O
 Y5ekCjn8uG8EeG1QpjxnF8cu/fMzI8eVIw7MM20/KDBZbNLQ6AqWSg+F
X-Gm-Gg: AZFdTZfd9uXlawEZIW3zJaUrCfBF2kGfcmccijkSqVb0eEiP5mn++H3eP3t9GZZOZsJ
 xPiapLGeXUJxX8WtSkEXrxlvmfmzwq+7Hz9qeDrX+058CQLcp4VdkX3mE3urTXTf8vbgFBJJMyb
 Vot7v4BcAQMEGh4L7cFtf6YqBt5lAkkO4J4F0/wXEaAT8zPYQ4BWKYGTF5MgOFa1JN+WaEB+IbZ
 an8Y05Ges0/i/WjZrZbJzTSJoBxJNKgs6qrYz9ApRTMOqECO/uc+cBxmtu7+FHaMth96rxHkO0l
 Wpwj6SojtwU65jW8AAE7M9ewgFWz/qYRWnlqBucBSOBjjyWkgmfKqcMi/diEqXMgpkL1CbX/M4q
 8yhvM4WZ2Q2LExun0mNo9mfvjZEpGHhdOxidSeUjnMN36pk1kQTPoU1b7k5rXfDC7YV/DaWNsrg
 yKfi6avnkd4L8O17/XXPUrOd7y512dNX1gVysJ4ikVA0kAWggNbOXEQg+kmEQA+hFJMJdRQmut4
 i9UZoNWf9k5WdpZrPLaPtVbFwOareMB9pziswFGzBQMmlkO+DfTH7hqBA6NTDsRlinGvidyfCWg
 OXcfABkjrU9BF9zWOucOsP22Q/hycPb/z3pXWxknuIvySYJc7ia4UpZtTOPG+BjW3iNC2u0U16n
 pJvHHCmVr319kx+m2XPlF+I6tN/TEeJPmb6aVp5WJUQ==
X-Received: by 2002:a05:690e:169d:b0:67e:ce4b:3385 with SMTP id
 956f58d0204a3-68064549e8emr2949817d50.47.1797258242065; 
 Mon, 14 Dec 2026 06:24:02 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68069545443sm3035656d50.3.2026.12.14.06.24.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:24:01 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 09:23:58 -0500
Subject: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3524; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tOXdGCU6pIALZgvu8WvArKoQX+l+p9O/mHwZpq6W1gE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf//5Krcypn3q9WIG+Tc7nGTMvlzKT3p/ODIiVNUgY
 7eOPE9Zx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzD8obhn82J6Xd2m+
 7Ru7bj4NFqpmPZE+YV3br5kHOHa3Pn/6jInmeMDJ/m7Gp9qaQ5y5ih7lO42dH/6YIuKxavTxS4Z
 DtXYInCEkYA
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

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly.

Fixes: f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 12 +++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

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
index 570f0f3a2ea5..09a0cd8f7254 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4661,7 +4661,17 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		/*
+		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
+		 * but this also runs after the reset, when MES is back up, and
+		 * the HQD belongs to the user queues.
+		 */
+		if (adev->enable_mes)
+			amdgpu_mes_unmap_legacy_queue(adev,
+						      &adev->gfx.gfx_ring[0],
+						      PREEMPT_QUEUES, 0, 0, 0);
+		else
+			amdgpu_gfx_disable_kgq(adev, 0);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];

-- 
2.56.1

