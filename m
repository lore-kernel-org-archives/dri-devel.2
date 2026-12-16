Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B282F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toxlg9J/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7375D112D5F;
	Thu, 17 Dec 2026 08:04:28 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F96810E3FD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:18:12 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce1ded16011so1167100a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797434292; x=1798039092; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
 b=toxlg9J/YrqQibH3VO9wlRHDF2LoO+y+fgOe+oz+aq7wT7CRSrg96KZFJrhmQZTDOJ
 f5h4Dq52bHYsyxe7IxDAUQ8XlB4WZRrnzqVCvkknVaqYhL5D+eiT8t0N51xBnohAfGP8
 2n/9241ZJiJtMHi4EzRwQxWu2aj5MUMu0J9rERoRULVYMZ5cOlstAGURiboy5E+Ssvkt
 p9fxfIiNS0fD3oAiF8sFGkpGDv5+rDW6zFl4gjpEfa9OzHWEBqQnTnlulkGl/BIsWA9H
 dHjPe4VotnZucVcd+u7OfPZhsbL500w3OiexYsnaXV27i1Mx73CxLr+ul8jOr+lxw2jU
 gbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434292; x=1798039092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
 b=qoFMVllNLgXSApZuMzAynq6ppaWCB7vgJB75O35GKF8gtd9xz9Xz4ZBNo8cPDiwn1k
 FQXKSQkm5TBhcjkvTIL0jwjnv/ate36UALL/stN/ie45G2DPgYa0G80h6G785MLBZoea
 rfMyIFJy0fn6/C+1jFElIntZ8AsqHg+DEZm+3pTos6WzkjvnuNsZRVkEvC0HK8F8yVr0
 2LnCd82M0n2J0J4KWiZQ06AwsOO2lA1f+k0Fk1hIXK9AUze82Sz3JppLvngIoJxakvP/
 JUWuD9hbTGTfQACARITLBh+I5ycy8Z4zT0dZV3AS0Bial5f+MU+94tzTMeD+wJsSzxZP
 X4rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErETaTEZTdjcR5Z9R5WLAyUD1xvO7wkG7paqaxfFTjc9edLjchZ/TM3f++JBXHEFk0e7qCUVY3u8eKU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGtHaFJcK/E1T0ovS6ZVYapPV8gI2zhvPm65JX4D6OLGmk9Dk8f
 Q1cX5NaEiGbxRlrmGtZjV1/PIzk0okTXQ/mcITwKZfEJsJCyxq2Lf46uHp5Ae/zR
X-Gm-Gg: AZFdTZcQFRI9LKfdZxA+JPl1yxBX2FTLPjxT5+tiXnxVpcHkaS10QAK5014e3np/toU
 S5ODXia9gO7X8hQVEYtKZ+IpPOMlLP6xTTY6jg8coXUNkAuSTud+QFA+OM/HNIlmiucS2h471m1
 9AlBJPzU1nkA9Jy9lpFe58+8Q0ZnGURTekI0aEeS0s6lJ/tP874cgOkXJmcbZtcGi+8zdoNvGnG
 ulmmmcX8Z1ZDMtt5WCnObJ75XuaxqgDAZVIpC0InganjDVy3EthUo/q6nd+hdFSthp0X6mGVPr4
 op6vwthKdncacuI+qF/v5bLMjZSfDjTxhox+9KkhMWGqmrFa74ldELsajBZ1EJ5R1iwrcVK6j/4
 qgSWKQ73EAzR2me15DwWfbXcU8er//PKA6NyGdMPx3JJmg00thWHDfjbNWaZu8TVCa6ESXwWkRW
 n8kDUej+FxTwYuYWlhc8H/4NtKc7hJE8RIxPvu8d2quyX8xD7kcDBWfuApTnXwJN/62J0Qi+lSu
 h0l4HxxnmVmIdi6IvsHMP+UhbSxepx35EtdCp1fQ532fndJ0o/vuL23n0ehm+UBWMGvVLt9jqkT
 TG998X7GK6oxOeqsqNkkoB4Xun5fsONfBzjRYNzC2hPnML+1ff/2As0HHv8zEVW9zsI+PPjeBLw
 IlWAEb9okKTDJ6BcjEHcriZwlCKIw1hseya0=
X-Received: by 2002:a05:6a20:a10c:b0:425:32e2:3572 with SMTP id
 adf61e73a8af0-4282fb04ac3mr3403969637.21.1797434291971; 
 Wed, 16 Dec 2026 07:18:11 -0800 (PST)
Received: from ubuntu ([110.9.142.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:18:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
Date: Thu, 17 Dec 2026 00:17:57 +0900
Message-ID: <20261216151801.418652-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151801.418652-1-ekffu200098@gmail.com>
References: <20261216151801.418652-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for kfd
process doorbells"), doorbell_ida and max_doorbell_slices in struct
amdgpu_mes and struct kfd_dev are unused.

So remove them.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 9ff3c1dd4842..f9379029d9a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 
 	adev->mes.adev = adev;
 
-	ida_init(&adev->mes.doorbell_ida);
 	spin_lock_init(&adev->mes.queue_id_lock);
 	mutex_init(&adev->mes.mutex_hidden);
 	mutex_init(&adev->mes.dbgext_lock);
@@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 				      &adev->mes.hung_queue_db_array_gpu_addr,
 				      &adev->mes.hung_queue_db_array_cpu_addr);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	return r;
 }
@@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
 	if (adev->mes.use_rs64mem)
 		amdgpu_mes_rs64mem_fini(&adev->mes);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	mutex_destroy(&adev->mes.dbgext_lock);
 	mutex_destroy(&adev->mes.dbgext_drain_lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index b29633ede051..d87315f6a153 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -79,8 +79,6 @@ struct amdgpu_mes {
 
 	struct mutex                    mutex_hidden;
 
-	struct ida                      doorbell_ida;
-
 	spinlock_t                      queue_id_lock;
 
 	uint32_t			sched_version;
@@ -89,7 +87,6 @@ struct amdgpu_mes {
 	bool                            enable_legacy_queue_map;
 
 	uint32_t                        total_max_queue;
-	uint32_t                        max_doorbell_slices;
 
 	/* GFX11 usermode queue oversubscription notify timer */
 	atomic_t                        userq_hw_queue_count;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..b418c2f3c65c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device *adev, bool vf)
 
 	mutex_init(&kfd->doorbell_mutex);
 
-	ida_init(&kfd->doorbell_ida);
 	atomic_set(&kfd->kfd_processes_count, 0);
 
 	return kfd;
@@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
 		kfd_cleanup_nodes(kfd, kfd->num_nodes);
 		/* Cleanup common/shared resources */
 		kfd_doorbell_fini(kfd);
-		ida_destroy(&kfd->doorbell_ida);
 		kfd_gtt_sa_fini(kfd);
 		amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
 		mutex_destroy(&kfd->profiler_lock);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..59a67a35870f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -371,9 +371,6 @@ struct kfd_dev {
 	/* Compute Profile ref. count */
 	atomic_t compute_profile;
 
-	struct ida doorbell_ida;
-	unsigned int max_doorbell_slices;
-
 	int noretry;
 
 	struct kfd_node *nodes[MAX_KFD_NODES];
-- 
2.53.0

