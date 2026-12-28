Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7E6606A68F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 16:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+BmcRHR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D2E610E693;
	Mon, 28 Dec 2026 16:17:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE81610E693
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798474652; x=1830010652;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=v/8s8SVxPLbBOr0ZrGzlqmhnU/eg/0SbrM330M9WzAM=;
 b=A+BmcRHR/hfEpmCQVQiZn7PDNPsCoTke62iYWR45W11KBXQfA/Otbt3Y
 V1bdMSOKWZoGxAbEhKflffGH9+AdFgwyO1R25rOkPbdX5uHYGHrbkf5rc
 g5NDlIpuVx2qhpwoh9pHrqNLv4Xq50yaR/6S1jFcjrd21hrKLNr4Cql2y
 A0AePEd9qqXD8LQduwTDETkOxxZE2evU4d6L7/4VBjsJ3LVXBLDgxp6Zt
 tq2qi8qY5bpip4wq4SGrIiW18d6FrJD/6g2BUVw5/0ZPXFjofct9ZvlXr
 lWjWilbuMjVohSMPcLQSG1SEggPf9jaZkzam2dclBFt4MaNF3Rdrv6ZYr g==;
X-CSE-ConnectionGUID: Y4vBcNQ3RP+3uIYlKEzglA==
X-CSE-MsgGUID: f+vRKFZIRruT+eB4svcWNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7268369"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7268369"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:17:31 -0800
X-CSE-ConnectionGUID: VMF2RwbCTVKQh7VLsgEfLQ==
X-CSE-MsgGUID: ZY76bT8AT+2t4DaNxbU/VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="17446591"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by fmviesa001.fm.intel.com with ESMTP; 28 Dec 2026 08:17:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xiDPX-000000003lv-3ELe;
 Mon, 28 Dec 2026 16:17:23 +0000
Date: Mon, 28 Dec 2026 17:16:24 +0100
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Marek Vasut <marex@denx.de>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 hns@goldelico.com
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
Message-ID: <20261228170825.fPkDKrrX-lkp@intel.com>
References: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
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

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9ca8ec2d657977718af097b914509fa4fe7e482a]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-display-panel-Add-panel-for-Epson-Moverio-BT-200/20261228-120954
base:   9ca8ec2d657977718af097b914509fa4fe7e482a
patch link:    https://lore.kernel.org/r/20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5%40kemnade.info
patch subject: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
config: powerpc64-randconfig-2200-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228170825.fPkDKrrX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228170825.fPkDKrrX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228170825.fPkDKrrX-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/bridge/tc358762.c:140:46: warning: format specifies type 'int' but the argument has type 'ssize_t' (aka 'long') [-Wformat]
     140 |                 dev_err(ctx->dev, "gen read failed: %d\n", ret);
         |                                                     ~~     ^~~
         |                                                     %zd
   include/linux/dev_printk.h:154:65: note: expanded from macro 'dev_err'
     154 |         dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                ~~~     ^~~~~~~~~~~
   include/linux/dev_printk.h:110:23: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ~~~    ^~~~~~~~~~~
   1 warning generated.


vim +140 drivers/gpu/drm/bridge/tc358762.c

   128	
   129	static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
   130	{
   131		struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
   132		ssize_t ret;
   133		u8 addr_buf[2];
   134		u8 buf[4];
   135	
   136		put_unaligned_le16(addr, addr_buf);
   137	
   138		ret = mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
   139		if (ret < 0) {
 > 140			dev_err(ctx->dev, "gen read failed: %d\n", ret);
   141			return ret;
   142		}
   143		dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
   144			buf[0], buf[1], buf[2], buf[3]);
   145	
   146		*val = get_unaligned_le32(buf);
   147		return ret;
   148	}
   149	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
