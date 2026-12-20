Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693D7606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 06:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUNRJAut
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40DFE10E2AA;
	Sun, 20 Dec 2026 06:50:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57AEF10E0C1;
 Sun, 20 Dec 2026 06:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797749400; x=1829285400;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=IZPhaOIFYNIq8NuWxd4ZU5sodm59FFEdHlf6rMoPmL8=;
 b=cUNRJAutZT8eDDu2urH8jTM+vtPTv9lae5Od6E4PY5PzkpaKQE6ZvhFi
 zdDAfnNoeoRi2G6eVmPGwzjHetlyIEZuB6td8rYRF5LX3bsNegpDJrxD8
 /WM14W43lYzvfcIQd9ZTjXZ7UjxjIKLMaOpLVNs9LCzWcm7oCkQ3un3Oy
 W8kGeJjzxCv5f9ud2v+6TMhoWCIJX70auvDwmSAf28DULYO22UbcraddS
 e6b3PHCXLRg1cD3M1wa/1TgEXSvXBBdiCfaspnQHQ2UOXgs0bfsS1wXtQ
 h2YCBeWiTOjtwywylQ0Al2mjXuILc4Lt3WX6Xr+hf6aEmkjbEXMfvgy51 Q==;
X-CSE-ConnectionGUID: JVD7dZqMQVax4tqATG1amQ==
X-CSE-MsgGUID: vYUORLmMTzehefaXxpWnBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="1618645"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="1618645"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 22:49:59 -0800
X-CSE-ConnectionGUID: fUyVkzrrSYitO6XP5KOZgg==
X-CSE-MsgGUID: 3Y0ERzsPT2WZ+vTBNuGgRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="9950416"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by orviesa010.jf.intel.com with ESMTP; 19 Dec 2026 22:49:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfAjy-000000005Gb-4151;
 Sun, 20 Dec 2026 06:49:54 +0000
Date: Sun, 20 Dec 2026 07:49:07 +0100
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 jani.nikula@intel.com, jeevan.b@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220074228.cd8QWGvf-lkp@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
config: arm-multi_v5_defconfig (https://download.01.org/0day-ci/archive/20261220/20261220074228.cd8QWGvf-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220074228.cd8QWGvf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261220074228.cd8QWGvf-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_clock_recovery_ok' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_lspcon_set_mode' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_pcon_hdmi_link_mode' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_128b132b_link_training_failed' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_setup_rc_params' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_scdc_set_scrambling' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_mst_connector_late_register' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_link_symbol_cycles' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_aux_register' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_mst_detect_port' undefined!
WARNING: modpost: suppressed 161 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
