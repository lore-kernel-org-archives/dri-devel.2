Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5923D606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Jm1ny4dF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CBA110FC39;
	Tue,  8 Dec 2026 15:44:20 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6907110EB2D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 13:31:20 +0000 (UTC)
Received: from user.localdomain (unknown [223.80.110.101])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e3de7;
 Fri, 4 Dec 2026 21:31:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: zhenyuw.linux@gmail.com
Cc: zhi.wang.linux@gmail.com, jani.nikula@linux.intel.com,
 joonas.lahtinen@linux.intel.com, rodrigo.vivi@intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ping.a.gao@intel.com, intel-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.auld@intel.com, thomas.hellstrom@linux.intel.com
Subject: [PATCH 0/2] drm-i915: Fix resource lifetime and error-unwind issues
Date: Fri,  4 Dec 2026 21:31:10 +0800
Message-Id: <20261204133112.1953285-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa241407e3203a2kunm2a13d2ba44870
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHU9JVk1JTEpDSU1PT0IZTVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
 NNQlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=Jm1ny4dFoDUl+U13H1AYsdUxQrMpgLmkjeiZAqCs88hc9pRPyMWVAv/YWxdCq2rBejkXH3k3FpqOyQn3eHfLT14ruX7HLfBPQ85ZSljEBlmC9KvuUg13kf6uYhagK345dm1Kh9c+lDuDuSZL+kSm7HNVAKKdZBUYkkvpCDL/vVY=;
 c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1; 
 bh=LmUALEwh9JyuEF5s9RZiqkSgBujo2lCfa1J9IbBmjFc=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the resource lifetime and error-unwind issues described in the
individual patches.

The changes were statically audited against Linux 7.3-rc7 (24a19b953e2a).
Target object build results and limitations are recorded in the accompanying
review manifest; no runtime or hardware test is claimed.


Tian Xuechen (2):
  drm/i915/gvt: Fix potential GGTT leak on scratch tree failure
  drm/i915/selftests: Fix potential instance ID leak

 drivers/gpu/drm/i915/gvt/gtt.c               |  9 +++++++-
 drivers/gpu/drm/i915/selftests/mock_region.c | 22 ++++++++++++++++----
 2 files changed, 26 insertions(+), 5 deletions(-)


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
