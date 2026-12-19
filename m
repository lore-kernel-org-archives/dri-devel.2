Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89740606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cETqvs4X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E24C710E772;
	Sat, 19 Dec 2026 18:31:43 +0000 (UTC)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 162BD10E772
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:31:37 +0000 (UTC)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce41378f809so1053983a12.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797705096; x=1798309896; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D+rnkU1+t5PGaDhrYCBNdJAcYHIe1z/xPaAzYbwKUb4=;
 b=cETqvs4XxKI4Oz8tIiGL3J3NzYZo07nBIkxJspypvLg5JQspJR2LmDG2KmsAHoCAfc
 DYciA9C5sAH6lKWb2RKu1etsr6F1rkQoUm/BuO35tsaBm99MlqsW63QLBN4V8l3GCymi
 qvrIYeHyoIfwgMj8+zq3TCdpQ8Ic3gmItEiE0FLvi+nMXohKJ4biKXU8dmZjduv5iJoe
 kYobm5HHYIgzQOUzablJxuyWXm8WTp30Cy9DGp6s3STY567kd4SvaiCo5UJuCiSdP4Bm
 kmwy6kF49F3ALTBLv2KDvAYf3I0/PuJVXigSZ0BZnr2p/yDHbp9YzbpLPF0KrBp315vJ
 rWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705096; x=1798309896;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+rnkU1+t5PGaDhrYCBNdJAcYHIe1z/xPaAzYbwKUb4=;
 b=WXJe/uD5i/5cPkhGxTdQq4UZqMQVtFGuRXEmQHKGNxBvaaiOoqm6EKxwgW++4lbihs
 SDW6OeOr6Vdk1AnjO4D3iqQZVIvvF+AiyiYJ8djWUxopcDO8LqsAjCNL6TYizWIY3w8W
 lhBhvMNn+HqO2H7BxZISxkW4eg22G6uRoDxA9QuNBuROXUMJRnoUQG3yuEkFDz+tHpTC
 mRl6DGjQusF3jzJ/1OoDmT1NwUsagaDh/bG+vDWDn5lI5UO5UIIRjGQkkWMbbkXCxd4H
 4JXMPAqBfIFNAachG3bJNCa4cHNgkw5i+Nm9lNbhDnzAa+3VvkqfL+tNHM5ebfs5H3xO
 KskA==
X-Forwarded-Encrypted: i=1;
 AL+hErEc6Eee/GU6ojRa/NISURJM+j5gLgSARnB95Ow2WfueSgOTwOrVX0nkBxT7RZjQ9uMG6u9dJxKZekk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE58ow8KfVV2Tcb5TvLi+qR21r7KwY1hld1l8RF2eLPdl/En+Dk
 7CNhnqmAlbKXwgdysMy9LA88p6td+SGvJ+gLnK18aaGa7Vbll/b59+Ml
X-Gm-Gg: AZFdTZdBbd8PQiCubk0gpADGuS2ue+ALeGtYhyBRWxahn0EujiAOX0VFsUyASP7oUWd
 rSgRFTwewAYYVYXrbIjAKdwa5zcj2L05XNhe9eue9L9vrJmhc/J0mgvKgXinpvZ52Kl06qPW739
 tT3+/u+Y/8d4S91QHJHW/OrVaAEI/CGi3CZrq+KGL4BQyR5ocZqNJT7jODBj2pbpSqhYQP6Vwb+
 pknEobhCic8k1o+Wml740T0WUfD3CemoeYKIQ6UsoASuxFj3m5RCim4w6AYs7TK0gSBBfoSySwz
 vNsA+0QR2hUbdxhcd7dBQ9oethpihy8kEb5k2nkLNT9NOtfsR5+rPIPqq4DTdnQoQwIkv1aao+j
 Vjmlljo00aRZkjO05jsQ0NcWOVrpL8RSGr9P91gkXP9olMU/VtD5EkkIRI+H/csnrlGLCvypbT5
 Xi+3i64GYXqY/EWDMdbr20HwjcsQkMuil1d3N8bG/nohex5bW1SpL3pZpa8VghCXpWbSodB+UN7
 MgU0uslyC+/RhDfHvCr/dT4ep/Z3sN4CUKBzjmOOukTZSfF6yyWIHOMzbC70qti+vxGEACrzOSP
 eSJWTm0+DUhdMpNh0P00OoHuKKZTWLEu1nhXl+GPknfsg8SlA1NXNAsAmc29elGLN1JU+4ViiA=
 =
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9162:948e with SMTP id
 98e67ed59e1d1-3b9b3af31b7mr2082115a91.27.1797705096483; 
 Sat, 19 Dec 2026 10:31:36 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net
 ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:31:36 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: lizhi.hou@amd.com, dri-devel@lists.freedesktop.org,
 linux-api@vger.kernel.org, Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 0/3] accel/ivpu: Fix mmap of userptr and non-mappable BOs
Date: Sun, 20 Dec 2026 00:00:12 +0530
Message-ID: <20261219183015.155097-1-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes a WARN that any user with access to the device can
trigger: userptr BOs are imported without obj->dma_buf, and mmap at
the offset DRM_IOCTL_IVPU_BO_INFO reports for them ends up in
dma_buf_mmap(NULL, ...). It is tagged for stable.

Patch 2 restores the documented DRM_IVPU_BO_MAPPABLE semantics, lost
with the switch to the GEM shmem helpers in v6.8: BOs created without
the flag can be mmapped again and BO_INFO never reports mmap_offset 0.
The user-managed preemption buffer check relies on the flag. This is
not a privilege boundary issue: the preemption buffer is mapped
read-write in the submitter's own NPU context, so the submitter's jobs
can write to it with VPU_CMD_MEMORY_FILL or VPU_CMD_COPY anyway.

Patch 3 rejects imported BOs, which include userptr BOs, as preemption
buffers, since they stay CPU accessible regardless of BO flags.

Tested on a Meteor Lake NPU (8086:7d1d, firmware vpu_37xx_v1.bin
20261028) with the series applied to the v7.0 driver:
- Before: mmap of a userptr BO hits the WARN above. After: BO_INFO
  reports mmap_offset 0 for it, and mmap at the offset it occupies
  fails with -EINVAL without a WARN.
- Before: a BO created without DRM_IVPU_BO_MAPPABLE gets a non-zero
  mmap_offset and can be mmapped and written. After: BO_INFO reports
  mmap_offset 0, and mmap at the offset the BO would have had fails
  with -EINVAL. BOs created with the flag still map.
- Patch 3 is not runtime tested.

Changes in v2:
- New patch 1 for the userptr mmap WARN.
- Split the rest into patches 2 and 3 with separate Fixes tags. The
  mmap regression comes from commit 8d88e4cdce4f ("accel/ivpu: Use GEM
  shmem helper for all buffers"), not from the preemption buffer
  commit.
- Report mmap_offset 0 from BO_INFO for BOs that cannot be mmapped, as
  documented (raised in review of v1).
- Reword the changelogs: v1 implied a security impact that does not
  exist.

v1: https://lore.kernel.org/r/20261219174047.135371-1-swizzguy76@gmail.com

Daksh Sahni (3):
  accel/ivpu: Fix WARN on mmap of userptr BOs
  accel/ivpu: Restore DRM_IVPU_BO_MAPPABLE enforcement for mmap
  accel/ivpu: Reject imported BOs as preemption buffers

 drivers/accel/ivpu/ivpu_gem.c | 27 +++++++++++++++++++++++++--
 drivers/accel/ivpu/ivpu_job.c |  5 +++++
 2 files changed, 30 insertions(+), 2 deletions(-)


base-commit: b8aedefa151e1ed1e9bfae116f751307173fa179
-- 
2.53.0

