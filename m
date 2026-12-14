Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095C8606A339
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZifsPWfp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 552A710F84E;
	Mon, 14 Dec 2026 17:06:10 +0000 (UTC)
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com
 [209.85.128.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80BF710F84D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:57 +0000 (UTC)
Received: by mail-yw1-f175.google.com with SMTP id
 00721157ae682-8b5c0d8a835so30139107b3.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797267956; x=1797872756; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
 b=ZifsPWfprS5tiAQDq/x+RElnK1Afbi5M3pr4RRO1V2ctsVllQsL53vJ2eAxp81TvIN
 nhDUwKWo5zoFZ6Ca8jKrrEp53iQSb0dcB7hHeKEcef358g7Aj9jn4JrJCEMVhlZXkfah
 7DwIQJ3xrz774w9NbPin3FIRIVI6sxbDFgeTdoZdP7fqx3qzoKd6dQZzDDrKCtmcFr+N
 LmUWN9dC6yEo0IPZAd3bMzTRlC7Xq+4w1BLrUP1jBDZRpzi5v64koakuyvO19ZYN5AOE
 FmmLHMgvTbbYPvFvheO1dINf7OkGYgUDn4SWKV5rvlSDn2mXk8h1TOXpsUEbXzOrdSOK
 nO+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267956; x=1797872756;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
 b=wadX9zIwSc4ZX28ehlsLymtkB9/PJ/VCPXylIcDDLu3fUoKSlnFc7Oowe70lQfkqvC
 i2OD6VPOAWyvpiqmP6QScPfWvS/qKVMDhi3hwdSPOor4TgpSvElZta+vYBmcoVtouDfc
 8KXlnVDMXnPWNcFXQFmddbIyR2fO/xvOo3yeBLS2vUPpzp/eRSZa2AW4cwRvQ8ohR3fK
 bYoP0LAUhaGgJxoYpvvf6a7MB7axVQXgjhHLRba7L9/4trIpLiKcXutQwx/Of4SSqLAO
 35vfKVjM6pgDTu2KQiTjV3eUkmSyO1NHAwPy/rtSy5nzqYPJ1aLBTT/MUDf1BncHqVb+
 mtGA==
X-Forwarded-Encrypted: i=1;
 AL+hErGIPMjbAlZk4zTDLjYAAhGIZhavRuS+kuKIgrOjw7jIZMt6Cwb0B/OVOQ+1gR+RL0O9El09eLPyPOw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFiQFa/+Mkr3QODPPAumq8BKaC+zObecpZ6w7zAqhTZ6tZUQ1zL
 cjHsHK1SUuGyoBnJmxk5vPphkw1roZIEFPkzNtH9TKU9nQ1sNYx4YJCUYrD7BLKRRIo=
X-Gm-Gg: AZFdTZfYR17jlBzpRbweNaG57qxCkZKD3eGaPn0ix6gBTPU6vPCVcZwsiV5C5XphRTI
 uhYJRK+6FA0IPNcC6IaJLdEHaLXCgCpJNzk4Y7tE9AJwEhVRs+/oEKUFJcp9aKJkdkLPaF0FBB8
 yN/uaSJY/3nB7609UfXKy3dIf49OewTw+JQckf1SiYFyfWlxCobbb6jk3D0eFi+ChnQ7e5ZSg4D
 PLxAyIgoUZA+F8GxJQtF7plpZ5aCyoqLdso1yubnKYtGaPMIi+nmT0VW1jhjX6MCDr2PYu+EYxI
 +biJu/UtrK9dfScE+MwnbVI+u7EWyM6YcyzErh+cCDsMG24MJzDwHavyiQ6jnxercp8Ws1apOXx
 eGfPPy4qBbPx+nIe+ylWmJ/KtDcqeziFHTVPIZaVkftgjm8Nya4VUIBROdetdUXUwPfVdmFZMCB
 iZRM7s9d24qYWsWQRTRqE8SyV5AfbCMjyGX3hdxv1u+EP9abfeCKONP7oxeZf/3Us34tpzc2fA4
 Nrq+XqCsD11hNK4n5WfwvijL2sVdIYNC2mFdJCzKn9jJNDG/qG1UbA+KIZKRoqIfN8gb9a7lZWi
 sraA8MgS/TcvMU7pr1Mbznkwq1tZjwlPl2Y4C/t91ukxckwmdDCARXJY81I3EYg/HAcoaoWY1gn
 jeP29qBHvU8kK7xbqvAEtskajkz8Qg31x76ZL4toZ2Q==
X-Received: by 2002:a05:690c:9990:b0:8b4:c1ef:79a3 with SMTP id
 00721157ae682-8b7727e34b8mr40545677b3.54.1797267956218; 
 Mon, 14 Dec 2026 09:05:56 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b81a3b3sm27846707b3.20.2026.12.14.09.05.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:05:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:46 -0500
Subject: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4219; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=d4aKSA6+NXdM1UuPBZomlBBy6pBVvTPJHVE4EN1dcYc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF/MKg59Ihm9v8Tk0bVV26Z5B7fbLfr76pWQdgNvU
 PDJmUwfOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaADOG/3V+t2yP/2
 y/Jp6pcezV6Z5og8fTj74W/RzoktVbZvf99QeGv9L/Ks4pWDe2uCZVLVxf96rC9uTB35JSrS8q1
 /DdaXg+mRcA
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_coredump() queues the coredump worker right before
amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
reads the IBs from VRAM while the GPU is being reset. Through the CPU
visible aperture that reads the BAR, and writes the HDP invalidate
register, in the middle of the reset, and through MM_INDEX/MM_DATA it
programs registers of a GPU that is being reset. Both trip the lockdep
assertion in amdgpu_device_skip_hw_access(), and a reset that loses
VRAM leaves nothing worth dumping anyway.

Wait for the reset to finish before reading. This has to happen before
the reservations of the VM and the IB BOs are taken, since the reset
can need those, so take and drop the reset domain lock first, and then
only trylock it around the VRAM read, skipping the read if another
reset has started since. Skip it as well if a reset lost VRAM since the
hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 35 ++++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index ae8cc076b635..02e1b6e2ea6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -254,6 +254,15 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		return;
 	}
 
+	/*
+	 * amdgpu_coredump() queues this worker right before the recovery from
+	 * the hang starts, so wait for the reset to finish before reading the
+	 * GPU. Do it before locking anything, since the reset can need the
+	 * reservation locks taken below.
+	 */
+	down_read(&adev->reset_domain->sem);
+	up_read(&adev->reset_domain->sem);
+
 	/*
 	 * Lock the VM root PD and every IB BO together in a single drm_exec
 	 * ticket. Reserving the IB BOs one by one while the root PD is held
@@ -323,10 +332,30 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_res_cursor cursor;
 			int idx;
 
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			/*
+			 * Don't wait for a reset that started since, as it can
+			 * need the reservations held here.
+			 */
+			if (!down_read_trylock(&bo_adev->reset_domain->sem))
 				break;
 
+			/*
+			 * The IB is gone if a reset lost VRAM since the hang.
+			 * The devices of an XGMI hive are reset together, so
+			 * this covers the VRAM of a peer as well.
+			 */
+			if (atomic_read(&adev->vram_lost_counter) !=
+			    coredump->vram_lost_counter) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx)) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
@@ -346,6 +375,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				cond_resched();
 			}
 			drm_dev_exit(idx);
+			up_read(&bo_adev->reset_domain->sem);
 			emit_content = true;
 			break;
 		}
@@ -632,6 +662,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..93271434d301 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -50,6 +50,7 @@ struct amdgpu_coredump_info {
 
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
+	int				vram_lost_counter;
 	struct amdgpu_ring              *ring;
 
 	struct amdgpu_coredump_ring	*rings;

-- 
2.56.1

