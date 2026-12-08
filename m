Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D20606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lyENIFQ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D42DD10FA62;
	Tue,  8 Dec 2026 13:13:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7A8410E13A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735593; x=1828271593;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=XgOJoHTDiAQvIgTLnKZrM3mcQr4E9J8eHFPHmD9pWSQ=;
 b=lyENIFQ/KjAdb0mjhm03CPb9S8TAMOGjqpEk/pQ+E+9d7EdPOpq6F+fu
 UQDYZB9kICLO/HP1flFL0dQ2qWhcwrLtACBjEjh+rvq43khWA+qa+7uK2
 vTH8/JyG+1OKSVh0qmFh60pDiZhbgavK5SCAuijXSD+UiirwY2gR/axRJ
 symt0GNKGEN+M1t7HNriXDDgMTjw7Pmpj0IT87RoNXz+DMNOgJdqNH4VU
 rSo6RVZVn984zHCkU27s97c7cyFZiU7UDXJpw0qKndgKIes3ee41H7FAU
 N+cqc5cU71FZR4u45oBiAfgBjQVabuzTSNkRw7quspHv7SiW4zVj+qWiw w==;
X-CSE-ConnectionGUID: KI7CNQekTJOicSA4FU6DwA==
X-CSE-MsgGUID: RoabiXrDTpCvjRF6gS1xTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5785897"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5785897"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:13:12 -0800
X-CSE-ConnectionGUID: U6IKOLnZRXebKG8XJQ33Aw==
X-CSE-MsgGUID: GBgJLOWfS8OVPLc+OYk4pA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14922492"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 08 Dec 2026 05:13:07 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xav0B-000000000E1-2Wds;
 Tue, 08 Dec 2026 13:13:03 +0000
Date: Tue, 8 Dec 2026 21:12:37 +0800
From: kernel test robot <lkp@intel.com>
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Damon Ding <damon.ding@rock-chips.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Sandy Huang <hjc@rock-chips.com>,
 Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Alexandre Marquet <tb@a-marquet.fr>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 lvc-project@linuxtesting.org,
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Subject: Re: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform
 power_off callback return void
Message-ID: <20261208210308.jj2wRjgL-lkp@intel.com>
References: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nikita,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc6]
[cannot apply to drm-misc/drm-misc-next drm/drm-next next-20261204]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Nikita-Zhandarovich/drm-bridge-analogix_dp-Check-runtime-resume-before-accessing-hardware/20261207-184221
base:   linus/master
patch link:    https://lore.kernel.org/r/20261207154227.574409-4-n.zhandarovich%40fintech.ru
patch subject: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform power_off callback return void
config: arc-allmodconfig (https://download.01.org/0day-ci/archive/20261208/20261208210308.jj2wRjgL-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208210308.jj2wRjgL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208210308.jj2wRjgL-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/gpu/drm/exynos/exynos_dp.c: In function 'exynos_dp_probe':
>> drivers/gpu/drm/exynos/exynos_dp.c:174:33: error: assignment to 'void (*)(struct analogix_dp_plat_data *)' from incompatible pointer type 'int (*)(struct analogix_dp_plat_data *)' [-Wincompatible-pointer-types]
     174 |         dp->plat_data.power_off = exynos_dp_poweroff;
         |                                 ^
   drivers/gpu/drm/exynos/exynos_dp.c:65:12: note: 'exynos_dp_poweroff' declared here
      65 | static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
         |            ^~~~~~~~~~~~~~~~~~


vim +174 drivers/gpu/drm/exynos/exynos_dp.c

f37cd5e8098441a drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-09  145  
f37cd5e8098441a drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-09  146  static int exynos_dp_probe(struct platform_device *pdev)
f37cd5e8098441a drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-09  147  {
5f1dcd8b7ec8189 drivers/gpu/drm/exynos/exynos_dp_core.c Ajay Kumar               2014-07-31  148  	struct device *dev = &pdev->dev;
5f1dcd8b7ec8189 drivers/gpu/drm/exynos/exynos_dp_core.c Ajay Kumar               2014-07-31  149  	struct exynos_dp_device *dp;
df5225bc9a87f15 drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-29  150  
4dd10fbbeb9c337 drivers/gpu/drm/exynos/exynos_dp.c      Kees Cook                2026-10-28  151  	dp = devm_kzalloc_obj(&pdev->dev, struct exynos_dp_device);
5f1dcd8b7ec8189 drivers/gpu/drm/exynos/exynos_dp_core.c Ajay Kumar               2014-07-31  152  	if (!dp)
5f1dcd8b7ec8189 drivers/gpu/drm/exynos/exynos_dp_core.c Ajay Kumar               2014-07-31  153  		return -ENOMEM;
5f1dcd8b7ec8189 drivers/gpu/drm/exynos/exynos_dp_core.c Ajay Kumar               2014-07-31  154  
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  155  	dp->dev = dev;
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  156  	/*
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  157  	 * We just use the drvdata until driver run into component
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  158  	 * add function, and then we would set drvdata to null, so
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  159  	 * that analogix dp driver would take charge of the drvdata.
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  160  	 */
1df6e5fb79f6141 drivers/gpu/drm/exynos/exynos_dp_core.c Andrzej Hajda            2014-11-17  161  	platform_set_drvdata(pdev, dp);
1df6e5fb79f6141 drivers/gpu/drm/exynos/exynos_dp_core.c Andrzej Hajda            2014-11-17  162  
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  163  	if (of_get_display_timings(dev->of_node)) {
1b7cee81d8147d3 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-09  164  		dp->plat_data.next_bridge = devm_drm_of_display_mode_bridge(dp->dev,
1b7cee81d8147d3 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-09  165  									dp->dev->of_node,
1b7cee81d8147d3 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-09  166  									DRM_MODE_CONNECTOR_eDP);
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  167  		if (IS_ERR(dp->plat_data.next_bridge))
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  168  			return PTR_ERR(dp->plat_data.next_bridge);
1b7cee81d8147d3 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-09  169  	}
ebc9446135671b8 drivers/gpu/drm/exynos/exynos_dp.c      Rob Herring              2017-03-29  170  
37e110625eeeaba drivers/gpu/drm/exynos/exynos_dp_core.c Javier Martinez Canillas 2016-01-29  171  	/* The remote port can be either a panel or a bridge */
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  172  	dp->plat_data.dev_type = EXYNOS_DP;
6d4618ad04e1a14 drivers/gpu/drm/exynos/exynos_dp.c      Lucas Stach              2024-06-19  173  	dp->plat_data.power_on = exynos_dp_poweron;
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10 @174  	dp->plat_data.power_off = exynos_dp_poweroff;
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  175  	dp->plat_data.ops = &exynos_dp_ops;
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  176  
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  177  	dp->adp = analogix_dp_probe(dev, &dp->plat_data);
90780f2c3d30187 drivers/gpu/drm/exynos/exynos_dp.c      Luca Ceresoli            2026-09-16  178  	if (IS_ERR(dp->adp))
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  179  		return PTR_ERR(dp->adp);
152cce0006abf7e drivers/gpu/drm/exynos/exynos_dp.c      Marek Szyprowski         2020-03-10  180  
90780f2c3d30187 drivers/gpu/drm/exynos/exynos_dp.c      Luca Ceresoli            2026-09-16  181  	if (dp->plat_data.next_bridge)
3424e3a4f844c0a drivers/gpu/drm/exynos/exynos_dp_core.c Yakir Yang               2016-03-29  182  		return component_add(&pdev->dev, &exynos_dp_ops);
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  183  	else
02b8a4f240abdc4 drivers/gpu/drm/exynos/exynos_dp.c      Damon Ding               2026-04-13  184  		return analogix_dp_finish_probe(dp->adp);
f37cd5e8098441a drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-09  185  }
f37cd5e8098441a drivers/gpu/drm/exynos/exynos_dp_core.c Inki Dae                 2014-05-09  186  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
