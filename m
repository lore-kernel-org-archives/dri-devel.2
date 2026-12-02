Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1622606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jJNA8Vax
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55FF610E460;
	Wed,  2 Dec 2026 09:00:53 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6005C10E460
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796202045;
 bh=WPb2H0yvGsvnVGw5oH6WQzBa6s7qwAXcULQHgRuYt/I=;
 h=From:Subject:Date:To:Cc:From;
 b=jJNA8VaxEN4AdA3LEFUlCIH5eb4itbYL5zY59BEK7EK2Q1KU25tK21uY2hac7wt1P
 iSbvNz6kSQnsxCQiyW72iUgQyR+Scl9l+CAYSe/zSjQpG/cDpxLpW/v4ojyWRIL1YG
 tmHZzMbPAB7qel81ferKHFpq7NoZIBdA7IP/8ALsJw3wl8ge7LIKGixjO40QEpBdU2
 qHTAfs5rEzSOg8sHSw3QrirOTumZT16KoyRNUxo81KSv+EWzP4UtPh1GSXquCqPi+A
 kcBHzjb4bBRobWleD1Aw062EAsE0q8sBfiqLWgPkYfrDrV7vzfcp5xeppfjDotKend
 hEc6Z9S/I9h6Q==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id E9CCC17E054F;
 Wed, 02 Dec 2026 10:00:44 +0100 (CET)
From: Boris Brezillon <boris.brezillon@collabora.com>
Subject: [PATCH v3 0/2] drm/panthor: Improve job pipelining
Date: Wed, 02 Dec 2026 10:00:40 +0100
Message-Id: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WQzW6DMBCEX8XaM0b+SQigqsp7VDks9jqsEjC1K
 WoV8e4VRL300F7n8H0z84BMiSlDKx6QaOHMcYRW2EKA63G8kmQPrQCjTKWN0nLCsZ9jkp4mmW8
 8ycZVaMmEk3MnKARMiQJ/7si3SyGg5zzH9LUbFr2lf8AWLbU8WBOstp5QhbOL9zt2MWHp4gAbc
 DH/QYzUUne2puCxRuV/Q9ZnzUTvH5x5fnaFDjNJF4eB51aYOpi66pQP2GyrBsoZ9zda8fKj1tW
 xUqpsDvootXR94jwzjuUt0sjXMw5+873CZV2/AXqHT7xpAQAA
X-Change-ID: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
To: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202044; l=1793;
 i=boris.brezillon@collabora.com; s=20260429; h=from:subject:message-id;
 bh=WPb2H0yvGsvnVGw5oH6WQzBa6s7qwAXcULQHgRuYt/I=;
 b=WZaMafTU9ltG7ezzTu7cN7HK+5T/CU9rTPkzRi70/6AIEAhJ0jH1+F2FJ/pmEMFVUmuon1WAE
 U4aB7nPH3l6AtAFIQY9kUgv2lzq47sUwnzfYJmq83IDc/hvU1bwDrD3
X-Developer-Key: i=boris.brezillon@collabora.com; a=ed25519;
 pk=eN+ORdOgQY7d5U+0kA8h5bf67XdD8bhKbjD/TCHexSY=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some recent effort to improve job pipelining [1] showed that the
MCU <-> CPU round-trip that lets us signal job fences adds a
non-negligible overhead, and this problem seems to be easier and
more systematically fixed if it's addressed at the KMD side, so
here's a patch doing exactly that.

[1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172

Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
---
Changes in v3:
- Fix UAF and leak
- Add a patch to move the dep-coming-from-same-entity eviction from
  drm_sched_entity_add_dependency_cb() to drm_sched_job_add_dependency()
- Base things on top of the dma_fence_unwrap_for_each() refactor
- Add a patch to evict NOP deps at insertion time
- Link to v2: https://lore.kernel.org/r/20261201-panhtor-dep-skip-v2-1-1b38efda8a0d@collabora.com

Changes in v2:
- Explode container fences with dma_fence_unwrap_for_each() instead of
  and rely on drm_sched_entity_add_dependency_cb() elimination instead
  of open-coding it

---
Boris Brezillon (2):
      drm/panthor: Explode container fences to optimize pipelining
      drm/sched: Eliminate NOP dependencies at insertion time

 drivers/gpu/drm/panthor/panthor_drv.c    | 14 ++++++++++++--
 drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
 drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
 include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
 4 files changed, 38 insertions(+), 9 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
prerequisite-message-id: <20261201165600.9415-1-christian.koenig@amd.com>
prerequisite-patch-id: d44ba41cc1e717a9618004c360c92dfd22f42a4a

Best regards,
-- 
Boris Brezillon <boris.brezillon@collabora.com>

