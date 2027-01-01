Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF1F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8Uwf85F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A27F10E9EB;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4FCD10F551
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:19:49 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso4548000f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762788; x=1799367588; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KikSCr1gGzMRNe2T+GI8imAYiJVOTDd9YlpAgbO1yk4=;
 b=y8Uwf85FGXpe7gy/4/jp2USahRM3joSBLTlBXyVLaKo3hPwe/MR3aEmn1b4Z2DX3oL
 rMKaHNIe3EPa442+fxnGVmn6dIVGtIqLLbVdmMsckuMzDK2tcrP9eb5UyFAQBA4LjOx6
 s6ttXTBkrRWqq4cdrz2JpeAclyepNKQuY2SXvBqDFBSv24oQSSAdVjIt3kru6PpJHcMj
 ByK/qMOc+stOTGEoNo5Abc4R/Iu8nMlDaB8aDGcGakjykTjoI40VdVRQNRUVXYjZn78E
 sdXrd5PPPk+6dsiCoYeiffrevqKEs2Xg+XQLmkB4VE6FoM+grSq+LYsw52+oZxBrNNjM
 zvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762788; x=1799367588;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KikSCr1gGzMRNe2T+GI8imAYiJVOTDd9YlpAgbO1yk4=;
 b=UzMsslUvp8XiKlynns2oItBRlVfLNilrX78MLNM+EXtIzTr2upGP1prMXQOtOLfg7O
 ExnyAWqc7jaVXJqpppghSEYh3bpI7Vpe9jy8dOIONby1y2vv7YzZsPLKTFQPya/1lpw2
 re/EfSS2T9DuGUFJvR19AwBlbDQTknlin2AEysZAkbX0BgOy543Z+i2JHiBdZvzT76zi
 JGobhIVucZM0SktUSYP/jF5hcVdt4AC4+79BN72SvrAlAdQe8Ik+6D9cK+hlGXqQ41Uf
 XBaNcoimCcnbzw5cxH8QZaLL4ggxPK8uXvDZweJ4IUIXdUP/s47B0YCNQxw8jp/0OCjD
 Jkgw==
X-Forwarded-Encrypted: i=1;
 AL+hErEY8Kajl9NKmezNdEb+7GkrHCGv8rV3EzOJjOI0CnEZEaPNLpFtWfqLuIPgPSETCoz92pD5xUOJpyY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEcG9cRj642+fEl+pJsNExcvH3u3HGglpgXMmB/lyENH9wRh83p
 UdZMRTqVoApPHG4bAgHF956sNLTX/sAGy6rcwvKNAH+117d0w7s/mkBS
X-Gm-Gg: AZFdTZcdWmCPLiUMTsP+i7AHWW7FfzIOyiBBJ1hUuu2xzrWJOYd8tjrY1/Dx9RI9BtP
 PQzhLUcfPPVIipy3uweUDAWD3JfV0yefwALsgftzndxSJL+G8yRAE5kcid/BeD6rtolnst06R+4
 RwsAfdhHr9gpGUd1qjvFIUgzuhumpmxjRryWVOotGk6VmtO144tExmeh46DYaOOQl5qWDuxgdJB
 szxXebXQu/csYM8duGpRQy9iHqIa35R3fWq7fQFBpidE9+M4yjcNMGk5PikoBZ+0/IGF8B6sB3e
 bnerisrrWo31LrIIQKF69DjoxBtaS0pzJEKJcaUyeULXhwE0xw9E6swy817oGsBjYJmhczeofTv
 UC3D0iYiD9ZmRhGmSLQ7p0llFNXYSvopbPsuzpa0q5hVmJmnl5pEfAIU1yz6oVvKGsb8dPKSLUt
 pc6KMsDp7mMXCeTX4HeIET6nHY86uWWER/jJhuOAQEMjYu7j0WYEJ5WzRnSoAC3Pwv5r2PuWKB8
 CphnVuHcOiCKsEo/MyIdTqVo9dSJOMUIXBjhYq9Ma3g20KxUgesOrmEStcFwMGx/o6usQ6BStow
 834/0FitKCCRyDi2vwaIG8O4vgwXJFnIGRFa7Hfd6rq/4Vy1SMOJIg27Eg==
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id
 ffacd0b85a97d-4f153c13119mr24143648f8f.8.1798762788142; 
 Thu, 31 Dec 2026 16:19:48 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm58929030f8f.41.2026.12.31.16.19.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:47 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:39 +0300
Subject: [PATCH 2/2] drm/imagination: Require the free list address to be
 the start of its mapping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-pvr-free-list-grow-v1-2-847827ac9784@gmail.com>
References: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
In-Reply-To: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762783; l=3569;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=mLc/GZh1hN18LllLm3axLwdF07FdVs+I6bAj5jp9tEs=;
 b=5fWwclgv1J4VtMaR90x2C7wQ4jRThhkqq1rpxJRa51cjOp0ksxSVL9gbbOtXl0g0xBuwYZ30C
 iUZwcFRFo53BmsxEkp109xG85ODXot8SGWRdyvlu87G2xSqB6RncABy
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

pvr_vm_find_gem_object() is documented to take the device address at the
start of the object's mapping, but it returns whichever mapping contains
the address, together with the size of the whole mapping.
free_list_create_kernel_structure() then checks max_pages against that
size, while the firmware is given free_list_gpu_addr itself as the base
of the free list. With an address in the middle of a mapping, the
firmware's view of the free list extends past the end of the mapping,
into whatever userspace has mapped next to it, possibly a buffer it can
write from the CPU. The physical page addresses the PM hardware works
with would then come from userspace, which is what requiring
DRM_PVR_BO_PM_FW_PROTECT is meant to prevent.

The kernel also writes the page addresses from the start of the object
(pvr_gem_object_vmap()), so a mapping that starts at a non-zero offset in
the object leaves the firmware reading entries the kernel never wrote.

Make pvr_vm_find_gem_object() match its documentation and only return
the object when the address is the start of a mapping, and require the
free list mapping to start at offset 0 in the object.

Mesa allocates the free list as its own buffer object, mapped from offset
0 at the start of its VMA (pvr_free_list_create() and pvr_bo_alloc()), so
it isn't affected.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 9 ++++++++-
 drivers/gpu/drm/imagination/pvr_vm.c        | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index 286b91cd14..535f75a96e 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -53,6 +53,7 @@ free_list_create_kernel_structure(struct pvr_file *pvr_file,
 {
 	struct pvr_gem_object *free_list_obj;
 	struct pvr_vm_context *vm_ctx;
+	u64 free_list_offset;
 	u64 free_list_size;
 	int err;
 
@@ -74,14 +75,20 @@ free_list_create_kernel_structure(struct pvr_file *pvr_file,
 		return -EINVAL;
 
 	free_list_obj = pvr_vm_find_gem_object(vm_ctx, args->free_list_gpu_addr,
-					       NULL, &free_list_size);
+					       &free_list_offset, &free_list_size);
 	if (!free_list_obj) {
 		err = -EINVAL;
 		goto err_put_vm_context;
 	}
 
+	/*
+	 * The pages are written from the start of the object, and the
+	 * firmware reads them from free_list_gpu_addr, so the mapping has to
+	 * start at the beginning of the object.
+	 */
 	if ((free_list_obj->flags & DRM_PVR_BO_ALLOW_CPU_USERSPACE_ACCESS) ||
 	    !(free_list_obj->flags & DRM_PVR_BO_PM_FW_PROTECT) ||
+	    free_list_offset ||
 	    free_list_size < (args->max_num_pages * FREE_LIST_ENTRY_SIZE)) {
 		err = -EINVAL;
 		goto err_put_free_list_obj;
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b9701466c..ae5c6a27ef 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -1166,7 +1166,7 @@ pvr_vm_find_gem_object(struct pvr_vm_context *vm_ctx, u64 device_addr,
 	mutex_lock(&vm_ctx->lock);
 
 	va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr, device_addr, 1);
-	if (!va)
+	if (!va || va->va.addr != device_addr)
 		goto err_unlock;
 
 	pvr_obj = gem_to_pvr_gem(va->gem.obj);

-- 
2.98.0

