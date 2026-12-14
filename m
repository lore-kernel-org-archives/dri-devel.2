Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49136606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 05:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCpwEQ0L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3C1F10E1E3;
	Mon, 14 Dec 2026 05:46:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AB8810E7C9;
 Mon, 14 Dec 2026 05:46:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B49ED40F02;
 Mon, 14 Dec 2026 05:46:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797227211;
 b=nmlTR4mLMR7ZO/1TnzKUR9P8caNfZdekyaaNO8BBFAS8aQwmxeHESNtLmkWXOT+ocsot
 222BnoeMGRTEfvoA38cIdxoIwGQDWCitIEGNYCEf6vxPjKYF4QBk9ZX74KpPAnzCB2c1o
 xruhYikL/b/MpOmDxvmc7cN6M4OPO6ZAWNuJqhh0aGRSI+Z0T1NYu4yBNYNKIbhWYkX7F
 u1Vl1+gMbOItFcCXPWSVkxaxQS+pcc2yrQrkKSjT+KTjIwzCmUroThTZgWsWknhQpBpmT
 GVaBV57edoK4shutuXUgdWLPCgpW3R9QVTNjuj3vzLQTYzE3Jf/FjaXE8UjIlObob9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797227211;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=Y8H31bYdsjE+2quQj44mPfGrZFVmK4FPKd3/5pEBlm0=;
 b=N9gn2gtLbTl8LmOi3b9OpdTFrODWOWN97B6Pwg1osh9Edus7xwdNv/weHszv9UBrk0gl
 zPSaFMxtCYUnF0ZqRF43cF6C5b5zdgonsEoQm3nO6ES4KjdWNsUg9kTYSwjtrxxXkkQiW
 xMBsHkEu8mKjr6Rbt6vNcHGYTY4RfnVbPHm0pK6bExKCT97mlSHpMqvDcPj9xne95VzFN
 VE7JqOLsknBmFIm/xeDulz3AnxhmitxlWI8wjp35kiSLy6Bo9547J4Db3efHu4F4jKsoe
 jEuinkvePALknBGGhhA5qXZAXKzphVM17+dU5MvTav44yz1O6iW4BhwvHrkOsK7yRGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F29051F00936;
 Mon, 14 Dec 2026 05:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797227211;
 bh=Y8H31bYdsjE+2quQj44mPfGrZFVmK4FPKd3/5pEBlm0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=jCpwEQ0LEQ8MJkiJBLziPo1kl3gpI3yQ2PQcFF7QrRBbGtsv+l6tMxdrS47BY1HzR
 uUIMLXEnlvgwnvp0Otd5MUEApDroLj+39bcahZeqBZvrLZovSBAB9q0qgu3vBgr2+7
 fZfZ/hEv3ggex4Ewey6pLfVtPzS/v4JuU8g6ioCBOxoR1j4UGr51avGj/qe4zNWKEn
 ESnhl9mHjhr6JpQqoUlLQMPBilOalQAE4qXiFgerb3Jgjpn3o43TlT0ZNgFmg+e21w
 o6BGhT4V1z2cKVITn1yF8+zgv3OxFexh9FurMKOyCXlF17oWGmGd17NdzcrKX/Uyz7
 4sTNSwv8x3BEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 81E97537F3;
 Mon, 14 Dec 2026 05:46:50 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 14 Dec 2026 05:44:59 +0000
Subject: [PATCH 6.12.y] drm/xe/oa: Zero OA buffer at allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-xeoa-612-v1-1-11b5fe7b3906@certik.com>
X-B4-Tracking: v=1; b=H4sIAFqCH2sC/zWMQQrCMBBFr1Jm7dQmlCJeRVxMkqmNSCKZKpXSu
 zuxuPv/8XgrCJfIAudmhcLvKDEnPebQgJ8o3Rhj0A+2s4OxpseFM6FOpBNTUBT6zoHqz8JjXH6
 pCwytse0HrjuXl7uzn2unmo6E0RVKfqpIOIU55wdWfvz3Ydu+qoI5kp0AAAA=
X-Change-ID: 20261214-xeoa-612-a8ead121d40b
To: stable@vger.kernel.org
Cc: krishnaiah.bommu@intel.com, tejas.upadhyay@intel.com, 
 rodrigo.vivi@intel.com, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227099; l=3050;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=gKTT4urwPjG1Cz3ysL31Z7pbbxmd9vmD3vM3QQ33IVA=;
 b=Xxki5YkfQapmszNDF0TywKcZXgkPwWQ3FNN/CarBVQyYRu3Zh7WOn7zrnFcFo3AdmizdKKkMN
 AizKQyKQxCdBhm7Ve3s05uc40f/LRErLxRY+9s2xlELD9DM5ZBTypii
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

commit fd8662823caa114a63f07222d2aa448f6ac5e864 upstream.

ttm_bo_type_kernel BOs are not guaranteed to be zeroed on allocation and
may contain data from previously freed pages. Since the OA buffer is
mmap'able by userspace, this can expose stale kernel memory contents.

Streams opened with DRM_XE_OA_PROPERTY_OA_DISABLED allocate the OA
buffer without calling xe_oa_init_oa_buffer(). Zero the buffer at
allocation to prevent information disclosure through mmap.

The existing zeroing in xe_oa_init_oa_buffer() remains necessary for
zero report-id/timestamp detection on enable/re-enable.

Fixes: 392bf22238ff ("drm/xe/oa/uapi: OA buffer mmap")
Assisted-by: LLM
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Ghimiray, Himal Prasad <himal.prasad.ghimiray@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Link: https://patch.msgid.link/20261006020314.2711762-1-krishnaiah.bommu@intel.com
Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
(cherry picked from commit 126c4c5388f9311a390b9b254a835b0cf0f55331)
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
[ adapted to 6.12.y: use bo->size ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.12.y has no xe_bo_size() helper, so the size comes from bo->size,
which holds the allocation size of this fixed, page-aligned buffer.
6.18.y took the fix as 21f41b6daf0d.

Tested on v6.12.121: allmodconfig W=1 build of drivers/gpu/drm/xe/,
base vs patched, no new warnings. x86 QEMU/KVM guests booted with
CONFIG_DRM_XE_KUNIT_TEST=y; 111 xe KUnit cases passed, 0 failed. There
was no Xe GPU, so the OA allocation and mmap path was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/gpu/drm/xe/xe_oa.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 58af9556bf2cb..f55cbb52f6dee 100644
--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -869,6 +869,13 @@ static int xe_oa_alloc_oa_buffer(struct xe_oa_stream *stream)
 	if (IS_ERR(bo))
 		return PTR_ERR(bo);
 
+	/*
+	 * ttm_bo_type_kernel BOs are not zeroed on allocation, so the buffer can
+	 * hold stale data from previously freed pages. Since the OA buffer is
+	 * mmap'able by userspace, clear it here to avoid leaking kernel memory.
+	 */
+	xe_map_memset(stream->oa->xe, &bo->vmap, 0, 0, bo->size);
+
 	stream->oa_buffer.bo = bo;
 	/* mmap implementation requires OA buffer to be in system memory */
 	xe_assert(stream->oa->xe, bo->vmap.is_iomem == 0);

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261214-xeoa-612-a8ead121d40b

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


