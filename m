Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77965606A324
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/Ki0/Hq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D98E710ED66;
	Tue, 15 Dec 2026 19:33:14 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6301C112268
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:33:08 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso943405f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797363187; x=1797967987; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
 b=i/Ki0/Hq8jBbha1CL43oRe8sxrxdP8EE890X/LIVbDNwZvMkI6pQb90W57/+bXa3T+
 hmPk/f1n5MqXJgKCEyGtp8is/QVHy46w+LNPrF80ZpA7RkENA22QqyQlsK1qkn04uAM2
 GlNAn8rL85nkHuogDjb4KkmkdZW2StcfmEN+1emBDoS0VpZHpV355zINFqUzno34chBL
 VTp3uuO1SUg8cGDGh1FXR5THjvdaX2ZntXWW1Cq5wrK6NBoITpVkbfcgeWz7Dca/WyAz
 Tmw0A4hagzwCKdnpLqKzxBkdVz2UxYa5yQjPwSUbHD+7zXx6kFRTKjKVE7BpB5VTrzB1
 JsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363187; x=1797967987;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DgXmSGb87yNAAPaW4sKwKwht6slHif57U36tSoHcDs4=;
 b=Ijw9vBzUqYHMe1bcrtfHJS3PKagu6LDD6HRVmv9RS6SJPMsR5DjDqmuYxuah19ZmsT
 DbwB1oYfXisNvELHAjJb2GNf0tQKI08VYDc9g03Cd6MKXiwgPT0qwVjHPS83I45CqGcj
 CRl9v0xgPCLcZRs7BaAhxeRyUoyBs7P+FjVrX9jFKPlZYExdguPccbAMy8LTFNKc0p+U
 IhpSAuUF1K9g1U0cs1g2ucWbDNcRn+6xUGphup4L16Qjq3VAte+7w9Vh/AqWbzDs4zQp
 gm5IU05jdzvn4ueg2J7gGM6RmA48YNBsnDtqI+kajDJiaVJDMs36nEjxA5Bj9Yr35Dnq
 U4dA==
X-Gm-Message-State: AB4q+uE+W4wt9al27uGbn+P06ePvE/++jq6FaD/MBT4/jobfoc3paC3n
 fg6BN8v3cw3/Q56YftLuOqXOHJ/zkev3WdQLOVsD06V3s23c3/ER71Fk
X-Gm-Gg: AZFdTZc4OaW2W6xPj9/IDMaisf3sFkLYG1vmQbmhopfsj5M9Vlb+grv17DqR4AJ2V+p
 gx19NiNAuQ4Zgm4y/1PpDjpUHFj37vbdRWmbTNLLIolMF/a/lI/43Nocv3iXN/80ZJg2yrfsImA
 7WPLOXWl8utsgUtVgMrXldLM987GfGZeq9NSUDv8xm+BPaMAH/gIvrvsUPS+HbACGsddRlZWzE3
 ae9bhQmjNHJRQ3zOjEB9HToLa6Iddn8VFT81f1Z6IJA85bhdscHNF7va1WOa0fp+HjRHzMOzr0S
 sJGBg8xeqyKSVtIPkmc3dSkxneZsNdi8XqgCICnHGlBpG4hR+TxUOE3h18IG5AvrJLF76zng3hA
 WBT1w1JlRRQHCxy3h6KeKvOAcAG5kd/cdzShrMUriZs2aUfpex4toEF1fMIwmz9FZe6ID3dH86k
 0bb+Eo9E+LbCrubgR+A/91kevLziT1DT0HZBSDVCB6dhVu0TmHElRIintqBfSNFHU3pbfFe93m9
 iK9uOT+pxl1EHFZK5J84bYczOm+xnPVxFGEU2TMkggvJQkw3iXwwW+EWtdS0SluOXZTDT7rdbjX
 gEQRoRIE66ohV+mMSwm8sjBIkefVh7Cuuvs7ePoNttTKwgNPJFzh5eYjonbgloE4Yw==
X-Received: by 2002:a05:6000:2086:b0:4bc:5a78:9d9 with SMTP id
 ffacd0b85a97d-4ea5ec77dd2mr440494f8f.55.1797363186732; 
 Tue, 15 Dec 2026 11:33:06 -0800 (PST)
Received: from alienfox ([87.201.31.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:33:06 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
 Ramon Meireles da Silva <ramon.meireles32@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 23:32:25 +0400
Message-ID: <20261215193227.60877-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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

Commit 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer
from the BAR2 io_mapping") removed the overlapping UC- ioremap() on
BAR2 page 0 so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac1e612d1ae1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page,
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 
-- 
2.56.1

