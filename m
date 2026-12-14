Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B296C606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgbQ7bZs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 161F710ECE6;
	Mon, 14 Dec 2026 22:24:36 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E1C210FAF9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:30 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso1163255e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797287068; x=1797891868; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
 b=kgbQ7bZsp7go24YI90ZBa+u4HB+CmIGF/ruCMiJMOwK9KU7b/WKMrOPHuAEKuWyO9o
 1/3w3TzzwSQAD2Gql++pDqcYFGAfLK1bsTIYREfBm1BZmdF2mUHG0NdcgH95whyP2VhM
 1wryqO2zY+URb3C5NEMEZE8pg/im+Xi4mW8Lxbr1VIV2USvMwurQpn1mV8/rwGnTF1gy
 HNcUDoB+1OmVzpUxUpdVpz4OZxAY0zbmf2OK8arX6F37ZO1QZE1jltdQY55/HbdNEOHc
 PerzGZouS2HFXlRdnLQcd8Fw9+oXbapbFmLM+d4ejC8+ef0/d2aRyvOeQYLFAGUgwfL+
 OgrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287068; x=1797891868;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=71HXQfUBdoUaYOkWv0igT/pUx29wV2LP++K3BlYZnDQ=;
 b=hkONh5SqIrIUOD8OCLWpeBDII34U4X9rWLwUDqlzuAfdxOcJbTvroHV7b7ZyLCdvpe
 JapZ6fV6oQe8cKC8lNFls8Pr2f+CBOfawhuAogMI8WkTJctWsan7GLu6mimY3SNdjPww
 NMd/cCApBS8D+Aov+hk9x0pHfTrZ38l2cz7s22w3KYyEAf2GnM0jIVNVhG2PFka1ynp8
 SJng04kvf4n70gy6pI7M3Vf6T/R7AEeYGGM/1bWfBFWpMgfGXq7R9DTlg5FbW08BcDy1
 6/KM9if/aOnLZpfXKFn3jUXhqcffonCwHLTZX2kRQoqy5RD7zOi5mGfuuouwT+OfYQA2
 Jp0Q==
X-Gm-Message-State: APuU4Z8bZjIkFKcgq1m9Z2VLeeqqUGCRMhjcvQS+rzhzaQgFs6qJbdiP
 8h7KQwGOAtGziJ6jkjtnIj5Ygonfdaw8PzXBn8gRTvDgV2I3Fa8ick9e
X-Gm-Gg: AZFdTZdA1PwUkkFCWbviDLFm/gGpRm56pCNae0X3c4XdebJm9oWWM/TDLeCAFbL3tox
 sVHOBgcauCAUqvQ/w6fyuOsYRg3TcD3u8szdLIPG3Oi5ABNA6fBIV8gfjh5we0Ztn+R8jtxnB4m
 nH9Zdxr4OdX1+KY8ElZH5tYcE/KNc8rKCKKqyj/dFrRykgUpzocug+KQmwTf2GQXJ5aQwnI4P3t
 KEVJ6wNmafJqb0YXwSpT1h9sz7W+qBcWAlOjd9gY0DWRf8bZO+za3xkUWq/AuRS24KkYw9htGhu
 QcVxREA7ilMM15kMNc2KHXygLyNFtOFw6fQf8esFDIFrlS45jdcSkb5woz/q0LEY7mke/GAEsxl
 KqS4aT2SjvOa9UGpKvt3btt/KCLsHv3qNfLMfeiWHUFT6iKdezQE/3f0nG2+MxFNiGQexzFU3TL
 t+ZOs6nsLaKntvoXjP3Icmy2GkilcCUaexhd1rox2n8L+uHnGLCJ94lkb4ukKFN2W/t37vnovg2
 zBbxFnhuA5Tjq3y4qFHO+ETD/YmWj6jtv56WPTUSTpc4wWAz2ZawY0o5kJoGmJxwxbHGO3hnYs4
 4UbNG+2mhZKXRM9Un9KebLc5FDgm47regIoU4LDwpZFBWPdmisy5dZcIiE0OPawN+erwATwKoGc
 ChcQN+w==
X-Received: by 2002:a05:600c:540e:b0:4bc:39f8:eaee with SMTP id
 5b1f17b1804b1-4bd8c100c77mr1572195e9.3.1797287068374; 
 Mon, 14 Dec 2026 14:24:28 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:24:28 -0800 (PST)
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
Subject: [PATCH 1/2] drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
Date: Tue, 15 Dec 2026 02:23:17 +0400
Message-ID: <20261214222318.17420-2-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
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

Commit 4ffab70118f removed the overlapping UC- ioremap() on BAR2 page 0
so the BAR2 io_mapping is now write-combining.

WC memory allows speculative CPU reads such as hardware prefetching
across page boundaries, which can now happen during runtime suspend.
Because nvkm_vmm_boot() leaves unmapped BAR2 PTEs invalid and unmapping
restores them to invalid, reads into adjacent unmapped BAR2 pages trigger
fatal BAR2 PRI MMU faults on GSP-RM.

Match OpenRM's virtual BAR2 setup by initializing bootstrapped BAR2 PTEs
as sparse on MMUs supporting NVKM_VMM_PAGE_SPARSE (GM200+) and restoring
unmapped BAR2 PTEs to sparse instead of invalid.

Fixes: 4ffab70118f ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Reported-by: Ramon Meireles da Silva <ramon.meireles32@gmail.com>
Closes: https://lore.kernel.org/nouveau/CAN-h+BK7BQqChriPBuq4dwcYq3wiSLLRTTcyuvnLZZT4LjT=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac4625936ec7 100644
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
@@ -1948,7 +1954,13 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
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
 
-- 
2.56.1

