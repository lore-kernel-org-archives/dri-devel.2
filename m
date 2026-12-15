Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D9F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X4tDJVfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 059EE10E852;
	Tue, 15 Dec 2026 15:33:55 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 5669910E852
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:33:48 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2EE5F143D;
 Tue, 15 Dec 2026 07:33:45 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5FDF73F632;
 Tue, 15 Dec 2026 07:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797348827; bh=SOtffnv9yeu6ENvfkUgkw3tgRurqFH/8MVWT7KzI3jg=;
 h=From:To:Cc:Subject:Date:From;
 b=X4tDJVfiWU9Q6PZgbD2JiY7sGqeeHnrZeKfjSbJSO+Y8epi+WBzY5EPfx7bl/xchQ
 MhewDPRD8qaP9ViFLOC9n/6QJFEZ8Qs4vmhf+kSCxbDClfM40k8G6IVYkctIb+rUsR
 ra04EpXqud+Ou0hEWtR2Hca5RgflNogeFWt+d20Q=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/panthor: Don't disclose the fault physical address.
Date: Tue, 15 Dec 2026 15:33:39 +0000
Message-ID: <20261215153339.509670-1-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPU_FAULTADDRESS register contains the physical address of
the instruction that caused a global fault. Printing that
in the kernel log is a security issue.

In addition, on GPUs before v15 the information reported when
a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
should not be trusted.

Fix for CVE-2025-14818.

Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")
Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
Changes in v3:
- Use a switch instead of bit mask, as pointed out by sashiko.
- Link to v2: https://lore.kernel.org/dri-devel/20261215141602.489845-1-liviu.dudau@arm.com

Changes in v2:
- Don't read the address at all, printing it is a security issue anyway
- Add a mask with the expected types of faults, print a warning if
  we see other types.
- Link to v1: https://lore.kernel.org/dri-devel/20261211174144.259762-1-liviu.dudau@arm.com

---
 drivers/gpu/drm/panthor/panthor_gpu.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cdea..ea9cb9b53e1e7 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -102,11 +102,20 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
 
 	if (status & GPU_IRQ_FAULT) {
 		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
-		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
-
-		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
-			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
-			 address);
+		u32 exception_type = fault_status & 0xFF;
+
+		switch (exception_type) {
+		case DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT:
+		case DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT:
+		case DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT:
+		case DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT:
+			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
+			break;
+		default:
+			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
+				 fault_status, panthor_exception_name(ptdev, exception_type));
+		}
 	}
 	if (status & GPU_IRQ_PROTM_FAULT)
 		drm_warn(&ptdev->base, "GPU Fault in protected mode\n");
-- 
2.56.1

