Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACC9606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/TqhrOR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E79C910E439;
	Sat, 12 Dec 2026 01:01:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECABB10E439
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 01:01:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A509540877;
 Sat, 12 Dec 2026 01:01:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F42321F00936;
 Sat, 12 Dec 2026 01:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797037262;
 bh=WWBZjbdF1+2Trbdim0Gq2oJAEBx3OUmSATjCrhKqfUg=;
 h=From:To:Cc:Subject:Date;
 b=B/TqhrORtyL4hRUWe9WL0VIJP6ysPRLhtWNk1xQl4oLiA8ft8mIy0Su34IQjtTISE
 jtcP+JVY8Mz6nA7ucpx76J58hZ/apF83yM+Q647jl02eLGrj1MtQW91QfyQtHtCY16
 8oKRwQYvHbxOkvA9xSXqSMIU7eNfUbT6vVLnnzhrykO5X+/Isib2GMkKkgAqgQSyHA
 1foehsyAhoRY8PKn35fNzXKS/zhyngr+vtKS96KdxO9w2DiBfWX2wf2CNJkip01TJy
 pkUxWZfr78QgCSa4O13RJOPI0ekhbXBllUn8Z1GoMwyjd5EQD+PtE0eR/vWufvlCEQ
 TGNZgVZx0wCnA==
From: Danilo Krummrich <dakr@kernel.org>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH drm-rerere] nightly.conf: add drm-misc for-linux-next
Date: Sat, 12 Dec 2026 01:59:32 +0100
Message-ID: <20261212010057.3459102-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add drm-misc's for-linux-next branch after all -next-fixes inputs so the
unified drm-for-linux-next follows the tree's own branch selection.

The regular drm-misc-next entry is merged after the linux-next
checkpoint.  An explicit for-linux-next entry is therefore needed to
include drm-misc-next in drm-for-linux-next while the tree is open, as
described in [1].

Link: https://lore.kernel.org/dri-devel/DMW50R7OLMBC.2937FMZK59SIH@kernel.org/ [1]
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 nightly.conf | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nightly.conf b/nightly.conf
index 1479e7b58d1e..25d998802c16 100644
--- a/nightly.conf
+++ b/nightly.conf
@@ -116,6 +116,7 @@ drm_tip_config=(
 	"drm-xe			drm-xe-next-fixes"
 	"drm-amdgpu		drm-amdgpu-next-fixes"
 
+	"drm-misc		for-linux-next"
 	"drm-rust		for-linux-next"
 
 	"drm-misc		drm-misc-next"
-- 
2.56.1

