Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0F2606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=AfHWCznx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6C6F10FD3A;
	Tue,  8 Dec 2026 17:04:21 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE7E210FD34
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 17:04:11 +0000 (UTC)
Received: from localhost.localdomain (unknown [121.15.210.154])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702efd098;
 Wed, 9 Dec 2026 01:04:09 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/4] misc: fastrpc: harden DSP response handling against
 malformed responses
Date: Wed,  9 Dec 2026 01:04:04 +0800
Message-ID: <20261208170408.51847-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2569cd71f03a1kunm39e22d45a222
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaThgdVhpOSxkZTR8dGUJOT1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=AfHWCznx5S4oljFnHbVtWAgX4wxOJUOzXnrwnrynSnb6149wKSvLzstqfSJ/kMQ0UZKq26ykvR63fGPMGZ4dstx5VL2xlEEOJcOZE0IvMpvPJnBIAzrZQeN9I5kPt09Xsj3qXViio1xQrVZsMvA9x6ZJHvyS4CaMxQTW2UatR4I=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=FNCpVAV6nHkXbsVMhO7LImZjOyxJnONh08epmnz3tPI=;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series hardens drivers/misc/fastrpc.c against malformed, duplicate,
or malicious responses from the remote DSP over rpmsg and shared invoke
payload memory:

1. Validate inline output buffer pointers and lengths read from the
   DSP-writable payload buffer in fastrpc_put_args() using READ_ONCE(),
   preventing arbitrary kernel memory disclosure (via crafted
   rpra[i].buf.pv) and kernel stack/heap out-of-bounds writes on
   kernel-initiated RPCs (via rpra[i].buf.len > ctx->args[i].length).
2. Restrict cleanup_fdlist in fastrpc_put_args() to DSP-owned DMA handle
   maps (i >= ctx->nbufs) via an atomic claim under fl->lock and remove
   the unsynchronized take_ref=false lookup path, preventing DSP-triggered
   double-put / use-after-free on buffer or MEM_MAP mappings and
   duplicate fdlist entries.
3. Track in-flight DSP responses with ctx->rsp_pending under cctx->lock
   across fastrpc_invoke_send() and fastrpc_rpmsg_callback(), preventing
   duplicate or premature rpmsg responses from double-putting ctx (and
   closing the post-unlock UAF window in fastrpc_rpmsg_callback()) while
   preserving polling mode.
4. Track wait interruption/timeout explicitly in fastrpc_internal_invoke()
   so a DSP returning -ETIMEDOUT or -ERESTARTSYS in rsp->retval (or a
   failed rpmsg_send()) cannot bypass ctx cleanup, exhaust all 255
   cctx->ctx_idr slots, or drain fl->mmaps into invoke_interrupted_mmaps.

Note: Patch 1 modifies the output copy loop in fastrpc_put_args() in the
same region as patch 3 of our concurrent userspace-input validation series
([PATCH v2 0/4],
https://lore.kernel.org/linux-arm-msm/20261208132907.25686-1-hujt25@mail2.sysu.edu.cn/).
This series is based independently on mainline master for clean testing,
and we are happy to rebase either series once the other lands.

Juntao Hu (4):
  misc: fastrpc: validate output buffer bounds in fastrpc_put_args()
  misc: fastrpc: restrict fdlist cleanup to DSP-owned DMA handles
  misc: fastrpc: prevent duplicate or premature responses in rpmsg
    callback
  misc: fastrpc: do not treat DSP return values as interrupted invokes

 drivers/misc/fastrpc.c | 139 ++++++++++++++++++++++++++++++++---------
 1 file changed, 108 insertions(+), 31 deletions(-)

-- 
2.34.1

