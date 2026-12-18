Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7646606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZYTylZL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D37810E3C1;
	Fri, 18 Dec 2026 07:58:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20F7110E3C1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797580678; x=1829116678;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=oTeaXgt9UWFDB03kjKdUyOgUsv/JNbCxfTLioj0OssE=;
 b=HZYTylZLgUN5/tkf5X12uF5qjhej0/9OXuQdVUEGo92t297vgQjpVMPi
 cg0wf29aaEg0Hn/Tbxsr0D97wZDMbzMfySdCT2h35TlAxdJOdvWver7vf
 vJ6ibKeK4tZUs/DgUtAS3E8okzcCkygrfuvJBYfBcQZbdxPcGIzVTg/3Q
 V5RscMK+QL0zES2fBG7/edO1saueYJAU52DlwyRCNFb6Dcc1ev8FP3sIS
 xTsoe112iB0GFlhgb/2s2fAXBZKiybdZhdNU+jkg7e86756l0VuOclwvr
 lWSLks58nwhmc0qE8jgB714TaHn8TLNVAm5AWa11Cly9N4E6p7ZH5Dw2K A==;
X-CSE-ConnectionGUID: ho/x2rZWQFaCeIf7t9j5Rg==
X-CSE-MsgGUID: CxE9EGRNT762f//9xB+Sjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739056"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739056"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:57:57 -0800
X-CSE-ConnectionGUID: ecyXbbcRQ0+8X+xAU0+W2g==
X-CSE-MsgGUID: gRp8J1wVS4iJSBRUK3LYvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17944899"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by fmviesa004.fm.intel.com with ESMTP; 17 Dec 2026 23:57:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xeSqc-000000004Uz-2q2D;
 Fri, 18 Dec 2026 07:57:50 +0000
Date: Fri, 18 Dec 2026 08:57:34 +0100
From: kernel test robot <lkp@intel.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Boris Brezillon <bbrezillon@kernel.org>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panfrost: keep the GPU clock low while runtime
 suspended
Message-ID: <20261218084836.Mw4t7AiN-lkp@intel.com>
References: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217215543.3502753-1-giulio.benetti@benettiengineering.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Giulio-Benetti/drm-panfrost-keep-the-GPU-clock-low-while-runtime-suspended/20261217-225543
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261217215543.3502753-1-giulio.benetti%40benettiengineering.com
patch subject: [PATCH] drm/panfrost: keep the GPU clock low while runtime suspended
config: s390-randconfig-2007-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218084836.Mw4t7AiN-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project e9ba9d2a90c9f7f4776575ed40d099c80fc7fed3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218084836.Mw4t7AiN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218084836.Mw4t7AiN-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:663:10: note: expanded from macro '__native_word'
     663 |         (sizeof(t) == sizeof(char) || sizeof(t) == sizeof(short) || \
         |                 ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:663:39: note: expanded from macro '__native_word'
     663 |         (sizeof(t) == sizeof(char) || sizeof(t) == sizeof(short) || \
         |                                              ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:664:10: note: expanded from macro '__native_word'
     664 |          sizeof(t) == sizeof(int) || sizeof(t) == sizeof(long))
         |                 ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:664:38: note: expanded from macro '__native_word'
     664 |          sizeof(t) == sizeof(int) || sizeof(t) == sizeof(long))
         |                                             ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:48: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                                       ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:50:14: note: expanded from macro 'READ_ONCE'
      50 |         __READ_ONCE(x);                                                 \
         |                     ^
   include/asm-generic/rwonce.h:44:65: note: expanded from macro '__READ_ONCE'
      44 | #define __READ_ONCE(x)  (*(const volatile __unqual_scalar_typeof(x) *)&(x))
         |                                                                  ^
   include/linux/compiler_types.h:635:53: note: expanded from macro '__unqual_scalar_typeof'
     635 | #define __unqual_scalar_typeof(x) __typeof_unqual__(x)
         |                                                     ^
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:36: error: no member named 'runtime_status' in 'struct dev_pm_info'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:50:14: note: expanded from macro 'READ_ONCE'
      50 |         __READ_ONCE(x);                                                 \
         |                     ^
   include/asm-generic/rwonce.h:44:72: note: expanded from macro '__READ_ONCE'
      44 | #define __READ_ONCE(x)  (*(const volatile __unqual_scalar_typeof(x) *)&(x))
         |                                                                         ^
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:29: error: no member named 'runtime_status' in 'struct dev_pm_info'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:663:10: note: expanded from macro '__native_word'
     663 |         (sizeof(t) == sizeof(char) || sizeof(t) == sizeof(short) || \
         |                 ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:29: error: no member named 'runtime_status' in 'struct dev_pm_info'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:663:39: note: expanded from macro '__native_word'
     663 |         (sizeof(t) == sizeof(char) || sizeof(t) == sizeof(short) || \
         |                                              ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:29: error: no member named 'runtime_status' in 'struct dev_pm_info'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:664:10: note: expanded from macro '__native_word'
     664 |          sizeof(t) == sizeof(int) || sizeof(t) == sizeof(long))
         |                 ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:29: error: no member named 'runtime_status' in 'struct dev_pm_info'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:35: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                                          ^
   include/linux/compiler_types.h:664:38: note: expanded from macro '__native_word'
     664 |          sizeof(t) == sizeof(int) || sizeof(t) == sizeof(long))
         |                                             ^
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:29: error: no member named 'runtime_status' in 'struct dev_pm_info'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                ~~~~~~~~~~ ^
   include/asm-generic/rwonce.h:49:33: note: expanded from macro 'READ_ONCE'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |                                        ^
   include/asm-generic/rwonce.h:36:48: note: expanded from macro 'compiletime_assert_rwonce_type'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \


vim +92 drivers/gpu/drm/panfrost/panfrost_devfreq.c

    71	
    72	static int panfrost_devfreq_target(struct device *dev, unsigned long *freq,
    73					   u32 flags)
    74	{
    75		struct panfrost_device *pfdev = dev_get_drvdata(dev);
    76		struct dev_pm_opp *opp;
    77		int err;
    78	
    79		opp = devfreq_recommended_opp(dev, freq, flags);
    80		if (IS_ERR(opp))
    81			return PTR_ERR(opp);
    82		dev_pm_opp_put(opp);
    83	
    84		err = dev_pm_opp_set_rate(dev, *freq);
    85		if (!err)
    86			pfdev->pfdevfreq.current_frequency = *freq;
    87	
    88		/*
    89		 * The rate is restored when the GPU is resumed, after its power domain
    90		 * is switched on.
    91		 */
  > 92		if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
    93			     READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
    94			panfrost_devfreq_set_suspend_rate(pfdev);
    95	
    96		return err;
    97	}
    98	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
