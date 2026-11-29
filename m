Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E2D606A337
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rEielGdW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDE1310E7D5;
	Sun, 29 Nov 2026 11:38:36 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 995EE10E67F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:29 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so89791145e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952248;
 x=1796557048; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
 b=rEielGdWbiH03PtpyJ10KfO5dYVr7y8KkPlGO8dHe2dXCNASt5mJddCYwv7n9onxAm
 fSw5L2eJNH5JhCLN/cvb6vEAAwTi9JjqAzYDoyCRWd75j+VgU4MmwDahFz8iOD5gB1Ba
 RQXNYoW05nOd6eBgPKzGrHjxGHm8H+peaoER1P078Fpj/9zWKvskHp+vUpzaY+1blwLi
 1+ms9HFLsYlIk3WBQePCZVGcJrLL+SaVCQgV1hfYaOCNEKMgdqsS3xu+oMPNBbdB70Mh
 17jAKfghd+Lg5hyC3Zt2AWV4WLXHyr6AEjJEzYgJxqFei3Lfkuboa/uaK1KXCbXjXYhE
 1BYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952248; x=1796557048;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TTxB6xZA+f0bNxqeSfNvud3pgZ1Zadzhx3VAgT+48Ak=;
 b=0xTwXFkuP5/IW79uLeC+Z6HTDUhrSepfx0m6C0G637dbxF7l1xwy5aUbBL4kfUtsN2
 yVftUqh9erZkZy8n9PZRJn8ewitxVHnhSOlGJvmUP2QqTwtYTi0HkA7uEKAUOWv5c3SV
 5n7Xu0BmbkgwCxNaHpIDWUwNTvrIF968XbTn/f2SSxHO5gwUu5QqxMrXILcE3znLpBRf
 Ojlt1eN+q3I3Ubjk0sxdRA74KMPitTw7iFXA1b/Pty1QrI3zLK2v2fnTvdwaVrGEwILw
 kw7o8tDuaiIDVujrOrsnqooKAGqIxxae2RbY+Rsqkp/HslUlECWBa9SyeGmWHENQfz2a
 KXPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJ/NljOMLQ67P2W+ubSdO2/Zu4ysegWhd8sBakFJ35lT6Qag47fBn/CjH0us+/mQoqRel7uLNAOlM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8rP+ua3KpKoB4o/Dbrd8GZWI06E60YxLRDUR9owC3YwwvJoZsW
 gh+V8cqFKSbkqY/3CzBZn543rgvpXNCHZRytCIHC/Mdh0zTCCES5TZp4xdp/lXPNhT0=
X-Gm-Gg: AZFdTZc2XORSYIzxfoVjdYpHA1hGHeHzYhtr+incHSggLxNeJkawbhzWIWHs6wW7x1a
 J2ytLzsm9JVlgv7P+QcRBTsAOI8r5eES5IOK/adQK01kcHVjHfMVt63H4qcsAJe+QvHrYq2XuuT
 ishC8UEU1jZ/W4Xa+nmEOFD+MQUi/cdwHyND9FGy3V1XzVoYm0rXuNbOAkUUrKgs+je5SLpaYCQ
 HJsR2WtT7+uQ9B5lWo9TUpEknVhuT/jmeTzgHK/lvoRTMBXd2fkaQEs56p27irZwJcjJMkytSBC
 teJB34aPNLchzqAWXPF7X4nmcTkhxUDDTHP8bAuZSXYxdE1zx/Epdnfc7Lvc0t3j4GAQ8/L0/5b
 F1mPhUk6LQmIiNEg2+C4EC8wTVBpef2E2EVzgLDiMwO6aljB9HUB22N4Qh47gwo5UzbYxo3/wOe
 jELW+N2aBX3JmYB3/Fa/RR/BAxrWotFYOD3KF6iMmPgSa2r9aAQADDjTwVkJIpHwhzO7kvx2AAQ
 7NPCLKUOoxPaFLzwwHQ1aerRIJjzAuux8KIGhE5U60GEPtKR8mg0vebJuIKkq79Yk9OFAZsDKls
 O0WbUWaCLJ8u05f4g1dzy6zJlfMnMftaUux+gwuUOptiiuHbXvxuWsmK8lTlDCJpmkr5beBdLwe
 OLnZJMWHxlYQiQ0Sjp9yTmlHnxIH45/sivUpXW8NxrHsN2UzXcw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr633843655e9.31.1795952247989; 
 Sun, 29 Nov 2026 03:37:27 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:27 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:44 +0100
Subject: [PATCH v4 11/14] accel/thames: Install memory mappings populated
 and dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-11-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GEM shmem helper maps by page fault, one at each page's first touch
and another at its first write, which its write-notify needs. The driver
installs the pages of a page-backed buffer itself with
remap_pfn_range(), writable and dirty: the A53 in the J722S has no
hardware dirty-bit management, so a clean page would still fault on its
first write. Contiguous buffers keep the GEM DMA helper's mapping.

This saves those faults in the first invoke of a model.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Install only the pages of page-backed buffers; contiguous buffers keep
  the GEM DMA helper's mapping.
---
 drivers/accel/thames/thames_gem.c | 48 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/thames/thames_gem.c b/drivers/accel/thames/thames_gem.c
index 3c2846bb5297..930444a732e7 100644
--- a/drivers/accel/thames/thames_gem.c
+++ b/drivers/accel/thames/thames_gem.c
@@ -834,6 +834,50 @@ static void thames_gem_shmem_bo_free(struct drm_gem_object *obj)
 	drm_gem_shmem_free(&bo->shmem);
 }
 
+/*
+ * Every page installed now, dirty and writable: they are pinned for the
+ * object's life, and the helper would take two faults on each.
+ */
+static int thames_gem_shmem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct thames_gem_object *bo = to_thames_bo(obj);
+	unsigned long addr = vma->vm_start;
+	struct scatterlist *sg;
+	pgprot_t prot;
+	unsigned int i;
+	int ret;
+
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
+	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
+
+	prot = vm_get_page_prot(vma->vm_flags);
+	if (vma->vm_flags & VM_WRITE)
+		prot = pte_pgprot(pte_mkdirty(pte_mkwrite_novma(pfn_pte(0, prot))));
+	vma->vm_page_prot = prot;
+
+	for_each_sgtable_sg(bo->shmem.sgt, sg, i) {
+		unsigned long len = min_t(unsigned long, sg->length, vma->vm_end - addr);
+
+		ret = remap_pfn_range(vma, addr, page_to_pfn(sg_page(sg)), len, prot);
+		if (ret)
+			return ret;
+
+		addr += len;
+		if (addr == vma->vm_end)
+			break;
+	}
+
+	return 0;
+}
+
+/* Only the GEM reference: the pages are pinned for the object's life. */
+static const struct vm_operations_struct thames_gem_shmem_vm_ops = {
+	.open = drm_gem_vm_open,
+	.close = drm_gem_vm_close,
+};
+
 static const struct drm_gem_object_funcs thames_gem_funcs = {
 	.free = thames_gem_bo_free,
 	.close = thames_gem_close,
@@ -853,8 +897,8 @@ static const struct drm_gem_object_funcs thames_gem_shmem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
-	.vm_ops = &drm_gem_shmem_vm_ops,
+	.mmap = thames_gem_shmem_mmap,
+	.vm_ops = &thames_gem_shmem_vm_ops,
 };
 
 int thames_ioctl_bo_create(struct drm_device *ddev, void *data, struct drm_file *file)

-- 
2.54.0

