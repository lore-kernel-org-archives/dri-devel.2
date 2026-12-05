Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F63606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mn3EM+Fn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A960A10FBA6;
	Tue,  8 Dec 2026 15:43:17 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8728510E05E
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:42:11 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-3866a784546so2343028eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 22:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796452931; x=1797057731; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ic+PYiKpZYr13U2Xu75p/0Pvt9AZU3b87ZXr5iZzyU0=;
 b=mn3EM+FnEEMFkmvBMaXdcdNQHV/WnyBf/ANJlA7KtuGs/LyqR+wjUn77Wmx0TPpZkU
 iDZ9ER58y1xIBnzPMsr3VBhTntcRC7/38chDehxgRtEZoDfdoY7kUGOIUypeMoL5TWWf
 ywt5+POKKDugP/1Z6r1nocE97p1lr7UIlsQrsagpOYF26hkUKbEL706aWzHu+6dGOmTf
 qXvl2S0dbdiMvYF7NOOZcDSd8vups9fEJsapo+59eeRi9ijvkyoSzcEEsWKSuNnMPb4b
 wkLRypytgD7nPibBeZTzLPy0XccpqUbpc98EkyBsWf8gqyYT7LLvU/QURg1KKA7D/fIQ
 chwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452931; x=1797057731;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ic+PYiKpZYr13U2Xu75p/0Pvt9AZU3b87ZXr5iZzyU0=;
 b=SXJl7+O3HDMfqR1aPsuYubNhu9DUOUoNM7NJdGNYC5u+6lHySexYNDjMihyyFmKg3P
 MG+39FzPykdliNrs8togWeUs16OFbi+LnYIFnpaqZuiiS3ZXWQd1qQmTyA/XwAvYDW41
 +LFmeS51Rw4OS0L88sbqWI1Zm2yUyk9IkxomXrWhnNKl1/b2HTFZ/8H1NV/HqqNT39Yj
 379AT8+sBbls++aPphDf1VAY8cN/xHeIbLNtnGgSAbSB6Um+0kBI9i9RAiVIoF2wW8Xy
 yzmyouPBJaoM58z7s8MT9eXCl3aX6ZKx2mBW+cPROlOxaCFjxwjMxxlJEw8YKlxJL812
 qqfw==
X-Forwarded-Encrypted: i=1;
 AL+hErHiuAH6uGLrspHBBBh+j64d9dVTO9CUfS2Q7X3Eg7q4/zVHb/iTnmHKuGpP958aPX6Bvpw4+i8kZNk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdHl6IFdzLNbklMZfvLpW6BzU7+mdn7rqW99WHUEEcq8ynQXza
 I40Ij9O5EElSsJDd/cgKSNaGnVNBQxoqxRSdP/hr9SEB00SLKfcbtMcm
X-Gm-Gg: AZFdTZfGJy7XA9IZJmvqjMBqAunF6OU5YUS84adT0c0szfJjSu3WrdIHtJcHHWf/UZJ
 abs2oG3ev/E1Mcmtnw6copy0elW7xiisTeJW6UUO0aA0neQCQF9pTKO7CdsTCPSMTl4HkxEB8Rp
 qQqyI44ZShj8MD/azp3XvDYh2HEb5czqagXsd886U4PU0yMqqDlqvvzG83FcW31ML9lHxDWitcl
 pCdSKp7JEW6JXS0KgBAGdka5YsTja+bRyj5m8kqeie7UI1swoO6ScGDGmsp70pgT5ISApZchwqp
 oLPf4ws6ItE8JiaPeYqisLaKRPkIAvGXNN4F82GtwRZ0Zjn3sJkgRotH65VmtAFFbW1lEprfTYP
 HignO+N5xA0uHeGMKGWxd3wuhr1cJo4CivhXkCh6+FQuQN7EFqIVhujmCCaX4GScciniYZXYfMZ
 vIVbJU6YNKEQHAnl9Gjfhlddn1Mq1MyC2Jmo8UGv2YxB0rqkAoOub1Ys3cfDljGQ0D4a16Vun/E
 30ZtkOdj5jQGE0l9vnQHdIy7f3kQA1BtNciLKUuEmZztK9311bpTcyDVneTu0zoxthsNc5/Hfqk
 XagothuDN5p32wsbIdcZtn48h8oHkLFB32npx1dXTJ6ttahUVdYWhXgXTpa91ddmjZA=
X-Received: by 2002:a05:7301:1a:b0:386:959c:11ac with SMTP id
 5a478bee46e88-387520b1bb3mr4295271eec.6.1796452930635; 
 Fri, 04 Dec 2026 22:42:10 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb368sm21651355eec.10.2026.12.04.22.42.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:42:10 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Honglei Huang <honghuan@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH] drm/gpusvm: reject device pages not owned by the caller
Date: Fri,  4 Dec 2026 22:42:01 -0800
Message-Id: <20261205064202.2527445-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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

drm_gpusvm_dma_map_pages() treats every device private and device
coherent page returned by hmm_range_fault() as populated from a
drm_pagemap. It calls drm_pagemap_page_to_dpagemap(), which reads
zone_device_data as a struct drm_pagemap_zdd and dereferences
zdd->devmem_allocation->dpagemap.

That assumption does not hold for foreign pages. hmm_range_fault()
filters non-present device private entries by owner. But a present
device coherent page is reported as valid regardless of owner. A
coherent VRAM page migrated by amdkfd SVM holds a struct svm_range_bo
in zone_device_data, not a drm_pagemap_zdd. When such a page reaches
drm_gpusvm_dma_map_pages() through drm_gpusvm_get_pages(), for
example from the Xe userptr path which sets allow_mixed,
drm_pagemap_page_to_dpagemap() misreads the object type and follows a
bogus dpagemap pointer into drm_pagemap_get() and
dpagemap->ops->device_map().

Compare page_pgmap(page)->owner against
ctx->device_private_page_owner before interpreting zone_device_data.
Fail with -EOPNOTSUPP on mismatch, the same error already used for
unsupported page mixes. Device private pages keep working unchanged
since hmm_range_fault() already filters them by that owner.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    RFC: rejecting foreign device coherent pages is one option. Mapping them
    as plain system memory may be what you want instead. This needs a system
    with both an amdkfd coherent memory device and an Xe device, which I do
    not have.

 drivers/gpu/drm/drm_gpusvm.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..a5fcf4de5549 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1614,8 +1614,20 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 		order = drm_gpusvm_hmm_pfn_to_order(pfns[i], i, npages);
 		if (is_device_private_page(page) ||
 		    is_device_coherent_page(page)) {
-			struct drm_pagemap_zdd *__zdd =
-				drm_pagemap_page_zone_device_data(page);
+			struct drm_pagemap_zdd *__zdd;
+
+			/*
+			 * hmm_range_fault() reports present device coherent
+			 * pages of any owner. Only pages of our owner come
+			 * from a drm_pagemap and carry a drm_pagemap_zdd.
+			 */
+			if (page_pgmap(page)->owner !=
+			    ctx->device_private_page_owner) {
+				err = -EOPNOTSUPP;
+				goto err_unmap;
+			}
+
+			__zdd = drm_pagemap_page_zone_device_data(page);
 
 			if (!ctx->allow_mixed &&
 			    zdd != __zdd && i > 0) {

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

