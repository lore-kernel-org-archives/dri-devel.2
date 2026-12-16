Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2A6606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JujySU/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D25B5112563;
	Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6609410E130
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:28:35 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so752591a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797391715; x=1797996515; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aJ+D3x5cP3mSGfQ6bhUAthw5IM0QSKEGmuIyHKC30sE=;
 b=JujySU/lUuNTVGzJ3gOpxnalKugXGQu7gFvqkhi9T+fQdQ+zS12pW6wDPou6X/Bi+H
 PKDh5DSnwovfOrb8zJuf4Tx5VwhJvdK3TQ7HvJdHjuQUMUr9iu7L4Ox0cyjWC8ZtQOkR
 G4lLskhqyExcZfff360DPRzusEkwjkqQCJy5vXINtYOj7o/luJbbDZv70LyVf5phwlVa
 T5xZXL1mUU0zMUjKpooSiriAtlGnna1J1JakFFkG0LB55E2ssEu34Orl4kBSXUWJhmeJ
 IFK4rxp3r/PNXM+9eOIW6htuOJBuKiwQVDpF26JB4H6qGXro70A3eiokrb/VvS33ILKO
 TGfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797391715; x=1797996515;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aJ+D3x5cP3mSGfQ6bhUAthw5IM0QSKEGmuIyHKC30sE=;
 b=H5/R2jWQOfNiIa4QVKwR0NI4KYTY/ami8CtCIPdeJYoaDaAI3y/O9OcNKq+8dOvU0+
 gh7BjAO/mjtroOKx3rFhE9AnDoa5A0QmHdw6KUMvAtlxMAoEnUwTz+cwHtZ71t6Su0+k
 ENe4TCnqj1JjBGKeIB9V8zWs/T86hNK/74msGhHGhyzSgEHKfjcyVtvojRWty5lKwp/f
 S7a+x+6BbogjwnxNnZ0AEwyJj3Lnk6uskEyDv91G0CyFIUvnsxAovoSF/sgNuVh+UhTh
 BnFKnCaDPLgSIYQoB3fPJzHb4y1W9ippdhmX57t13YfElDnCxSq5Kk+bJQItOJcWGtIZ
 wW0Q==
X-Gm-Message-State: AB4q+uHmCppxAoxXkml2pO2N2GfUklyHfhcRCdcspjQ3sNTIXtlytQ6K
 ueBdeNIQgaaa5wEnaLlyW7085Bkvn82eJjsQAdAYaXtZ7VAnSc5gD8Zz7OiLnhUa9XuBYg==
X-Gm-Gg: AZFdTZcUVBGQJPSFac42t/3ErUXGIF0nhaYMpp2QLywTGPrPeSBZttUZVRe+P4GzoSm
 DsoShFSYWTvSkhJXwRDxHP7Qcon7689f9lzenRo3B3nFj0wkbXlnWXevaM2R0IBbNYrW31YRCQN
 ssOu5Xw8JUeu/H2B1g/rJKno6heq+SHx+DeeJockwb4cUoeSg9e1yXwyDlKs53TXPMFyBUzdF1b
 6AX6Pr38fRiylrY0MYpZF33bH/QPKgx3K8+qrlGzLDGkPxIvk4Av3LJJvoIPUegUpzR0sUB0357
 LwAFKNODQZPRZtylO4Z1svW1TZEPOXrl9upQGjGNzUwfKffo1i4HdxrPzrYqX0cmhCJ20Sir6zz
 smzr9cY/WMUZzeR3KIkvqka38gEtHWRbl1c0zGKoIvkpE0aHvaZQ8eExn+1c5ms7PdTSUPZppHC
 BPO9rfL+jBaW3cWye+tdHEA2SQ2I9BPJ2AD6bWTf5iZaivt0ryPCHcfZytv8aBI9lqdPz0A6G6h
 BRM/RSrq5J/A4aAeMUS6lMdnaLyFCl7NM3BEGvvaUqGvR3jj7Nvh48Yg/8rDtWxRVwog0KSpfw+
 Dm5cuBWcWPwljlNnIXHB0XisfjCVjGh5RfEkH4WUHdtDuTZalk5epmUVNEZcrzS5O5adUS0FCOP
 xH/8=
X-Received: by 2002:a17:90b:3888:b0:3b8:9cbd:355c with SMTP id
 98e67ed59e1d1-3b94c9a5716mr703221a91.52.1797391714652; 
 Tue, 15 Dec 2026 19:28:34 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd6csm7074947a91.10.2026.12.15.19.28.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 19:28:34 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Karol Wachowski <karol.wachowski@linux.intel.com>,
 Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] accel/ivpu: Drop redundant XArray lookup in ivpu_job_signal()
Date: Wed, 16 Dec 2026 11:28:01 +0800
Message-ID: <20261216032801.42188-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 drivers/accel/ivpu/ivpu_job.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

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

