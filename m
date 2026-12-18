Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DCC606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OIwvPba6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E74B310EB0F;
	Fri, 18 Dec 2026 20:00:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E17610E534;
 Fri, 18 Dec 2026 20:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797624009; x=1829160009;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=qB6fNhhUcXRX4VAiBty0zf4ru4ac0GUGDN9JPXQck/U=;
 b=OIwvPba6xk/hRy7V6+niAEwHmTu+U/E3jC9DZk5X8Q4bZR55xL3Qu1h2
 3ePeRBoCfaeewxZs8uTZiX7jeoVV1Rw2wcW65eSEsQCkueknNcnI54jRl
 6Smdct6F6n8nDHALeb+T5sS929Tr8TIqIlrFSV2hoeXZ0Fh/cABa7G+jh
 4F5VJFqmS2pCQTyiisaUI9tpWwW+y3XmgYocDKyPxUXmmczcE+F5BO3W4
 kb+n2idzH9GFf8Da9GxjLrTEshGtm0A1vVM1X2Z2Q3k5aLx8FDrbaN7Ku
 uIxYWxpYqzqpioDAcgwGywxroMzUP9lMlX50gFf76trUDogF+veX0Ls9z A==;
X-CSE-ConnectionGUID: Zg5z/uP7STmAgvAl2ZDyvw==
X-CSE-MsgGUID: roPfmJ54TYS2eK26DpOvvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6757049"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6757049"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 12:00:08 -0800
X-CSE-ConnectionGUID: kIhVUEtHS8Wx57cSuvOBiw==
X-CSE-MsgGUID: YbvPUzG0S1CgSY/TKA72Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17995792"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 12:00:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xee7X-000000004gr-45sd;
 Fri, 18 Dec 2026 20:00:03 +0000
Date: Fri, 18 Dec 2026 20:59:35 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>, Lucas Stach <l.stach@pengutronix.de>
Cc: oe-kbuild-all@lists.linux.dev,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/etnaviv: validate perfmon result offsets
Message-ID: <20261218205013.YHC23v78-lkp@intel.com>
References: <20261217145646.3923510-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217145646.3923510-1-shawnq1@163.com>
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

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on linus/master v7.4-rc7 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/drm-etnaviv-validate-perfmon-result-offsets/20261217-145646
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261217145646.3923510-1-shawnq1%40163.com
patch subject: [PATCH] drm/etnaviv: validate perfmon result offsets
config: csky-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218205013.YHC23v78-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218205013.YHC23v78-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218205013.YHC23v78-lkp@intel.com/

All error/warnings (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: missing MODULE_LICENSE()
>> WARNING: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: missing MODULE_DESCRIPTION()
>> ERROR: modpost: drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.ko: symbol 'copy_to_kernel_nofault' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
