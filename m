Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90574606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BDS/UZ5Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC3A710EA33;
	Sat, 12 Dec 2026 09:32:09 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6136910E0BD
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s6
 2BjG3IJRt9N6yfWfVzFA14z9L11Td/k6Y+5xpeEDo=; b=BDS/UZ5ZorruH2H8h6
 jHu7+NN1JNhtKUy7T1MnJqdP3f3sH7DkoLKwEC6dPz1vLz9B/l1YDUMIDhC+Si39
 +S5DOcD/E/9bV5HRmsottc1yDxlA5XH4CxWuHCQvR0H7jcJ1OhpfgSuQxSkRgO7W
 4merCsmtH2CSJyBUKr9eMwXyY=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAXKpSQ6Bxr5ZhILQ--.48171S2;
 Sat, 12 Dec 2026 14:24:21 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Fix hwctx use-after-free in
 amdxdna_cmd_submit()
Date: Sat, 12 Dec 2026 14:24:13 +0800
Message-ID: <20261212062413.162082-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAXKpSQ6Bxr5ZhILQ--.48171S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1UCw43AFWkAw15XFyxZrb_yoW8tw15pF
 W7CrW3ArZ8Jr109a12kr4DCrWxAayYv3yUWwn5Gw43ZFykZF1DW343AryFqF4DGw1xCrsr
 ursxt3s8Ar1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-TmsUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9RVBY2sc6JUe4wAA31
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

In amdxdna_cmd_submit(), trace_amdxdna_debug_point(hwctx->name, *seq,
"job pushed") is called right after srcu_read_unlock(&client->hwctx_srcu,
idx).

Once srcu_read_unlock() returns, a concurrent
DRM_IOCTL_AMDXDNA_DESTROY_HWCTX ioctl running amdxdna_hwctx_destroy_rcu()
can pass synchronize_srcu(), tear down the hardware context, and free both
hwctx->name and hwctx. Tracing hwctx->name after unlocking SRCU therefore
causes a use-after-free.

Move trace_amdxdna_debug_point() before srcu_read_unlock(), matching
amdxdna_drm_wait_cmd_ioctl(). trace_amdxdna_debug_point() is non-sleeping
and safe inside the SRCU read-side critical section.

Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including amdxdna_hwctx_destroy_rcu()
freeing hwctx->name and hwctx after synchronize_srcu(), and the tracepoint
being safe inside the SRCU read-side critical section) were manually traced
and verified against drm-misc-fixes and torvalds/linux. Compile-tested on
x86_64 with W=1 and checked with Sparse (C=2); no hardware runtime testing
was performed.

 drivers/accel/amdxdna/amdxdna_ctx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
index 888e857ec..0a8ac086b 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.c
+++ b/drivers/accel/amdxdna/amdxdna_ctx.c
@@ -659,6 +659,8 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
 	if (ret)
 		goto put_fence;
 
+	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
+
 	/*
 	 * The amdxdna_hwctx_destroy_rcu() will release hwctx and associated
 	 * resource after synchronize_srcu(). The submitted jobs should be
@@ -666,7 +668,6 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
 	 * For here we can unlock SRCU.
 	 */
 	srcu_read_unlock(&client->hwctx_srcu, idx);
-	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
 
 	return 0;
 
-- 
2.53.0

