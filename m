Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9014B606A323
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8psJqW+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F338F10E154;
	Sat, 28 Nov 2026 18:18:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A44C10E154
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795889885; x=1827425885;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=BZfQcEPEYgmIKKxGUb8tUAPMb8VluDs9fTdDh7HqTSI=;
 b=i8psJqW+eEXbOPW+VRzX6CYSWvSJiCqQbtu2ySEio30GAqCjQ44g2Vnx
 YJ7enad1fxL//57EisJLHSVsmPX1OxxOE6uou/uAJB/JyetNLo0zPLv8l
 EouXf3ts2CzLmOhpCfw8VPj/NDNKyS/SuZ3F5RmejvqZ54fP/MdXpsGUt
 msyeBPrtg7iiI26NCKnhN+SpCtTxKD1k6uzrNXVw6Iwq7pfGMwxDYWNfq
 gGgaDn/j8PcQNsCgDXpYyIWgG7yBahL1KJz/BpQhmHLFFjEN63Kkei6RJ
 9SARq4GbQaDQIWAMvsEcoDU6mdM+V6sm4WBZfrfg0NcebGiZCZ7gllnZw g==;
X-CSE-ConnectionGUID: tuucx2LqRS+rFJyouqZTRQ==
X-CSE-MsgGUID: Yilf1X0zSkeI3btGMvBBEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4609103"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4609103"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 10:18:04 -0800
X-CSE-ConnectionGUID: M7QcB7OgStGDMs5piBe6+g==
X-CSE-MsgGUID: CMIkDLBIQDq02Jj85m8Q0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="12967123"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa009.jf.intel.com with ESMTP; 28 Nov 2026 10:18:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xXMzk-00000001Xnu-1CNw;
 Sat, 28 Nov 2026 18:17:56 +0000
Date: Sun, 29 Nov 2026 02:17:15 +0800
From: kernel test robot <lkp@intel.com>
To: Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Boris Brezillon <bbrezillon@kernel.org>,
 Steven Price <steven.price@arm.com>,
 Liviu Dudau <liviu.dudau@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Chris Diamand <chris.diamand@arm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org,
 =?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>
Subject: Re: [PATCH v8 2/3] drm/panthor: Implement performance counter
 firmware sampling
Message-ID: <20261129020435.CX9TkdVz-lkp@intel.com>
References: <20261126-panthor-performance-counters-v8-2-6e7db0ec33f5@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-panthor-performance-counters-v8-2-6e7db0ec33f5@arm.com>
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

Hi Lukas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 97429bac371273886238bfcf63d78e7405cacb46]

url:    https://github.com/intel-lab-lkp/linux/commits/Lukas-Zapolskas/drm-panthor-Add-perf-setup-and-session-management/20261126-205737
base:   97429bac371273886238bfcf63d78e7405cacb46
patch link:    https://lore.kernel.org/r/20261126-panthor-performance-counters-v8-2-6e7db0ec33f5%40arm.com
patch subject: [PATCH v8 2/3] drm/panthor: Implement performance counter firmware sampling
config: arm-randconfig-1000-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129020435.CX9TkdVz-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project a9b3c3f36e3a7aa55863319fc716f9665aa13fd1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129020435.CX9TkdVz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129020435.CX9TkdVz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/panthor/panthor_perf.c:419:6: warning: shift count >= width of type [-Wshift-count-overflow]
     419 |         if (GLB_PERFCNT_FW_SIZE(glb_iface->control->perfcnt_size))
         |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panthor/panthor_fw.h:201:40: note: expanded from macro 'GLB_PERFCNT_FW_SIZE'
     201 | #define GLB_PERFCNT_FW_SIZE(x) (((x) & GENMASK(32, 16)) >> 8)
         |                                        ^~~~~~~~~~~~~~~
   include/linux/bits.h:51:24: note: expanded from macro 'GENMASK'
      51 | #define GENMASK(h, l)           GENMASK_TYPE(unsigned long, h, l)
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bits.h:49:20: note: expanded from macro 'GENMASK_TYPE'
      49 |               type_max(t) >> (BITS_PER_TYPE(t) - 1 - (h)))))
         |                           ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panthor/panthor_perf.c:476:4: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     475 |                         "Perf BO expected min size %lu, passed BO with size %lu\n",
         |                                                    ~~~
         |                                                    %zu
     476 |                         min_size, obj->size);
         |                         ^~~~~~~~
   include/drm/drm_print.h:628:46: note: expanded from macro 'drm_err'
     628 |         __drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)
         |                                              ~~~    ^~~~~~~~~~~
   include/drm/drm_print.h:615:55: note: expanded from macro '__drm_printk'
     615 |         dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
         |                                                       ~~~    ^~~~~~~~~~~
   include/linux/dev_printk.h:154:65: note: expanded from macro 'dev_err'
     154 |         dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                ~~~     ^~~~~~~~~~~
   include/linux/dev_printk.h:110:23: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ~~~    ^~~~~~~~~~~
   drivers/gpu/drm/panthor/panthor_perf.c:476:14: warning: format specifies type 'unsigned long' but the argument has type 'size_t' (aka 'unsigned int') [-Wformat]
     475 |                         "Perf BO expected min size %lu, passed BO with size %lu\n",
         |                                                                             ~~~
         |                                                                             %zu
     476 |                         min_size, obj->size);
         |                                   ^~~~~~~~~
   include/drm/drm_print.h:628:46: note: expanded from macro 'drm_err'
     628 |         __drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)
         |                                              ~~~    ^~~~~~~~~~~
   include/drm/drm_print.h:615:55: note: expanded from macro '__drm_printk'
     615 |         dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
         |                                                       ~~~    ^~~~~~~~~~~
   include/linux/dev_printk.h:154:65: note: expanded from macro 'dev_err'
     154 |         dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                ~~~     ^~~~~~~~~~~
   include/linux/dev_printk.h:110:23: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ~~~    ^~~~~~~~~~~
   drivers/gpu/drm/panthor/panthor_perf.c:682:19: warning: shift count >= width of type [-Wshift-count-overflow]
     682 |         size_t fw_size = GLB_PERFCNT_FW_SIZE(glb_iface->control->perfcnt_size);
         |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panthor/panthor_fw.h:201:40: note: expanded from macro 'GLB_PERFCNT_FW_SIZE'
     201 | #define GLB_PERFCNT_FW_SIZE(x) (((x) & GENMASK(32, 16)) >> 8)
         |                                        ^~~~~~~~~~~~~~~
   include/linux/bits.h:51:24: note: expanded from macro 'GENMASK'
      51 | #define GENMASK(h, l)           GENMASK_TYPE(unsigned long, h, l)
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/bits.h:49:20: note: expanded from macro 'GENMASK_TYPE'
      49 |               type_max(t) >> (BITS_PER_TYPE(t) - 1 - (h)))))
         |                           ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   4 warnings generated.


vim +419 drivers/gpu/drm/panthor/panthor_perf.c

90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  401  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  402  static void panthor_perf_info_init(struct panthor_device *const ptdev)
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  403  {
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  404  	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  405  	struct drm_panthor_perf_info *const perf_info = &ptdev->perf_info;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  406  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  407  	if (GPU_ARCH_MAJOR(ptdev->gpu_info.gpu_id) < 11) {
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  408  		perf_info->counters_per_block = PANTHOR_PERF_COUNTERS_PER_BLOCK;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  409  	} else {
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  410  		u32 features = panthor_gpu_get_prfcnt_features(ptdev);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  411  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  412  		perf_info->counters_per_block = PRFCNT_FEATURES_COUNTER_BLOCK_SIZE(features) /
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  413  			PANTHOR_HW_COUNTER_SIZE;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  414  	}
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  415  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  416  	perf_info->sample_header_size = sizeof(struct drm_panthor_perf_sample_header);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  417  	perf_info->block_header_size = sizeof(struct drm_panthor_perf_block_header);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  418  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26 @419  	if (GLB_PERFCNT_FW_SIZE(glb_iface->control->perfcnt_size))
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  420  		perf_info->fw_blocks = 1;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  421  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  422  	perf_info->cshw_blocks = 1;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  423  	perf_info->tiler_blocks = 1;
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  424  	perf_info->memsys_blocks = GPU_MEM_FEATURES_L2_SLICES(ptdev->gpu_info.mem_features);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  425  	perf_info->shader_blocks = hweight64(ptdev->gpu_info.shader_present);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  426  
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  427  	perf_info->sample_size = session_get_sample_size(perf_info);
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  428  }
90bd67db5fef5b3 Lukas Zapolskas 2026-11-26  429  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
