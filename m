Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC80606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJpAa5up
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BA5310E7B9;
	Sat, 19 Dec 2026 18:32:04 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40E2A10EC29
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:31:58 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b970c6b56eso1454557a91.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797705118; x=1798309918; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QrfwWXMaMsXZ3ZCOYRMQ3SM4ePqjsG8N8cBBtepjaTA=;
 b=gJpAa5upnV3pzxTsT0eMZJPsjf8+x4yfJFpUUgpHAxW+oyf8OaPfnaAuYxEnXitj54
 uwBgw0a3pWIYn1IUcRrwF/z04scB0EVIyzjXPi+cxWgcNe4B7VIhcJk4Um+1omzUqwc5
 klOhtMi0fSe2COrUHkU3KjjqEPIWo3rKNVam08govEt+O7VITzJsVFYmEaXhBd2tLZtj
 MtwuT8ooGN7WOrYpRt0fR8PGemPzyqZGklIiKMHa/D5GdZ+fa7Ge13SHrmesSbvSNI80
 z+2vx06Uk/KvF63M8CoDsKblKBjjUnky7qnhd4Hs4yF0Ug+yQ4DbR5DDHazd/LdxDP6X
 FePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705118; x=1798309918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QrfwWXMaMsXZ3ZCOYRMQ3SM4ePqjsG8N8cBBtepjaTA=;
 b=vPs+MIYpAE+reS6WtPVqvR7r9GfrrKKxmg3oP8zCsU3CCEbK3QAkjujiMHaqcZmIC7
 RReGY1xc9TIjDbTVbR7IHPuwQmistiEr8em8gg6xIF1SqO39R0731MNsBh2cInWAFXuL
 Rt03fzdgYSV68Zikla8vSp4pDJVCxFUL19PErzxiZm2bdpHd3jHK5XOgtMxl5sHUUJYD
 4bIviAcxQ2Tkgg3esY99AZIfOa5/emtUh+BhJENVAnWIgvYHBFQB7aU+ze8Z++mjES3s
 /oRzld0Kt0BQa2DptmVUb7xaqZot8Pkut4oEnjtXboc0ysXXrsvXjifHatX8oI1dxl+/
 qqGg==
X-Forwarded-Encrypted: i=1;
 AL+hErH8EWC/iPoozcc5cVSUmdP6HeBR6ieiigxA8ricHcywlzKkAq4lmeQcPc8/OBQ/Crm88URrEJfdxYc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEEsSF5RXgxwcCbSr1J2BGD1s4p+T86sFXcJSE2bHH8hZP7JY22
 A8QUVfJhvf2xuV6yrskhutHzaRKek4zCXoC3JaeGSrrbGMEJvszquOkgfhL/bAQp
X-Gm-Gg: AZFdTZf/U4pgKQOCvrZ70ysMet0h/qdo9whlCNq2Gx3DC9pdkRrn9XyNwjcIc+hF8jn
 uQNlQ2cw7YuH42LsScy7xUHqcTq5x30F/WNZhM33A884rfni9FGm07tYYDNCZi/h33S2RJioRqt
 9NusiPQtl6w48hCuWFwFm9iSk7kpK33HOQDNi/pcCWkP1B8cP28E8gz4fqfO6o0miuryWQ7kZnm
 n6tpqntInVbQvTyQgbkQar2NtDvdGoslf+kWmCwWGM6tMbDSB+OZJPH9u5LaD/RbJTI0WxVAS0B
 K+o51CtcGAF/n0swbGU0a0N4Nx/gNHwJSAdKu26JUD6AoPFCYTcB92k6d27K+TEbBXVu+ENpBGd
 jHvtEyHbaQyDddZHKd0BBe94lfrP5+gMNcxVgRC7f0hcZdQMAk+DVqZIPlroIVcMHRlrK7BVNvE
 in/TTguQp6OsWvrYy2JJml0OKZ3HBkT9uCjz1H71NfibdK8UD6C4CGotnoJBAURBgczCMKd4gja
 hru1JoXB9VKgdP0Ms8wv3NI2N7PBOr7nGTF185LMFT6kspa7W0cEWRoCuLo+AQdBqHHSnVC0s3G
 9IQBQh1YoSiKJ4nKHdMmAiZc0bOpTKxMM4Mjk7sfnM3b0eSajIDrFmm2fPFH3DmgK7hsmDpVeA=
 =
X-Received: by 2002:a17:90b:5903:b0:3b9:7cd0:2eac with SMTP id
 98e67ed59e1d1-3b9b3878b13mr1956614a91.9.1797705117552; 
 Sat, 19 Dec 2026 10:31:57 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net
 ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:31:57 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: lizhi.hou@amd.com, dri-devel@lists.freedesktop.org,
 linux-api@vger.kernel.org, Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 2/3] accel/ivpu: Restore DRM_IVPU_BO_MAPPABLE enforcement
 for mmap
Date: Sun, 20 Dec 2026 00:00:14 +0530
Message-ID: <20261219183015.155097-3-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219183015.155097-1-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The uapi documents DRM_IVPU_BO_MAPPABLE as "Buffer object can be mapped
using mmap()" and the mmap_offset returned by DRM_IOCTL_IVPU_BO_INFO as
"0 in case the BO is not mappable". The driver used to implement this
by creating an mmap offset only for BOs with the flag.

Commit 8d88e4cdce4f ("accel/ivpu: Use GEM shmem helper for all
buffers") moved BO allocation to drm_gem_shmem_create(), which always
creates an mmap offset, and replaced ivpu_bo_mmap() with
drm_gem_shmem_object_mmap(), which does not look at the flag. Since
then every BO can be mmapped, both through DRM_IOCTL_IVPU_BO_INFO and
through a dma-buf exported from it, and BO_INFO never returns 0.

Commit 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed
preemption buffer") relies on the flag: a preemption buffer passed to
DRM_IOCTL_IVPU_CMDQ_SUBMIT is rejected if it has DRM_IVPU_BO_MAPPABLE
set. A BO created without the flag passes that check and can still be
mmapped. This does not cross a privilege boundary: the preemption
buffer is mapped read-write in the submitter's own NPU context, so the
submitter's jobs can already write to it with VPU_CMD_MEMORY_FILL or
VPU_CMD_COPY. The flag is simply not doing what the uapi says.

Treat a native ivpu BO created without DRM_IVPU_BO_MAPPABLE as not
mappable: refuse mmap and report mmap_offset 0 for it, as the driver
did before the switch to the shmem helpers. Imported BOs keep going
through the exporter, which owns their CPU access policy.

User space that mmaps a BO created without DRM_IVPU_BO_MAPPABLE now
gets -EINVAL. The Level Zero NPU driver only mmaps BOs it created with
the flag.

Fixes: 8d88e4cdce4f ("accel/ivpu: Use GEM shmem helper for all buffers")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index b62c9dd00504..009af74b7382 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -353,7 +353,7 @@ static bool ivpu_gem_is_mmappable(struct drm_gem_object *obj)
 	if (drm_gem_is_imported(obj))
 		return obj->dma_buf;
 
-	return true;
+	return ivpu_bo_is_mappable(to_ivpu_bo(obj));
 }
 
 static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
-- 
2.53.0

