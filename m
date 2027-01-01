Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6F1606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 06:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYGI2jXc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DFEA10E066;
	Fri,  1 Jan 2027 06:35:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE83810E066;
 Fri,  1 Jan 2027 06:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798785339; x=1830321339;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=cEnB+dlf2zbJ2B3qE9gUl81VY2+p3nJVUJzzdFioGmE=;
 b=IYGI2jXcKyrbdMmQLcBR44yb4bVnXxWQclULoBRiVMnj9WOkTC2E1rZo
 ljX7/koIqM7OPzLkgs85SGVfn9ADQ8wVIojBAz5Keh46C3Up/IZR0qyW2
 VXAM5XC99AQlaUPIuuP9hpQlOj+EBwp0AbA1UVZhu+RRpM2ZsL02sXURU
 CaIX3eleSfJD79XPMkACi+eInFksLo6KmPOwpoxQt1coF/ocYujOn02Rv
 ol/ZEMoD9NxA430dGkVgwEPzXWE7hsYMjgahBsyNOCyLZJ3kOU+jXg4RP
 qg0O66MmCVAXH2VDYP7UOM5PKTQv1wDLNz8l5pN3akk2VEuq+Qpb7GUVK w==;
X-CSE-ConnectionGUID: U7G55auURtuLj8XtnQL2lw==
X-CSE-MsgGUID: faKjAC/PRQqOxSNMQeBfzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7580070"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7580070"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 22:35:39 -0800
X-CSE-ConnectionGUID: 3zxwYXbHQASalOZl++wnBg==
X-CSE-MsgGUID: fREIKAViSfukIBoWysSHzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; d="scan'208";a="22984818"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c)
 ([10.211.93.152])
 by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 22:35:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xjWEf-000000000pn-3aN3;
 Fri, 01 Jan 2027 06:35:33 +0000
Date: Fri, 1 Jan 2027 07:34:54 +0100
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>, Lucas Stach <l.stach@pengutronix.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: oe-kbuild-all@lists.linux.dev,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
Message-ID: <20270101072629.LOEKU38q-lkp@intel.com>
References: <20261230092928.1506460-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230092928.1506460-1-0xbeac@gmail.com>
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuansheng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuansheng-Yang/drm-etnaviv-quiesce-GPU-and-disable-IRQ-before-destroying-workqueue/20261230-172928
base:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
patch link:    https://lore.kernel.org/r/20261230092928.1506460-1-0xbeac%40gmail.com
patch subject: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101072629.LOEKU38q-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101072629.LOEKU38q-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/etnaviv/etnaviv_gpu.c:1190:1-20: etnaviv_gpu_fence_alloc() asserts &gpu->lock is held but lacks __must_hold(&gpu->lock) or __must_hold_shared(&gpu->lock)
>> drivers/gpu/drm/etnaviv/etnaviv_gpu.c:1866:1-20: etnaviv_gpu_abort_events() asserts &gpu->lock is held but lacks __must_hold(&gpu->lock) or __must_hold_shared(&gpu->lock)

vim +1866 drivers/gpu/drm/etnaviv/etnaviv_gpu.c

  1861	
  1862	static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
  1863	{
  1864		unsigned int i;
  1865	
> 1866		lockdep_assert_held(&gpu->lock);
  1867	
  1868		for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
  1869			struct etnaviv_gem_submit *submit = gpu->event[i].submit;
  1870	
  1871			gpu->event[i].fence = NULL;
  1872			gpu->event[i].submit = NULL;
  1873			gpu->event[i].sync_point = NULL;
  1874	
  1875			if (submit)
  1876				etnaviv_submit_put(submit);
  1877			event_free(gpu, i);
  1878		}
  1879	}
  1880	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
