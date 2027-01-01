Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911DC606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oa+vOWT3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F06510E543;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21B6E10E943
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:02 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso64296245e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762740; x=1799367540; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ft1aT41OQVMgG37Q0ddd/nr0wUtwUMSD4yHNev/WTw4=;
 b=oa+vOWT3xwAtn82FXpRnxUNB16/p3zDNcUKsQKO4Nw2GONHx17x7X58+Sy+oUlBdJh
 qnGEPqP4Idn5lK9SQHjM8pffFfZrrK3fE4bLyjJQIw2KUzxPGGAK/GLOYWvkyCxhJ/J9
 jdcoG4zJ7dvu2Iy1JWyZaH2+SoaWul3pliETFrk8aaNe5mFZiSTTNujdrRHxeq5KS3kU
 Jg5LEV8tkSkKT0QGlCt5u0Gro7+7hN1PtT+VUZHftJm/mfDSnrlPPa60+9PotudDEynw
 hawrjo1HicGICR20ONDqBjso4YyQBF9pqrBT5dpcxGLWUQJYADrdUYPleJd1SNKxY+kV
 H7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762740; x=1799367540;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ft1aT41OQVMgG37Q0ddd/nr0wUtwUMSD4yHNev/WTw4=;
 b=VJ1cwEwFc2SXF9/1r8C9M5TyCYwbPJdFmgySWunHsGgU88T1kFYUs0uTN5DilY5Cbz
 Ph6yJZyDFUTfEhyFpOecGrEKOWIONR3SYuu8oQhaG1Cw74VZ5pfOM73tCEXXGNwqvBCi
 jif10VcqlSVeWxzmtIFP7uQulStjm95+OV+61ySkX3tRDJK4PdVdh0JlW27NHByZE2JN
 gCrD7bPZtyqu6fbQa/e9YvUBFdDEMVSeCuGWk+Zft+3WD1l5+5Wb6dm2QffhIfGjVXRr
 1tEHftuWT4qKVnqeyTe42A0/+CWc7uNiJWFQVFfYh93xjK88oWpigN5huZGDpZRMx6PI
 L3dw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKZy139j9IYIrp4qdPvQTwaaOnrYPMXEQ1jt7kNtpSBVUG3BTLrqg2AzWBGpllJe8Q7OOkcBWX/tE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHncZvPSe7UL4ojaQxaaK3yxSXkp71F5e++tniQIQpLhSeJJCaZ
 uI0oP+i0IKvfjVauuKHig5cxM6dbHELc0IFX6RuSwNxFrI4lhGcPXeWY
X-Gm-Gg: AZFdTZcP3F8aM8uqNQQzkpMKI/ZzLNo4N3DPxShef8XF6fqBwic1s+RebL2Sjt9MP4U
 k1Vp23YrP58EDFLR4k+K4ZWhCFrqYurmCr+bJYH9I1WiWzwrxxFhRDpa4XHEsp1Y5DG6Ox/w3w2
 mK/TceUdlhrZD1GUIR8Up19X21/BYdA+5c/F+eWNKbUWT3yGnavEt21hTV142+72YAz6t+L02lO
 iwwz1UnP9UO3Zmv30QYl+khlIzFV1Wfru7BUXoTPu9OWnD41pTu+2O0OaNakG/HBx4PvnKDA444
 PbxbKmkJDGDJcYgHBNOREKVyAaHJsn/gVGqBYuiMTehJY88AJbfDiqJ8NWYLW9QC7ZakBOX2b/1
 ym4v/hSaXhtgSUPS2pT0ClPBpOzXPCJ11azxhyxo/J4fAXWhOgLuQD3R8unfHD0jh+6lpM8W/wD
 +NkLq4yagTwreSFqNpK2oHE4O8fD2OojRMqzrTFJ7vP9GNFlZlAw2pzfMNuOGnvZj2O9QBDfxYJ
 hKlrYJS5NdIKOfw/N4Pjk3FYf+ef63JdZCWjqeObwslb/wJ2OiRKmu2pcr35AN9cCmYBKQHUF/F
 th2vAFiJWidgGN2OePfm6jpsrdn+uolXXcFX8onZFpxzATXhQgbw97eYSlzRBbuBGfh+Tm1HR0d
 0Iiw=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id
 5b1f17b1804b1-4bdd53ca3b2mr386017285e9.27.1798762740494; 
 Thu, 31 Dec 2026 16:19:00 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:00 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:52 +0300
Subject: [PATCH 2/2] drm/v3d: Don't map a BO twice in two-BO CPU jobs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-v3d-cpu-job-vmap-v1-2-e7332258d572@gmail.com>
References: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
In-Reply-To: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=2525;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=kxbW8yFQg3Dwj25Mb75qXp6rvLkgBmsy5MCen8LYnUM=;
 b=kNa+3yTrj1tK01ybJ6TYDOS4fsqI5PRx5bww1Ow/F2/HNk3cIbyVJ4KQ2TUi1375L7RGd1tGH
 JW/E0M8dZaSBrk4PslxG+7faTMbs7KYhCzlIB1qllwocsY2PnoqpeZN
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3d_rewrite_csd_job_wg_counts_from_indirect() maps job->base.bo[0] and
the indirect CSD BO, and v3d_copy_query_results() maps bo[0] and bo[1].
Nothing stops userspace from passing the same GEM handle for both.

In that case both v3d_get_bo_vaddr() calls store into the same
bo->vaddr. The second vmap() overwrites the first address, and the
first mapping is never unmapped. The first v3d_put_bo_vaddr() then
unmaps the second mapping and clears bo->vaddr, so the second put is a
vunmap(NULL) no-op.

Each such job leaks a vmalloc area and its vm_struct. A render node
client can repeat the submission and use up the vmalloc space, which is
small on 32-bit Raspberry Pi kernels.

Map and unmap the second BO only when it differs from the first one.

Fixes: 18b8413b25b7 ("drm/v3d: Create a CPU job extension for a indirect CSD job")
Fixes: 6745f3e44a20 ("drm/v3d: Create a CPU job extension to copy timestamp query to a buffer")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/v3d/v3d_sched.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index ced02a7401..fcdde4501e 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -424,7 +424,9 @@ v3d_rewrite_csd_job_wg_counts_from_indirect(struct v3d_cpu_job *job)
 	u32 num_batches, *wg_counts;
 
 	v3d_get_bo_vaddr(bo);
-	v3d_get_bo_vaddr(indirect);
+	/* Userspace may pass the same BO twice. Map it only once. */
+	if (indirect != bo)
+		v3d_get_bo_vaddr(indirect);
 
 	wg_counts = (uint32_t *)(bo->vaddr + indirect_csd->offset);
 
@@ -455,7 +457,8 @@ v3d_rewrite_csd_job_wg_counts_from_indirect(struct v3d_cpu_job *job)
 	}
 
 unmap_bo:
-	v3d_put_bo_vaddr(indirect);
+	if (indirect != bo)
+		v3d_put_bo_vaddr(indirect);
 	v3d_put_bo_vaddr(bo);
 }
 
@@ -533,7 +536,9 @@ v3d_copy_query_results(struct v3d_cpu_job *job)
 	int i;
 
 	v3d_get_bo_vaddr(bo);
-	v3d_get_bo_vaddr(timestamp);
+	/* Userspace may pass the same BO twice. Map it only once. */
+	if (timestamp != bo)
+		v3d_get_bo_vaddr(timestamp);
 
 	data = ((u8 *)bo->vaddr) + copy->offset;
 
@@ -555,7 +560,8 @@ v3d_copy_query_results(struct v3d_cpu_job *job)
 		dma_fence_put(fence);
 	}
 
-	v3d_put_bo_vaddr(timestamp);
+	if (timestamp != bo)
+		v3d_put_bo_vaddr(timestamp);
 	v3d_put_bo_vaddr(bo);
 }
 

-- 
2.98.0

