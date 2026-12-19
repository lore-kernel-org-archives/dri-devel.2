Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A5606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpCBe932
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0783210E962;
	Sat, 19 Dec 2026 18:31:56 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81D4410E88F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:31:49 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b877050391so890090a91.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797705109; x=1798309909; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jx1sZ+cf2crL52JVOJcKZyRi0o7Tuz4vr6Iw7S5nOEs=;
 b=fpCBe932WNatIV2XpgFF66W6fVMZ4j+NJU1DS00Dlfa6pe+g7b3dzNk5CFUPlzn5Zv
 M2ysNBQ5gluPd624Ih4HLx5xcMzAKwmT/VHr78P1IeVzxtc72qYwMhjHekS8dyAysZKu
 e+LW2LEnQ6oFAmNpilJfO1kzh9eQeiBVL6u7ztOvGOX8gfb1ViTGMpUyQpIXw3P/fLIv
 rLmMayQYW7LaYNPoTEzRJsDuZEHlj0tpSOiLKH5xIZTkIRZre1ex54rQJ2Gs/Ow8ef18
 fGov7YECLJBADJVZsVF/RjqEqzwDPSyFoJ+JchVPl01lbR0mipF4/OIC25vViUhsh8NT
 dsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705109; x=1798309909;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jx1sZ+cf2crL52JVOJcKZyRi0o7Tuz4vr6Iw7S5nOEs=;
 b=uOKCl38IQrInGtAu3YEHLlErVNWP1YExnGWpCSvjHf6eiPbns5+XbJzEMu1xqGHZru
 bAlSJr3lqFln7GfzvF6jgOJXScpf6ImGzV/07LCI1+8aKG8iyueLmyZyuJOdDoKYQwmJ
 ZAoJe4D3/1x64jcUoORGGpAC21QlulnSCa0c/MScbUE973D7OK78aNdBFJo4OfQ/GLwV
 aOZvo9yD/CT9lRD1xtPiDaSX4ryqctJ/7ZFVQkUyTVgDUWxVpog7y4Cm0TGQ9JnK25ZN
 r643Ya9BJDser1cgU1x6/4EAWY9NE9TtLD+84LbmX/C7/VsMHwbzjBTstL8DK8NP+VRX
 r7BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFRk3lX/vJ7nGyCj93jMQORcgzmkkwlWVB5YhMmz8i0nABzpSB4J64diJbrxrQNaq1rvnc1m2TGIzA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESjXST7P+pZ9Ko68+eddsqZaWL8LnIWsGysfkRBCyXy2y8v8Uq
 EL1gUXnA/Ys35p7g8mR0m3OMj7fRgGinri0zmZXykz2dXtt7T5xtjVbu
X-Gm-Gg: AZFdTZdOHtpvhl9GeQdeUIKiMN29S41ZGS6M7tmIbm/14xQ5qCMbzivEm3r+461/j2m
 MoTtKl4RaWoMBf/JPP6IP1O7tOvVyEenBdPbxIgpCwNIeeAB7JZqJ51xyQ0yQ1Ct5PE6bUCv63K
 ZV3iIRI0iMKjb18LOGJyQYpHvkrAUXENxor2SIgea/d5tpyW2XPHwL6BzNSQvgKuc60Z3npmIMm
 7nohs2Nn1EracbHuy3c9KsRvRnNEfurHBD4HIqo0WEdgL5GyIOyOuZ1i7TOmebYWLAJfob0WUz0
 MmQ60RmYc368kDo4MRKhXgwySbVAzUQrH2WgMowM3IT6/+Ln54jYOPT94KGa4AE254PVs9qfJra
 Djc6VBWiSqSoH5NsbpqTWtjvQe/3MqFA6Q7Gdux8wz/KQyrx3FtD/adQti/ZFaqaafVGZQ2Di84
 ++tm03EDkzv+DAio0GqP/XaGIoMnzTLgfSoQJyAKNueAC8wzk1NKgEjHBajB7MqFuhmv1dnYclU
 gHhJDf5WOXeqcTRXTkjq9Hf6IlHniUi3SpWRvP1y1uG/FaXcmGn8ahG26PhS/itMZ+Qj2yja59R
 OVbPlFAp0KASf3kYHS+ZW5hLeyUevC2whOg5p9mNFvVbcT8N/5J8XdZ405Wbx58FkOunqfhidA=
 =
X-Received: by 2002:a17:90b:52d0:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b9b41c84efmr1361952a91.27.1797705108730; 
 Sat, 19 Dec 2026 10:31:48 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net
 ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:31:48 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: lizhi.hou@amd.com, dri-devel@lists.freedesktop.org,
 linux-api@vger.kernel.org, Daksh Sahni <swizzguy76@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/ivpu: Fix WARN on mmap of userptr BOs
Date: Sun, 20 Dec 2026 00:00:13 +0530
Message-ID: <20261219183015.155097-2-swizzguy76@gmail.com>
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

ivpu_bo_create_from_userptr() wraps the user pages in a dma-buf and
imports it with ivpu_gem_prime_import(). That path sets
obj->import_attach but not obj->dma_buf, which is only set by
drm_gem_prime_fd_to_handle(). The BO still gets an mmap offset from
the shmem helpers, and DRM_IOCTL_IVPU_BO_INFO returns it.

mmap() at that offset reaches drm_gem_shmem_mmap(), which treats the BO
as imported and calls dma_buf_mmap(obj->dma_buf, ...) with a NULL
dma-buf. An unprivileged user with access to the device can trigger:

  WARNING: drivers/dma-buf/dma-buf.c:1565 at dma_buf_mmap+0x117/0x150
  Call Trace:
   drm_gem_shmem_object_mmap+0x9/0x20 [intel_vpu]
   drm_gem_mmap_obj+0x72/0x1a0
   drm_gem_mmap+0x49/0xe0
   __mmap_new_vma+0x119/0x420
   do_mmap+0x4a8/0x680
   vm_mmap_pgoff+0x129/0x210

The mmap then fails with -EINVAL, but on systems with panic_on_warn
set the WARN takes the machine down.

Refuse mmap of imported BOs without a dma-buf before reaching the shmem
helper, and report mmap_offset 0 for them, which the uapi documents for
BOs that are not mappable. Userptr memory is already mapped in the
caller's address space, so nothing loses access.

Fixes: 57557964b582 ("accel/ivpu: Add support for userptr buffer objects")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_gem.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index c521a53f89bb..b62c9dd00504 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -344,6 +344,26 @@ static enum drm_gem_object_status ivpu_gem_status(struct drm_gem_object *obj)
 	return status;
 }
 
+static bool ivpu_gem_is_mmappable(struct drm_gem_object *obj)
+{
+	/*
+	 * Imported BOs are mapped through obj->dma_buf. Userptr BOs are imported
+	 * without one, so there is nothing to forward the mapping to.
+	 */
+	if (drm_gem_is_imported(obj))
+		return obj->dma_buf;
+
+	return true;
+}
+
+static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	if (!ivpu_gem_is_mmappable(obj))
+		return -EINVAL;
+
+	return drm_gem_shmem_object_mmap(obj, vma);
+}
+
 static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.free = ivpu_gem_bo_free,
 	.open = ivpu_gem_bo_open,
@@ -353,7 +373,7 @@ static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
+	.mmap = ivpu_gem_mmap,
 	.status = ivpu_gem_status,
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
@@ -500,7 +520,10 @@ int ivpu_bo_info_ioctl(struct drm_device *dev, void *data, struct drm_file *file
 
 	ivpu_bo_lock(bo);
 	args->flags = bo->flags;
-	args->mmap_offset = drm_vma_node_offset_addr(&obj->vma_node);
+	if (ivpu_gem_is_mmappable(obj))
+		args->mmap_offset = drm_vma_node_offset_addr(&obj->vma_node);
+	else
+		args->mmap_offset = 0;
 	args->vpu_addr = bo->vpu_addr;
 	args->size = obj->size;
 	ivpu_bo_unlock(bo);
-- 
2.53.0

