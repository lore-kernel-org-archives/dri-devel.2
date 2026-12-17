Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DA2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qp3iNMGa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93DDE11311C;
	Thu, 17 Dec 2026 14:42:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39FA110EA08;
 Thu, 17 Dec 2026 14:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797518543; x=1829054543;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=DDZd/RAz21Xm9n2U/b88x4mVo50HMX/RwydKPNmMZTU=;
 b=Qp3iNMGaJJQq3hP1Gz7xub2UkeKPlUu5PJfkQ/s0mtjRDyK2YZKP7Lxg
 mmUEDkpKsyUCKuQrmYElGGZ4jCaZLDw4rmLPUppf2LORt/p8ly8SZ/6R1
 q2Yf5l2BUE9xva3E7RqUC1JE/gXM5OvFtEWxqiHGd1pmwJQNyDcx9SXzA
 MJbb7wVQjZv7zQedUJhgj0pYW99XAFcCJYPRmE/grT9Mnl1Q5/Yj7nJSN
 HSy8QaaeP7l2AoxVcMANS/FdvoV9SN0ZYRRsbZrWkkRX3u4qHmZdvkCBM
 mkxhQF+991ZuEZZP2uik417y0pnE/dNMC9eQywcc+4U2ZmIjOx+qd0gmc A==;
X-CSE-ConnectionGUID: fk/z5PkwRU62e1Z8y3h/zg==
X-CSE-MsgGUID: xnOarfH3SuSRsGxzcvRNLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639755"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639755"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 06:42:21 -0800
X-CSE-ConnectionGUID: oRPEKZAOSTaBFhn3tdt+DA==
X-CSE-MsgGUID: hK68OsTRRW2Dkok2idXogg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17795218"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 06:42:19 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v2 0/2] drm/xe/i2c: Fix teardown race
Date: Thu, 17 Dec 2026 15:42:16 +0100
Message-ID: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changed in v2:
- Hopefully prevented the potential use-after-free that sashiko-bot
  found in v1.
- Closed another race window found by our internal review tools - the
  one in amc_alert_reason_show().
- The commit message of the second patch had to be rewritten,
  including the subject line.
- kernel-doc for xe_irq_synchronize_irq()

v1: https://lists.freedesktop.org/archives/intel-xe/2026-December/154131.html

Heikki Krogerus (2):
  drm/xe: Add xe_irq_synchronize_irq() helper
  drm/xe/i2c: Prevent IRQ race and UAF during xe_i2c_remove()

 drivers/gpu/drm/xe/xe_amc.c | 23 ++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_i2c.c | 25 ++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_irq.c | 20 ++++++++++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 4 files changed, 55 insertions(+), 14 deletions(-)

-- 
2.50.1

