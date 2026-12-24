Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F4D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJlQP/U0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F22510E54D;
	Thu, 24 Dec 2026 07:51:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E011310F888;
 Thu, 24 Dec 2026 07:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798098707; x=1829634707;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=k/TtJuS5I4Ie9RV35T366RSlqqfZzQgvtbW7uV6XN0s=;
 b=iJlQP/U0jjzYUbuWFUE163FDBnAFcFGAu+QOshFyGBZP5/reZOCkTgRy
 8E/2ds4SED2AHvwEc38ZXwee3HZBOXhAbOglrXWPzA3e6zuJUq9nTvRfN
 RdTLH2pXnIVxEzs0DG7P8F5HN5owuSKuV4nddCNDYVsV0jye/svCq9Xys
 Wxvfn6hDKPnDEKEefR+zhngTRxr582+DW8qIMaynF6KJQoA8JIeU3c026
 AcgPYdCp+pcPWDGCIWcMk6eQIAQ8tj8DstgHldrLXqBlbvk96OUmaHb93
 zwqVd7zNHqbQu3oBZ6g5iB+D5VnTtrqDwEQHcf3fjBoD/TMjhgF9wOFJ5 g==;
X-CSE-ConnectionGUID: Wxt03quhSd2hj/wb0KjaWw==
X-CSE-MsgGUID: zukzTaCfRvueAnqbUe83xA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1965116"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1965116"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:51:46 -0800
X-CSE-ConnectionGUID: 5HMU98rvQaSIzV7EX9rdtQ==
X-CSE-MsgGUID: hMO/RbMHTaefsxL/MeMqyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19820581"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 23:51:44 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 0/3] drm/client: Step down when the driver rejects the
 configuration
Date: Thu, 24 Dec 2026 13:21:30 +0530
Message-Id: <20261224075133.3183419-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In-kernel clients like fbdev pick a mode for each connector and assign
the CRTCs without knowing the hardware's limits. Each mode can be fine
on its own while the combination needs more pipes or bandwidth than
there is. The client's commit then fails and the console never comes
up. One such case is a 3840x2400 panel whose preferred 240 Hz mode
needs two pipes joined, while the client puts an external monitor on
the second pipe.

This series makes the client step outputs down to lower refresh rates
of the same size when the driver rejects its configuration after a
probe, the most demanding output first, until the driver accepts it.
The size stays the same, so the framebuffer and the console don't
change, and configurations the driver accepts aren't affected.

Commit 1 moves building the atomic state into a helper, commit 2 picks
the lower modes when probing, and commit 3 steps down when the driver
rejects the configuration.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (3):
  drm/client: Move building the atomic state into a helper
  drm/client: Pick lower refresh rates of each output when probing
  drm/client: Step outputs down when the driver rejects the
    configuration

 drivers/gpu/drm/drm_client_modeset.c | 285 ++++++++++++++++++++++++---
 include/drm/drm_client.h             |  19 ++
 2 files changed, 279 insertions(+), 25 deletions(-)

-- 
2.34.1

