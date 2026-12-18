Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FB6606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXOGewmo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F09710EF7F;
	Fri, 18 Dec 2026 08:30:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F40F10EF7F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582599; x=1829118599;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=+W9Lrik9qxBU/ogaJ8+6fZ/HeTEmClGoCZyk/+7Ehc0=;
 b=QXOGewmoL9YjIFs8pg9UmSqnPEfHBql6HwsZK1fhv1Kb9ytqCYnf2QqR
 sJJYnDDpOoFpvr+GmGZttPtoWaImxEfMKB/2MhFdEzw6i+qrCr6jSrgtF
 8vqOsBHT6UIqFyqPeN0cwgyNdWLtyVFwYjM52omqA27HZv1IDmgdXuRBo
 U9Z7yFG9rRccEoQKjmiamxsW5cnqFVkJ8GHC/NFhd7aj8DQ593QFVTUdM
 zp1wMpco6cw/s2FWN0zpt51tX0YeeGWQb9WGIWlwBQduxAFhMLSBvVm+O
 02qK2e/ooIZK+3nm9RnbEThcdx2+DRpZ7i0CJZCnvuNjlDrtv2ih85+Qq w==;
X-CSE-ConnectionGUID: g2RrNGtLSbWg9J6EDiM31g==
X-CSE-MsgGUID: hOJ1VX5DSHafIszDlaihVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6776500"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6776500"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:29:58 -0800
X-CSE-ConnectionGUID: wjfWIuWYRrmXVzNwELbf7A==
X-CSE-MsgGUID: 873a1OnSRlqkTLnl4QBydA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17676238"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 00:29:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xeTLb-000000004Vt-2tjd;
 Fri, 18 Dec 2026 08:29:51 +0000
Date: Fri, 18 Dec 2026 09:28:52 +0100
From: kernel test robot <lkp@intel.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Boris Brezillon <bbrezillon@kernel.org>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panfrost: keep the GPU clock low while runtime
 suspended
Message-ID: <20261218092310.LZcsAoyC-lkp@intel.com>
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
config: alpha-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218092310.LZcsAoyC-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218092310.LZcsAoyC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218092310.LZcsAoyC-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   drivers/gpu/drm/panfrost/panfrost_devfreq.c: In function 'panfrost_devfreq_target':
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/linux/compiler_types.h:626:27: note: in definition of macro '__unqual_scalar_typeof'
     626 |                 _Generic((x),                                           \
         |                           ^
   include/asm-generic/rwonce.h:50:9: note: in expansion of macro '__READ_ONCE'
      50 |         __READ_ONCE(x);                                                 \
         |         ^~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
   In file included from arch/alpha/include/asm/rwonce.h:33,
                    from include/linux/compiler.h:394,
                    from include/linux/err.h:5,
                    from include/linux/clk.h:12,
                    from drivers/gpu/drm/panfrost/panfrost_devfreq.c:4:
>> drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                                          ^
   include/asm-generic/rwonce.h:44:73: note: in definition of macro '__READ_ONCE'
      44 | #define __READ_ONCE(x)  (*(const volatile __unqual_scalar_typeof(x) *)&(x))
         |                                                                         ^
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:92:22: note: in expansion of macro 'READ_ONCE'
      92 |         if (!err && (READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDED ||
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:49:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      49 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:22: note: in expansion of macro 'READ_ONCE'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                      ^~~~~~~~~
   drivers/gpu/drm/panfrost/panfrost_devfreq.c:93:42: error: 'struct dev_pm_info' has no member named 'runtime_status'
      93 |                      READ_ONCE(dev->power.runtime_status) == RPM_SUSPENDING))
         |                                          ^
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)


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
