Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9179606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTrNuO/H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 398AA112524;
	Wed, 16 Dec 2026 08:21:13 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47FAC112524
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:21:06 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso1161562b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797409266; x=1798014066; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IO4/VVN2Y5ie/ly/hrUbl6NSOTGOZ3NSF7eI72lHL6s=;
 b=lTrNuO/Hd7NG38At2UPpyj3tDjPSHhVqdJzHSqbbW1Al02aos0k4K3/q5VphE834cN
 rSieQcHZsZnnvOm46f+60EZLbRI1uxgz/I3X4v0jkd1zzb9i6ZnoJU0UPUHNB5fPaJf+
 RrHD+MBcpKdTc0nRkbe3uChAereD+NvjdPviXXCkMb+kJqBxJ+EvihSydJ58OIqBLLBu
 A0HrCzkg+TaIZneiZwDQ+3aa9jyZKJx054Z4Y1uPbmFomWj7tMsFcH71+aHiSW5qC519
 yLSTGlo/Y9b2w1T4BQxV9IkzI7c1/hIKOH9h2U+CcvqoKTNqJ7tRlyENr982T/J5t60D
 QN9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409266; x=1798014066;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IO4/VVN2Y5ie/ly/hrUbl6NSOTGOZ3NSF7eI72lHL6s=;
 b=nl9AjyklYvrOPpTizTv1H3fovy9U/dXYwSRrFyk+jxl2YqjoQhXGp79uSbwKxPdbjM
 Jq2R5FRJ6bc+py3LR/Se/yYpkLsrVz9Cqbjbocc8PrOdS1NsZ8na6KDKlWeB77lec3hs
 kE8qtyAxATNNtboQjohd+bpdObGNlgqY6OWkcnidx9c4apTFhs+YOQtnYYiore5xbkSZ
 4oDAuSA2+k+4alhSNLJQzejNemAVqDW8ZveFNQTaY3fUzZlJjvBjT0loqaT8yAJDqk+p
 x3Pbyn6QZ1ieAxcpGsz3hfIHevb9JvBR1lh0B8TnuFOsq10H7O5ElJroSGQp2SzwG4eP
 1eHA==
X-Gm-Message-State: AB4q+uGwQr71b6+FQrTsLYw3/kTunprJY0foKBy5gcxdyNJr+LvvTz0E
 ABpdmiWg9v9EXKvyJt8BJeuUyDq6CSGA7W2uz5QQM7s/R5AQ4PlUIqTsnpKr5WBkuYI7ig==
X-Gm-Gg: AZFdTZfXNBLB9otmRINSip8WxrMGlog/dDMO3dPZZy+y2dHwFLAiIdV9F3m0NmWXyu/
 nIf/9kQcBdtumkqhNQ/TJXHtQEkN7b3V43QtLOinyFEGaxQ/+utHkuS6fTAB6RlvVyrN6U2Evew
 yCy4iFa2viGH703cnbPAAYeNazDs5M1fGXhtdLYY/MksnzBB/7RlZoKg9we0N0p6RmnCuMGy7WH
 fI4qcHMffSd0CuFXfUSij3YJrlkxFyxpV92hwMe/neqN1HARg3TuGKIitLW4hjhOM7eVL316EnF
 2MgThIHNE0CGLETSQrJejkWaaBJlr9fZdog7CJw/oFEqsM+lL9XuovwzCcEf9zF5z/ks1opvodt
 OMPp28W4oycfxmH+NlsJutDupFZOZE1+xvMU4ZAPm7tA2mq5NyUQ4g+IGiSlVr+wj46ApKVivgd
 1hzs8ejKKLQdaAx4RfFPj2sA+8QXZZyhlhI73lfQlbq/gmkNToUMNYSfLnPSzR0M9ZPE0YWLRzG
 9ONn4BT64Nspd03CzcyLzoRkb4MCoaxZnCbSKAats9ua4XrNiUoZvicbJmqV1z8a14q03JbbyZj
 /bxZARkxF0ZWgyrmYli0ilPAz/mSqh6GDPr1nW6P9p8pCqTjskn4kJ++L1pzD3iMYeZR+0shPO8
 CEwU=
X-Received: by 2002:a05:6a00:4396:b0:8e1:db8a:55d7 with SMTP id
 d2e1a72fcca58-8f08a432d59mr1508591b3a.8.1797409265634; 
 Wed, 16 Dec 2026 00:21:05 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608c0b2sm4213271b3a.4.2026.12.16.00.21.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:21:05 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] accel/ivpu: Drop redundant XArray lookup in ivpu_job_signal()
Date: Wed, 16 Dec 2026 16:20:47 +0800
Message-ID: <20261216082047.55680-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ivpu_job_signal() looks up the completed job with xa_load() and then
calls ivpu_job_remove_from_submitted_jobs(), which erases the same
entry with xa_erase(). This walks the XArray twice, and since both
steps run under submitted_jobs_lock, the first lookup adds neither
synchronization nor validation.

xa_erase() returns the entry it removed, or NULL if the index was
not present, so use the job returned by the helper for the NULL check
and drop the xa_load(). The helper now also runs for a missing job,
where the non-NULL check on the returned job keeps the busy_time
accounting unchanged.

Compile-tested: gcc 14.2.0 (Ubuntu 25.04), x86_64 defconfig with
                CONFIG_DRM_ACCEL_IVPU=m.
No Intel NPU hardware was available for runtime testing.

Reviewed-by: Karol Wachowski <karol.wachowski@linux.intel.com>
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 drivers/accel/ivpu/ivpu_job.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

The original submission did not reach the list archive because I was
not subscribed to dri-devel at the time. It was reviewed in this
thread:
https://lore.kernel.org/f717a793-3f63-498a-915b-33e5c0ad9619@linux.intel.com
Resending now that I am subscribed; the only change is the Reviewed-by
tag.

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eea..39df521dcfac 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -641,12 +641,10 @@ static struct ivpu_job *ivpu_job_signal(struct ivpu_device *vdev, u32 job_id, u3
 
 	lockdep_assert_held(&vdev->submitted_jobs_lock);
 
-	job = xa_load(&vdev->submitted_jobs_xa, job_id);
+	job = ivpu_job_remove_from_submitted_jobs(vdev, job_id);
 	if (!job)
 		return NULL;
 
-	ivpu_job_remove_from_submitted_jobs(vdev, job_id);
-
 	if (job->job_status == VPU_JSM_STATUS_SUCCESS) {
 		if (job->file_priv->has_mmu_faults)
 			job->job_status = DRM_IVPU_JOB_STATUS_ABORTED;
-- 
2.55.0

