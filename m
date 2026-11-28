Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D16606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 22:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HOlJR4tL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A54510E817;
	Sat, 28 Nov 2026 22:56:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D8A610E817
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795906613; x=1827442613;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=C+n8XXGTIvWKvZBU0KvcDFj+rn6nVp2ZHpsVEJc1KSo=;
 b=HOlJR4tLWn/e1k9mKQcqz4BTFCwdsN+VmfBO6OOV2Ej2kgP/MKSUlYas
 r1CZgVkH+yMVSYOrs/4gWR3Rq6kh6gnUy8mjaiC8OTQZeIaiIOdy3dexq
 VzImSyitAbi5L+Lp91BhnRYxlysJYC1DU8vg/xGAq7qkh/hl+vwR53Ru+
 1f0R1yEd4T8+szf3UYTNLRvx/g0TdkA/Lk8HnrNEQsoKBkHGXY6NGu0s2
 /MI7n5bGCEIVAOZEXHEIKICfsbcJQIXCDIevM5aQb/bsVHKYNYLPtjv18
 mDrK0fZszjJaFgGQtyjV1vKvjN1JYDLbfAGFh09SGPuZtKEBkRQC89R6r w==;
X-CSE-ConnectionGUID: rHmtMqUUQ/2SnfjNz0qE1A==
X-CSE-MsgGUID: 8rckJ/j0QL2F9FkmFMpVIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4698426"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4698426"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 14:56:53 -0800
X-CSE-ConnectionGUID: aqu2RMd6Rca7pMaMqpGPdQ==
X-CSE-MsgGUID: 8oEik9GbRKO7jhoCYaHcGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="12505379"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa005.jf.intel.com with ESMTP; 28 Nov 2026 14:56:49 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xXRLZ-00000001Y6b-3icE;
 Sat, 28 Nov 2026 22:56:45 +0000
Date: Sun, 29 Nov 2026 06:56:21 +0800
From: kernel test robot <lkp@intel.com>
To: Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Jyri Sarha <jyri.sarha@linux.intel.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: oe-kbuild-all@lists.linux.dev, Devarsh Thakkar <devarsht@ti.com>,
 dri-devel@lists.freedesktop.org, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v10 24/36] drm/atomic_sro: Provide helpers to find the
 refresh rate from a clock
Message-ID: <20261129063203.AHV3FC7h-lkp@intel.com>
References: <20261127-drm-state-readout-v10-24-0259582d45a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-drm-state-readout-v10-24-0259582d45a8@kernel.org>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

kernel test robot noticed the following build errors:

[auto build test ERROR on 5ce32a0c94a827ff44ee60898c28060714dcff75]

url:    https://github.com/intel-lab-lkp/linux/commits/Maxime-Ripard/drm-bridge-helper-Don-t-unlock-the-connection-mutex-after-a-backoff/20261127-105243
base:   5ce32a0c94a827ff44ee60898c28060714dcff75
patch link:    https://lore.kernel.org/r/20261127-drm-state-readout-v10-24-0259582d45a8%40kernel.org
patch subject: [PATCH v10 24/36] drm/atomic_sro: Provide helpers to find the refresh rate from a clock
config: x86_64-randconfig-1002-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129063203.AHV3FC7h-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129063203.AHV3FC7h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129063203.AHV3FC7h-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/tests/drm_atomic_state_readout_refresh_test.ko: too long symbol 'drm_atomic_helper_sro_find_refresh_from_clk_with_tolerance'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
