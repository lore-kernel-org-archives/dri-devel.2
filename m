Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597AE606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YapBzy7q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6715710EB2B;
	Sat, 12 Dec 2026 09:32:10 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C59B10E353
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dA
 gl4FR6NenAGFQyGJAhgtVAxgP9FUjrJ6lO2719xZ4=; b=YapBzy7q7Ta1IQ+Yn9
 mLra6iyomMjkNA4syn1WzXxDnPA/rM7jNHRTKjOw0fnoGQyqc9Cej2U4LVCzkDlb
 v6PZTpN2hI1TDoVF+pIISotabFEgZJKjgalmpO0J7eUKtcdIReda/4BL4bVQoYMw
 JACW60Amz0uzZHFp/HUbW/c8Q=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgD3RKSQ_BxrGDRTLQ--.50093S2;
 Sat, 12 Dec 2026 15:49:50 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH 2/2] accel/amdxdna: Hold carveout->lock in amdxdna_get_cbuf()
 error path
Date: Sat, 12 Dec 2026 15:49:34 +0800
Message-ID: <20261212074934.176774-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212074548.176094-1-yyymoon3@163.com>
References: <20261212074548.176094-1-yyymoon3@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgD3RKSQ_BxrGDRTLQ--.50093S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw1fur1kWw4xXrWrGr1rWFg_yoW8Cw4kpF
 43Kry5Crs8Gr18u3y8tw1Uu3y8ua1Ska1rKayfWa1fAF98AFnrX3y3CFyfKr4kKa4xGr43
 ur9xtry8ZF1qyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-AwrUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9h9Iamsc-J84YwAA3E
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziyue Luo <yyymoon3@163.com>

All operations on carveout->mm are protected by carveout->lock, as done
around drm_mm_insert_node_generic() in amdxdna_get_cbuf() and around
drm_mm_remove_node() in amdxdna_cbuf_release().

However, if dma_buf_export() fails in amdxdna_get_cbuf(), the
remove_node error path calls drm_mm_remove_node(&cbuf->node) without
holding carveout->lock. Because amdxdna_drm_create_bo_ioctl() calls
amdxdna_get_cbuf() without external serialization, this can race with
concurrent carveout allocations or releases and corrupt carveout->mm.

Acquire and release carveout->lock around drm_mm_remove_node() in the
remove_node error path.

Fixes: 3cc5d7a59519 ("accel/amdxdna: Add carveout memory support for non-IOMMU systems")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including amdxdna_drm_create_bo_ioctl()
calling amdxdna_get_cbuf() without external serialization on carveout->mm)
were manually traced and verified against drm-misc-fixes and torvalds/linux.
Compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

 drivers/accel/amdxdna/amdxdna_cbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_cbuf.c b/drivers/accel/amdxdna/amdxdna_cbuf.c
index b82646594..c2a123e57 100644
--- a/drivers/accel/amdxdna/amdxdna_cbuf.c
+++ b/drivers/accel/amdxdna/amdxdna_cbuf.c
@@ -272,7 +272,9 @@ struct dma_buf *amdxdna_get_cbuf(struct drm_device *dev, size_t size, u64 alignm
 	return dbuf;
 
 remove_node:
+	mutex_lock(&carveout->lock);
 	drm_mm_remove_node(&cbuf->node);
+	mutex_unlock(&carveout->lock);
 free_cbuf:
 	kfree(cbuf);
 out:
-- 
2.53.0

