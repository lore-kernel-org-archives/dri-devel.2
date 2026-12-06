Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DAF606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvQQNREH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAB8610E3A6;
	Sun,  6 Dec 2026 16:14:09 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 484B810E3A6
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pY
 1JUBX248S2xsdeka2KMSYLU7bHXJb9U8IMzGsLpvc=; b=lvQQNREHXqC99KfFUL
 MWfv0dTkHvL0ItoThHIssRZ8zYa5mOcJlcnoHrzfo+5GDhJrAM5wDvNQ2BthMGfT
 3bPuMftpDVu+Tj/gu6XbNaj6W1hFM7PXZPQq4waZALOC7NRDfmDhhS4fgsY4GwtX
 zVGEpnH2vp7X3yqsgedumOzWk=
Received: from localhost.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgDXHyKmiRVr4oalJg--.48240S2;
 Mon, 07 Dec 2026 00:13:29 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: thierry.reding@kernel.org, mperttunen@nvidia.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, jonathanh@nvidia.com, digetx@gmail.com
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] drm/tegra: Fix a reference leak in
 host1x_reloc_copy_from_user()
Date: Mon,  7 Dec 2026 00:13:25 +0800
Message-Id: <20261206161325.3612749-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgDXHyKmiRVr4oalJg--.48240S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jw13Jr13Zry3Zw4kXryUAwb_yoWDWFc_WF
 18ur1kW3sruF4qy3WYya13ZrWIy3ZY9Fs3Za1Igayft3yUuF10q3yq9r43ur17Wa1xAFnr
 A34xXF43KFnxKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRKSdyUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gmsG2sViakA+gAA30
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tegra_gem_lookup() takes a reference on cmdbuf. If the target lookup
fails, the reference is not dropped and tegra_drm_submit() does not
add the command buffer to its cleanup list, making it a leak. Drop the
command buffer reference when the target lookup fails.

Fixes: ec73c4cfe7de ("drm/tegra: Prevent BOs from being freed during job submission")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/gpu/drm/tegra/drm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 324480c87fb1..6814a8d4f164 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -159,8 +159,10 @@ static int host1x_reloc_copy_from_user(struct host1x_reloc *dest,
 		return -ENOENT;
 
 	dest->target.bo = tegra_gem_lookup(file, target);
-	if (!dest->target.bo)
+	if (!dest->target.bo) {
+		host1x_bo_put(dest->cmdbuf.bo);
 		return -ENOENT;
+	}
 
 	return 0;
 }
-- 
2.25.1

