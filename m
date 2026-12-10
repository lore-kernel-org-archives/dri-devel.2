Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964D2606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n2U13t3U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0706710E8BB;
	Thu, 10 Dec 2026 13:51:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B79D10E8BB;
 Thu, 10 Dec 2026 13:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796910662; x=1828446662;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=DuZdosa0CoadiRfezbu498xhqmMpAFZ71x8N2k5noMA=;
 b=n2U13t3U2vHnLqRQQQ1LNa0LLPiCiEqWhhoRnH2YgZdLwiSf9IXRfvpz
 YHadtxcbK/VOSPGRAj8BMxxZwv1hee/bxPKXG8Utb9KzXJGXthdh9xfD8
 TJ066IPU2O2fpAVXC1ibZxWuiSm/ecXV3gpNHt957a4RbnEJEeNRiSjtt
 DtbXa2tUq/MswyXgPIxzpe3neVc5oj/hwe9x6CWP+uSgTXlzc92Dh7NJZ
 2fu4IC5ichgz/2XZW8DildKcWoxvHOnmUo7Ufzp0yWdsCuGtR3dP+GieZ
 NBxVF2k+bfl2EuFiDexpM2FNALUnoBNb+eNsJ2T/ir4xxSRAnDQFFHhem A==;
X-CSE-ConnectionGUID: jmfV7ijrQU2a2SK9OFeEdg==
X-CSE-MsgGUID: ysUjykn6SAisLB/NY1QpNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781293"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781293"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:51:02 -0800
X-CSE-ConnectionGUID: euL2b8pSReydJj6/RSKbsw==
X-CSE-MsgGUID: zkgsSJKLTbuTBiTCNn9lDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115040"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:00 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v1 0/2] drm/xe/i2c: Fix teardown race
Date: Thu, 10 Dec 2026 14:50:56 +0100
Message-ID: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reported by sashiko.

Heikki Krogerus (2):
  drm/xe: Add xe_irq_synchronize_irq() helper
  drm/xe/i2c: Fix teardown race condition in xe_i2c_remove

 drivers/gpu/drm/xe/xe_i2c.c |  2 ++
 drivers/gpu/drm/xe/xe_irq.c | 12 ++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 3 files changed, 11 insertions(+), 4 deletions(-)

-- 
2.50.1

