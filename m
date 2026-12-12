Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD5C606A329
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nlobdxxb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6088A10E483;
	Sat, 12 Dec 2026 09:32:09 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE1C810E353
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r5
 x8rSrGPjqEYEw3Mnhjw3DUCu7gnQ9Luw4RrKbOEF0=; b=nlobdxxb7be79RX9uM
 LzZG0KRGVWLefsUO0DFGqlvOkL8CU9iXtoARp11wPjQvgxOk4gAoiyBfZEylDJfI
 VHG25BaRLmMdwIjDNt7Hjeq3ir9+KjR0IPgT8W0d6bgw+c2hypxLy5gFUnZ0QagB
 wN1XIhA78efN29/QEgf1jgdxQ=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnj9Gw+xxr0i0KPQ--.12254S2; 
 Sat, 12 Dec 2026 15:46:01 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>
Subject: [PATCH 0/2] accel/amdxdna: Fix locking issues in amdxdna_cbuf
Date: Sat, 12 Dec 2026 15:45:46 +0800
Message-ID: <20261212074548.176094-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnj9Gw+xxr0i0KPQ--.12254S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr15AF1UJr1xur4ktr1DJrb_yoWDZwc_u3
 4rW34xG34Utr4fWF43ZrnYg3sIkFW2gr1kWa4q9Fy7Z34fAF4Yqas3uFWkXw10vF4xJFW7
 XFyDtr4fJasrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtlksUUUUUU==
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9hkPMWsc+7ksywAA3D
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziyue Luo <yyymoon3@163.com>

This series fixes two locking issues in the carveout buffer allocator in
drivers/accel/amdxdna/amdxdna_cbuf.c:

1. Use dma_buf_vmap_unlocked() and dma_buf_vunmap_unlocked() in
   amdxdna_cbuf_clear() so dbuf->resv is properly locked before calling
   dma_buf_vmap()/dma_buf_vunmap().
2. Hold carveout->lock around drm_mm_remove_node() in the remove_node
   error path of amdxdna_get_cbuf().

Note: These issues were identified during an AI-assisted static code
audit. The full call chains and preconditions were manually traced and
verified against drm-misc-fixes and torvalds/linux. Both patches were
compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

Ziyue Luo (2):
  accel/amdxdna: Use unlocked dma-buf vmap in amdxdna_cbuf_clear()
  accel/amdxdna: Hold carveout->lock in amdxdna_get_cbuf() error path

 drivers/accel/amdxdna/amdxdna_cbuf.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.53.0

