Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434DA606A33B
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/qPcih6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34EAD112C2C;
	Thu, 10 Dec 2026 16:13:51 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76BA1112C40
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:13:45 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4d86f5328so21055757b3.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796919224; x=1797524024; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dr6KdgaQLgR4Taxwu547MMel0CPng9hdEG0//CRBQDU=;
 b=w/qPcih62MyL0xTuKBipq/sDF4J/yOTqSYkpZi0ad7J+mB1g9QgxlXjICgO1wacvAm
 nUuYBk3XkLT/onZt0HUtVnLzIMaypnBwWkhEfvSrHHwZSySyMBIaIqYp3W3hCQIe7B4q
 +hLBbgvzFt5GPV0e1eT8YkVXgCWarnpI0THjtccF6b47eYQZVvCahtHd5CMBFPISV1hz
 jyWUqWHmxqcJA2YSi0wr8hoGBKFI9+FB3gsaBJctdKeKshxpEr9m7306V5kXpO/MCg4X
 WKIOSgU6jqP5Q0exxrBeMrtGrR+ZtlGkc3CR3nu4FN4x6MyzFnMJ+jeyANIrM8E8j7H+
 ks1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919224; x=1797524024;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dr6KdgaQLgR4Taxwu547MMel0CPng9hdEG0//CRBQDU=;
 b=dd8nuYttUHLOiJ7v4jQfYPFBq8P5Hbt21x1SOuXJhbirtYluoV5qUmW/zRY+zKDQ3M
 QpNaELRfHIwyELSBRXB3AxMFmGv/6ZwGWoCPXiLESlIkhQKho8kjcbL6q2W0wOCwh2v0
 vu0b8V9FItyGPa99TowcQap3g+N9QwFOvBSJYJxMy2WJ+Yr78fi++8qFUNHFtSwdFA+R
 +xHcjYOXxo+WgxQ3GAYyA5N9xizLK9SpQKR34GiVEV3fPqMHOK2u/8DyPylWmoEwoTjv
 Z++OqAHLTy9iofaq/f52RxTadwiJLnFZTOrEYh4eZNcFItrX4XnrHdkAhivogf8QVGgA
 N9Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErEcDvXbFgQyV+BAhVcx/zkjtaDLNjxqiQ4YzwviBkYvptPg+6RyE+wYuvGtG5No6WG8N2kDsB1vttQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9JZQzbFWbdtJh06SQ5vaE5lHGfS3j+TG1fKZdCMxgxYQutq5Qy
 TiXzPsDZ3QZPVt2fyaXMex9uiHGVnHuLblB7Tt7aRtUe68CS6ykMWxku
X-Gm-Gg: AZFdTZeYEj+XM2HlOlwEhYGTFqr+R6rj5St2UBXDBsQTX/mWQ5aM6QtncAABrLjs6oV
 GMG3fGiB9bDXE2YyHi9szsdkD1uX4cuqCdFJKZiy6ulRLIcc22ruwWGlB9y+cxmN7XrGLt3pgdL
 xOcJR1SIIdFFMUO+W0af3WZNRLX5zD7mvARQ/mqhP8R0YIIU0ZyymIaJ0hLQNswdc+F90U9/6rb
 lYH8ZfJfXamKafeEp0A3HB+jv6r5RViSDUuU0dFZlo+trh4jezLS1LcKwaxKeJ6wcug+p/wcqDe
 T8A+b7roJlsi4BeWqXSA9yDd8joBks55FMlwtIWM2L6djYSr8L3TW3qDloowskJ82eHWZ1/6Zhc
 LhzZ4+eVBYwjNDUPDPhmT4w9GkBy24GDREmWPORXUNL5D0QQJJWkD75tMSyroWMXyDO75FXaZSo
 zFkVUulj8DVHcHL6dpb3iyBdlCxJyMAJpGSU44gm3w1LSy4yiMePsRWH3fPBxpF2faVQH78vTsk
 M3Vu0mp55Ijl1IVKOkP/WYQIUUnNqk6u+a97aBYkY0ioH7+SrQe8klOLhrx16uu2ZOAI03fQONS
 2Hjmzc9pz+G+gKIKAKuQBFG2zRGI6dwqcYTA9GrOlKJZipQkFBNEMNr0TQ+ly2dM6pPs62HLYMs
 lNAYNsNEA9HoxBXoectZj9qeuys9spNm4M03UIEeicA==
X-Received: by 2002:a05:690c:686:b0:8ae:a9c6:2740 with SMTP id
 00721157ae682-8b735b8d55bmr29679857b3.48.1796919224285; 
 Thu, 10 Dec 2026 08:13:44 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7367010fcsm25925957b3.40.2026.12.10.08.13.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:13:43 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Thu, 10 Dec 2026 11:13:40 -0500
Subject: [PATCH v2 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-2-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3276; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=E/iSnMUG/G1vffu5FSGE2rk7tIQC5rQf1llqfJyT7d8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm+uv84bc3CNnGXzleKHOx1CD7/POpnZM7XtRsjmd
 VeyFXyZOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYarSCGf/ZcPruY9z
 x8pRu0S3cuR/iTdVsXH96qNLU8rsjplVT60XuMDHPDHLoYW35b/m3uk8i4xz7nUATPxJSZzHpH9
 PcVqzD5MgEA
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

Commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
made amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() skip the
KIQ unmap once a reset is in progress, since the reset tears down and
rebuilds the queues anyway. It did not cover the MES branch that
commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") had added
to the same functions earlier.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

With amdgpu_user_queue=2, gfx_v11_0_cp_resume() maps a gfx ring for a
moment to set up the clear state, then unmaps it again so that its HQD
is free for user queues. That runs after a reset too, when MES is back
up, and has to happen then as well, so do it through MES directly.

Fixes: 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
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

