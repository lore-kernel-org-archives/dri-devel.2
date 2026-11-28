Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB650606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlFlVIzJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5409E10F176;
	Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC89C10E146
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 20:48:34 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6b887ca9f5cso13175992a12.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 12:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795898913; x=1796503713; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XVztpYI+IAxHS20TnkitbBDyDx4NOgpmM8N+fLMfxko=;
 b=nlFlVIzJaDfEEKl9aV70fzvfiD7GCM4oGK8/4Gr37jYWxILO5v22i0d8WNBkwhmrD8
 EiW6TFo13iFvkMPGBWjDFbqrle4fgQjlOG/1ZFtCgGsC1M4GcfnYkGivc8SzkmVeC8n3
 /WDAZ+60HAaRZwtRLZi2QoPfF/9degQILDS284lRxNaJMCeOY2upTg66LfuUpptblshA
 I4Eb1ZRvpBkjIRnENpZWLp5OXQlp6GRxvQNlHg9xYZIokhxSQP/VWLgZjnZXIl6vx20W
 usBfwpwB7loSKeQSJGrFd0J2CSKtkTGOpAoP1s2DjwZ2pO/zSZkYqLXAoIv/fvZG5qUi
 B16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795898913; x=1796503713;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XVztpYI+IAxHS20TnkitbBDyDx4NOgpmM8N+fLMfxko=;
 b=d8nl25wvLcL5E2UtGP6VFjEWZmeCMpxhzImxSgkilMoh0uryqrAvVvpxjut24uDjT2
 x5Kryw60LR002PsMRKJWD4X+3iXC5clx47r2J2/r1Ym1jwt3u6eTdnb1kQp5CLMpApVl
 yzrbCkzKIeQDGncihFGVwjzmUYblN7bMcbPzZSLzs6eeGVTzRc6PR4nU84nku8ACVXGl
 ME7FUGM7SY0o8SlEH0+5fjxj+HXcnXcClIUVLdbEJSNwZrWeSh1npFTuG45nvGae1+jt
 mU4vSXRbU5KREBiTACwggVtSvoG+6GUqk5weqGFpxoT26T8Ta6YLFTWWe1T8V8peovmk
 fs7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHANuOh/4BAlArFaxcmIhLmkd4HPY5UnDALRLRqBj6D67ESWUswSfCrZRJ5orRS4Y/fZLqWPUHGloo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/sucbvu/0HLTqSEHzsJOo7yQ/5NlugLNinbREBHX4uOed1qq+J
 ATqurHVHoTkX87z3Jjit8mskaTQVeoYh7k27nv+NBs6N5iT9lksohuLT
X-Gm-Gg: AZFdTZdSXCx0kBwHLsajTFYTLcdqI3R4n9YPSB4075VNNrKIjdA47srtbF6PBU3cAdv
 E4+m8P82XR2swoH3p3xXSWncAE6zXkx92JcY0wI/AuwLiLR3uUIFwf0UdM5ypEoqgVVjQ2ZMZq0
 8FcHXgOSJmTxG+3j+q943Gng6tF7nZfzj1bb4rYyG0aCA7IezmFYGfg9CeTdkCXAodxWkgrS9lw
 a+gLETRtoNRh8zfoRIp6G9MC0uqH6aBrvRgaoBX7ZgRK5W1G3lyThizOwe7GgeKC9m3SRLCV449
 10Gp9W8NOPVXyBQETHeGKfdxnYSyOC3NOK3b2Z6U5T/5lunZhSJ5/7EA3YGcgwQfuOXConoVhUL
 nfvvskcJr8ONoXWAXIA1g6+5ZIe9IhozEydAGB8M1N/HAgqk0zhxGGEulsRwe5b36bEe4x/dwFf
 jo1dz/3qQBSEjAm+FoGhLg9UOxJA+p+DACuYQMO4C1eJ5eiG20XEsUcxtTzVyh2FVd9b6kjfxEa
 FZW1PHNFA//SaHFTtEDOOYWYk0/6/aoE2JVMxbroSgDeSCEDQaUIJsLxh3/bfD8BWGzsGNQgUt7
 0ld4NhanzecnkdmJPV17b+tAjhYNRfU9iJib2eZv5UQicoO8IoYxoJKnO+E5tQ==
X-Received: by 2002:a05:6402:1e8a:b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6bab1fd70a4mr14686626a12.31.1795898912726; 
 Sat, 28 Nov 2026 12:48:32 -0800 (PST)
Received: from [192.168.0.15] ([2a02:a312:c59b:a180:251a:f25f:80fa:af1d])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba7b9570e9sm10798524a12.36.2026.11.28.12.48.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 12:48:31 -0800 (PST)
From: Artur Kowalski <arturkow2000@gmail.com>
Date: Sat, 28 Nov 2026 21:48:21 +0100
Subject: [PATCH] drm/tegra: gem: Fix mmap of arbitrary physical memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-tegra-drm-sec-fix-v1-1-81b9ef6d3185@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KuEv+6AiVpqriIu0mRSR7DKTJVC6
 d3Fdvk2b4GxChuiW6D8FZPXiOh845DvaRyYpCA6hENovQ8dTTxooqJPMs5UZabj+dKlXNuT7ws
 ah7dylXk7r7fd9ukfnKd/hHX9AZQa8zR1AAAA
X-Change-ID: 20261128-tegra-drm-sec-fix-3598acf641bd
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: Thierry Reding <treding@nvidia.com>, 
 Simona Vetter <simona.vetter@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, stable@vger.kernel.org, 
 Artur Kowalski <arturkow2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2770;
 i=arturkow2000@gmail.com; s=default; h=from:subject:message-id;
 bh=E1/Nc4IBmGC0o3h8MMbqBqavlkcy2FhQqp6eK0QTzMc=;
 b=owGbwMvMwCVmYeTc/TaVxZzxtFoSQza3nWSR7m5j65qHQmanVLPWLy7xd79kxRZef1o7QuvOG
 ym7RruOEhYGMS4GWTFFFrOHQl945nm93/ByayfMHFYmkCEMXJwCMJG6q4wMvZst/nu8ehwnY2H5
 xSk2ZGlG5vk5R38kazHcP3l6UXnDM4bvTn7rNczt9//yiHZqNSkw26bZGpT5NMY8z3nrOZmybfw A
X-Developer-Key: i=arturkow2000@gmail.com; a=openpgp;
 fpr=F60710C8D69E03A01A2801CD87A47D20C2709637
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__tegra_gem_mmap() has no handling for imported dma-bufs: this driver owns
no pages array and no CPU mapping of it (bo->pages and bo->vaddr are
NULL), and on a platform where the Tegra DRM device is not behind a
driver-managed IOMMU domain, bo->iova is left at 0.

Such a buffer falls into the !bo->pages branch and is passed to
dma_mmap_wc() with a NULL CPU address and iova 0. On a no-IOMMU
configuration this maps physical address 0, and the following gem->size
bytes of unrelated physical memory, into the calling process. The
mapping is created writable, so a local user able to open the Tegra
render node and import a dma-buf (for example one exported from
/dev/video* by tegra-vde) can read and corrupt arbitrary physical
memory. On Tegra20 RAM starts at 0x0, so kernel memory is easily
accessible using moderately large buffers.

drm_gem_is_imported() must not be used to detect the import here: it
tests gem->import_attach, which this driver only sets when the buffer is
mapped into a driver-managed IOMMU domain, so it is false for imports on
no-IOMMU platforms -- exactly the vulnerable case. Test the
driver-private bo->dma_buf instead, which is set for every import.

Cc: stable@vger.kernel.org
Fixes: 49f821919bb9 ("drm/tegra: gem: Remove premature import restrictions")
Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
---
I've seen drivers handling this case by forwarding mmap call to the
exporter, but its non-trivial so I'm leaving it out of security patch.

Patch has been made with help of AI, hence, per security-bugs.rst I send
it as public. I have working reproducers.
---
 drivers/gpu/drm/tegra/gem.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index f76af733ea79..3ed9e8918e57 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -581,6 +581,19 @@ int __tegra_gem_mmap(struct drm_gem_object *gem, struct vm_area_struct *vma)
 {
 	struct tegra_bo *bo = to_tegra_bo(gem);
 
+	/*
+	 * Reject mmap of imported buffers. Don't use drm_gem_is_imported, it
+	 * always returns false on platforms without IOMMU (e.g. Tegra20).
+	 * Without this check such a request reaches dma_mmap_wc() below
+	 * with a NULL CPU address and bo->iova, which is 0 on platforms without
+	 * a Tegra IOMMU domain, mapping unrelated physical memory into user
+	 * space.
+	 */
+	if (bo->dma_buf) {
+		drm_gem_vm_close(vma);
+		return -EINVAL;
+	}
+
 	if (!bo->pages) {
 		unsigned long vm_pgoff = vma->vm_pgoff;
 		int err;

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261128-tegra-drm-sec-fix-3598acf641bd

Best regards,
--  
Artur Kowalski <arturkow2000@gmail.com>

