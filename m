Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C4606B963
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=JU+nQVcH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A4A9113323;
	Thu, 17 Dec 2026 18:49:31 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F0361132AB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
Received: from localhost.localdomain (unknown [121.15.210.154])
 by smtp.qiye.163.com (Hmail) with ESMTP id 715572bb4;
 Fri, 18 Dec 2026 02:49:18 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 2/4] misc: fastrpc: prevent 64-bit overflow in
 fastrpc_get_payload_size()
Date: Fri, 18 Dec 2026 02:49:14 +0800
Message-ID: <20261217184916.26987-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
References: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa285565a5c03a1kunm278146ac9e0c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSBoYVkpDSEJMHxpLTkpKHlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
 NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=JU+nQVcHsOrFKqZdeQ8f6Hjgy/4brmABwXVYZ+2qoQp6ERBYBe3DFLd4i+3B6sYhoRBf/2ufmJdGoz97ltaaxlZBivMEk/tOy6YSlSUyUxlTHRvTkRDhMn15BXIQc1bRTG9gxgnj7D9DmGRIlDJkRvOED2C8ZhqSa+fAPzR5OZ4=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=u8ONhVSGmg/jnVoKWQxU8xSZ008tnUF62hos7wjv6xI=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_get_buff_overlaps() computes end = ptr + length without
checking for u64 wraparound, and fastrpc_get_payload_size() accumulates
inline invoke argument lengths and FASTRPC_ALIGN padding in a u64
without overflow checks. Crafted inline arguments in
FASTRPC_IOCTL_INVOKE can wrap pkt_size to a small value (smaller than
metalen), causing fastrpc_get_args() to allocate an undersized payload
buffer and underflow rlen = pkt_size - metalen. The subsequent
rlen < mlen check is bypassed, leading to an out-of-bounds kernel write
in copy_from_user() on the input path or an out-of-bounds kernel read
in copy_to_user() on the output path.

In addition, fastrpc_get_args() stored mlen in a signed int, subtracted
alignment padding from rlen without checking rlen first, and jumped to
bail with err == 0 when rlen < mlen.

Reject ptr + length overflow in fastrpc_get_buff_overlaps(), free the
context allocations (including ctx->args) on failure in
fastrpc_context_alloc(), use overflow-checked arithmetic in
fastrpc_get_payload_size() returning 0 on overflow, reject
pkt_size < metalen in fastrpc_get_args(), widen mlen to u64, and return
-EINVAL if remaining payload space is insufficient.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v3:
- Rebase onto linux-next (next-20261216) and free ctx->args on
  fastrpc_get_buff_overlaps() failure in fastrpc_context_alloc().

 drivers/misc/fastrpc.c | 49 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 633af3156..a3a9550e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -25,6 +25,7 @@
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <uapi/misc/fastrpc.h>
 #include <linux/of_reserved_mem.h>
+#include <linux/overflow.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/bitops.h>
@@ -726,14 +727,17 @@ static int olaps_cmp(const void *a, const void *b)
 	return st == 0 ? ed : st;
 }
 
-static void fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
+static int fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 {
 	u64 max_end = 0;
 	int i;
 
 	for (i = 0; i < ctx->nbufs; ++i) {
 		ctx->olaps[i].start = ctx->args[i].ptr;
-		ctx->olaps[i].end = ctx->olaps[i].start + ctx->args[i].length;
+		if (check_add_overflow(ctx->olaps[i].start,
+				       ctx->args[i].length,
+				       &ctx->olaps[i].end))
+			return -EINVAL;
 		ctx->olaps[i].raix = i;
 	}
 
@@ -760,6 +764,8 @@ static void fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 			max_end = ctx->olaps[i].end;
 		}
 	}
+
+	return 0;
 }
 
 static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
@@ -802,7 +808,14 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 			return ERR_PTR(-ENOMEM);
 		}
 		memcpy(ctx->args, args, ctx->nscalars * sizeof(*args));
-		fastrpc_get_buff_overlaps(ctx);
+		ret = fastrpc_get_buff_overlaps(ctx);
+		if (ret) {
+			kfree(ctx->args);
+			kfree(ctx->olaps);
+			kfree(ctx->maps);
+			kfree(ctx);
+			return ERR_PTR(ret);
+		}
 	}
 
 	/* Released in fastrpc_context_put() */
@@ -1113,13 +1126,21 @@ static u64 fastrpc_get_payload_size(struct fastrpc_invoke_ctx *ctx, int metalen)
 	size = ALIGN(metalen, FASTRPC_ALIGN);
 	for (oix = 0; oix < ctx->nbufs; oix++) {
 		int i = ctx->olaps[oix].raix;
+		u64 mlen;
 
 		if (ctx->args[i].fd == 0 || ctx->args[i].fd == -1) {
-
-			if (ctx->olaps[oix].offset == 0)
+			if (ctx->olaps[oix].offset == 0) {
+				if (size > U64_MAX - (FASTRPC_ALIGN - 1))
+					return 0;
 				size = ALIGN(size, FASTRPC_ALIGN);
+			}
 
-			size += (ctx->olaps[oix].mend - ctx->olaps[oix].mstart);
+			if (check_sub_overflow(ctx->olaps[oix].mend,
+					       ctx->olaps[oix].mstart, &mlen))
+				return 0;
+
+			if (check_add_overflow(size, mlen, &size))
+				return 0;
 		}
 	}
 
@@ -1179,6 +1200,8 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 	metalen = fastrpc_get_meta_size(ctx);
 	pkt_size = fastrpc_get_payload_size(ctx, metalen);
+	if (pkt_size < metalen)
+		return -EINVAL;
 
 	err = fastrpc_create_maps(ctx);
 	if (err)
@@ -1206,7 +1229,7 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 	ctx->rpra = rpra;
 
 	for (oix = 0; oix < ctx->nbufs; ++oix) {
-		int mlen;
+		u64 mlen;
 
 		i = ctx->olaps[oix].raix;
 		len = ctx->args[i].length;
@@ -1240,14 +1263,22 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 		} else {
 
 			if (ctx->olaps[oix].offset == 0) {
-				rlen -= ALIGN(args, FASTRPC_ALIGN) - args;
+				u64 pad = ALIGN(args, FASTRPC_ALIGN) - args;
+
+				if (rlen < pad) {
+					err = -EINVAL;
+					goto bail;
+				}
+				rlen -= pad;
 				args = ALIGN(args, FASTRPC_ALIGN);
 			}
 
 			mlen = ctx->olaps[oix].mend - ctx->olaps[oix].mstart;
 
-			if (rlen < mlen)
+			if (rlen < mlen) {
+				err = -EINVAL;
 				goto bail;
+			}
 
 			rpra[i].buf.pv = args - ctx->olaps[oix].offset;
 			pages[i].addr = ctx->buf->dma_addr -
-- 
2.34.1

