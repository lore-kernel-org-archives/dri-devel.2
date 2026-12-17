Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60091606B963
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=KpAvwcFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD27E1132AB;
	Thu, 17 Dec 2026 18:49:30 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FC30113329
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
Received: from localhost.localdomain (unknown [121.15.210.154])
 by smtp.qiye.163.com (Hmail) with ESMTP id 715572bb8;
 Fri, 18 Dec 2026 02:49:19 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 3/4] misc: fastrpc: exclude mapped buffers from inline
 overlap calculation
Date: Fri, 18 Dec 2026 02:49:15 +0800
Message-ID: <20261217184916.26987-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
References: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa285565c4f03a1kunm278146ac9e0d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHktPVk0dSU5PGk1CSh5LSFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
 NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=KpAvwcFP3H8mlpPoNP3j/kt5oa3aQMuMgCzndaja9DExw6WJElcNcYXGxvbMHJXtNBfElmmC/VkqQs+82ypYGR7gp0RVfuEJ/gjR6YPkhTIdnII5zZh7JCgay/xXamVaeWMNBQP8RTB5xAF7RaQHdIElh5NNMBAJS3+VsOaJeuU=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=/gB96utGJy7pB2fHBxGXXGWSYVfetMMUobFSX2wuDa0=;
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

fastrpc_get_buff_overlaps() merges user address ranges across all
invoke arguments without distinguishing dma-buf-backed ("mapped",
fd != 0 && fd != -1) arguments from inline arguments. However,
fastrpc_get_payload_size() only reserves payload space for inline
arguments because mapped arguments are not copied into the invoke
payload buffer.

When an inline argument overlaps a mapped argument's user virtual
address range, the mapped argument inflates olaps[oix].offset without
contributing any bytes to the payload buffer. fastrpc_get_args() then
computes rpra[i].buf.pv = args - olaps[oix].offset before
ctx->buf->virt and performs an out-of-bounds kernel write via
copy_from_user() (or out-of-bounds read in fastrpc_put_args()).

Skip mapped and zero-length arguments when computing inline overlap
offsets in fastrpc_get_buff_overlaps() and payload size in
fastrpc_get_payload_size(), while retaining all raix entries for
iteration. Also verify inline copy spans remain within the inline
payload region [ctx->buf->virt + metalen, ctx->buf->virt + pkt_size)
in fastrpc_get_args(), and in fastrpc_put_args() read rpra[i].buf.pv
and rpra[i].buf.len with READ_ONCE() and validate both against the
inline payload region (excluding the metadata header) and
ctx->args[i].length.

Fixes: 25e8dfb83cda ("misc: fastrpc: take into account of overlapping buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v3 (addressing Sashiko AI review feedback):
- Use READ_ONCE() when reading rpra[i].buf.pv and rpra[i].buf.len in
  fastrpc_put_args() to prevent compiler reloads against DSP-writable
  DMA memory.
- Exclude the metadata header from buf_start in fastrpc_put_args() by
  adding fastrpc_get_meta_size(ctx), and bound len by ctx->args[i].length.
- Skip zero-length inline arguments in fastrpc_get_payload_size() to match
  fastrpc_get_buff_overlaps() and fastrpc_get_args().

Changes in v2:
- Update Fixes tag to 25e8dfb83cda ("misc: fastrpc: take into account of
  overlapping buffers").
- Compare rpra[i].buf.pv as u64 in fastrpc_put_args() for 32-bit safety.

 drivers/misc/fastrpc.c | 49 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index a3a9550e6..52472e61d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -733,17 +733,27 @@ static int fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 	int i;
 
 	for (i = 0; i < ctx->nbufs; ++i) {
+		ctx->olaps[i].raix = i;
+		if ((ctx->args[i].fd != 0 && ctx->args[i].fd != -1) ||
+		    !ctx->args[i].length)
+			continue;
+
 		ctx->olaps[i].start = ctx->args[i].ptr;
 		if (check_add_overflow(ctx->olaps[i].start,
 				       ctx->args[i].length,
 				       &ctx->olaps[i].end))
 			return -EINVAL;
-		ctx->olaps[i].raix = i;
 	}
 
 	sort(ctx->olaps, ctx->nbufs, sizeof(*ctx->olaps), olaps_cmp, NULL);
 
 	for (i = 0; i < ctx->nbufs; ++i) {
+		int raix = ctx->olaps[i].raix;
+
+		if ((ctx->args[raix].fd != 0 && ctx->args[raix].fd != -1) ||
+		    !ctx->args[raix].length)
+			continue;
+
 		/* Falling inside previous range */
 		if (ctx->olaps[i].start < max_end) {
 			ctx->olaps[i].mstart = max_end;
@@ -1128,7 +1138,8 @@ static u64 fastrpc_get_payload_size(struct fastrpc_invoke_ctx *ctx, int metalen)
 		int i = ctx->olaps[oix].raix;
 		u64 mlen;
 
-		if (ctx->args[i].fd == 0 || ctx->args[i].fd == -1) {
+		if ((ctx->args[i].fd == 0 || ctx->args[i].fd == -1) &&
+		    ctx->args[i].length) {
 			if (ctx->olaps[oix].offset == 0) {
 				if (size > U64_MAX - (FASTRPC_ALIGN - 1))
 					return 0;
@@ -1280,7 +1291,18 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 				goto bail;
 			}
 
+			if (ctx->olaps[oix].offset >
+			    args - ((uintptr_t)ctx->buf->virt + metalen)) {
+				err = -EINVAL;
+				goto bail;
+			}
+
 			rpra[i].buf.pv = args - ctx->olaps[oix].offset;
+			if (len > (uintptr_t)ctx->buf->virt + pkt_size -
+				  rpra[i].buf.pv) {
+				err = -EINVAL;
+				goto bail;
+			}
 			pages[i].addr = ctx->buf->dma_addr -
 					ctx->olaps[oix].offset +
 					(pkt_size - rlen);
@@ -1345,6 +1367,9 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 	struct fastrpc_user *fl = ctx->fl;
 	struct fastrpc_map *mmap = NULL;
 	u64 *fdlist = ctx->fdlist;
+	u64 buf_virt = (uintptr_t)ctx->buf->virt;
+	u64 buf_start = buf_virt + fastrpc_get_meta_size(ctx);
+	u64 buf_end = buf_virt + ctx->buf->size;
 	int i, inbufs;
 	int ret = 0;
 
@@ -1352,17 +1377,29 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 
 	for (i = inbufs; i < ctx->nbufs; ++i) {
 		if (!ctx->maps[i]) {
-			void *src = (void *)(uintptr_t)rpra[i].buf.pv;
+			u64 src = READ_ONCE(rpra[i].buf.pv);
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
-			u64 len = rpra[i].buf.len;
+			u64 len = READ_ONCE(rpra[i].buf.len);
+
+			if (!len)
+				continue;
+
+			if (len > ctx->args[i].length ||
+			    src < buf_start || src > buf_end ||
+			    len > buf_end - src) {
+				ret = -EINVAL;
+				goto cleanup_fdlist;
+			}
 
 			if (!kernel) {
-				if (copy_to_user((void __user *)dst, src, len)) {
+				if (copy_to_user((void __user *)dst,
+						 (void *)(uintptr_t)src,
+						 len)) {
 					ret = -EFAULT;
 					goto cleanup_fdlist;
 				}
 			} else {
-				memcpy(dst, src, len);
+				memcpy(dst, (void *)(uintptr_t)src, len);
 			}
 		}
 	}
-- 
2.34.1

