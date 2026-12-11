Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D91B606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vEXxCY1k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A10D10EE48;
	Fri, 11 Dec 2026 17:35:44 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id DB1E610EE4D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:35:36 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B972C1476;
 Fri, 11 Dec 2026 09:35:28 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A50883F7B4;
 Fri, 11 Dec 2026 09:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797010531; bh=FenOvujx6K5DViq+BWSOqlU0DsDvXjb68Qk0Lww/gnw=;
 h=From:To:Cc:Subject:Date:From;
 b=vEXxCY1khVOxCjIa95Er/MZLnZlCfw9MUW+kMb7bUVji+t2qHvOWD3CTSAGr3zunM
 xx871LHoGCHzBWfbeEj64zTFu+MXIHCP4fFs54ihW4ULJT08or8HbeMCwalPipWBkj
 qiZooJIJPXh/T4FLjxZeRCUND0tg5EQ7KhdR5TOs=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Florent Tomasin <florent.tomasin@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Laura Nao <laura.nao@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] drm/panthor: Add support for FW2.0
Date: Fri, 11 Dec 2026 17:35:03 +0000
Message-ID: <20261211173508.259296-1-liviu.dudau@arm.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a patch series adding support for FW2.0 that will be available
with Mali GPUs from Arch15 onwards.

The series is based on Karunika Choo's v2 virtualization series[1]
and passes igt panthor/panthor_group test on Zena CSS FVPs. As the
changes are quite intrusive, I'm sending this first as an RFC.

[1] https://lore.kernel.org/all/20261110153907.3241978-1-karunika.choo@arm.com/

Best regards,
Liviu


Liviu Dudau (5):
  drm/panthor: Move to a dynamic allocation for groups and streams
  drm/panthor: Allow overwriting of the VM's AS ID
  drm/panthor: Allow internal BOs to skip VA registration
  drm/panthor: Add support for dynamic firmware sections.
  drm/panthor: Add support for FW2.0

 drivers/gpu/drm/panthor/panthor_drv.c      |    8 +-
 drivers/gpu/drm/panthor/panthor_fw.c       | 1538 +++++++++++++++++---
 drivers/gpu/drm/panthor/panthor_fw.h       |  299 +++-
 drivers/gpu/drm/panthor/panthor_gem.c      |   17 +-
 drivers/gpu/drm/panthor/panthor_gem.h      |    6 +-
 drivers/gpu/drm/panthor/panthor_heap.c     |    4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c      |   67 +-
 drivers/gpu/drm/panthor/panthor_mmu.h      |    3 +-
 drivers/gpu/drm/panthor/panthor_mmu_regs.h |    1 +
 drivers/gpu/drm/panthor/panthor_sched.c    |  733 +++++++---
 include/uapi/drm/panthor_drm.h             |   16 +
 11 files changed, 2258 insertions(+), 434 deletions(-)

-- 
2.56.1

