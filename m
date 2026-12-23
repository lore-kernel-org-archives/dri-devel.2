Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185D7606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TWTjj2m3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8562810E128;
	Wed, 23 Dec 2026 21:58:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97DB010E128
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798063124; x=1829599124;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=7OdvkxkKsprdS2aE3+6DZpIKWxJrSvvsqchliZ5jwxE=;
 b=TWTjj2m3bNa6u7DunzkXkkOzbUSURa1n6e06AfIqcXR2QUX65MIFb0h0
 5kszCIEutLYeEaSmQuwyqeubDXDJTr2zZLk8Veyd5TniGG6bfd9E8jDZa
 1DPcac/rtxG0kiosL83DQZdd6P2nh9BavzmhTPN0h6kcaWSQehlhFrfUA
 LnEBIZuBCbN0+3xfu6E0VYci27zpiw+qE7BiThHJwh6fQX/q5XfMlGRyy
 guACY0pfKm3kRDJop0SDBpZGX46H7EyFDq9zmyemTi0UJg1C/+l6Az2CL
 01oaa3BP7rqUXCwPjk7cc6AQuNAllfJJ+68GWCu8gh8uFJ31tp1G1laig w==;
X-CSE-ConnectionGUID: Mlc+i3R3QJ+lbkgcEFbWoA==
X-CSE-MsgGUID: KDyes7yOT0GVrbGr5TSf4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1089606"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1089606"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 13:58:43 -0800
X-CSE-ConnectionGUID: p65RhsrNQTq444lgRdNUew==
X-CSE-MsgGUID: BVRTaM5GT7e6qKol0qDUMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21104000"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 13:58:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgUM1-000000001Uh-0eJv;
 Wed, 23 Dec 2026 21:58:37 +0000
Date: Wed, 23 Dec 2026 22:58:15 +0100
From: kernel test robot <lkp@intel.com>
To: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 Wenjie Qiao <wenjie.qiao@amlogic.com>
Subject: Re: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
Message-ID: <20261223224817.TUDoHAlI-lkp@intel.com>
References: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wenjie,

kernel test robot noticed the following build errors:

[auto build test ERROR on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Wenjie-Qiao-via-B4-Relay/drm-meson-add-IVCS-HDMI-TX-bridge-support-1-3/20261223-075224
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261223-ivcs-bridge-v1-1-fafd18e39de8%40amlogic.com
patch subject: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
config: csky-randconfig-2000-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223224817.TUDoHAlI-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223224817.TUDoHAlI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223224817.TUDoHAlI-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/meson/meson_ivcs_hdmi.ko: symbol '__udivdi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
