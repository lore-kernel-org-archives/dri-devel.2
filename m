Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09673606A32E
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UfXvsGqC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78CE010E08F;
	Tue,  1 Dec 2026 06:35:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0204810E08F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 06:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796106918; x=1827642918;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=hJi9Sb5oH82OEUjh6gwTdFfjgZSCD9AtxPlp6Q3QneM=;
 b=UfXvsGqCPB9gs+oxp0uDS0WMVfrN2LW5pvxiF1I1txctbWiLizbjFOWq
 JPrRi+p01MF0ZAgtDy9AlFZrHNm77qZRT8vztfJEaB/sIRjRVTszd5r4g
 CVmKLKcEX5kD25/nDcGNvSRTTzosxuMa2Cr8j/G2RyGSfIW2HHgXWxQ5P
 Bn5Tzhapk38ixFyEz1geE5M8cpJKwpXFo188gS48Jnb8z/jr6zCTQD0u/
 jJy7AvOSHWf8XAEa43aMZWU8TzfmYcJpNhFso476Bx7yeF+PEwGlTfWYf
 0K4BgrhnDZ99kIYrWslIK0oB0aNjIqp9gx2GsDsqlkki9E2jYr7erD9OE w==;
X-CSE-ConnectionGUID: gXNlQkozTCe6Yh7W+o5ujQ==
X-CSE-MsgGUID: 46U2XXBZRny3UOAUEroLDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4820939"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4820939"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 22:35:18 -0800
X-CSE-ConnectionGUID: NmFI3Q1bSoOfRuN+9kCadQ==
X-CSE-MsgGUID: zAFnsaZ4QZaGVC3QR3cHvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13449089"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 22:35:12 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xYHSH-00000001cHd-0TUh;
 Tue, 01 Dec 2026 06:35:09 +0000
Date: Tue, 1 Dec 2026 14:35:06 +0800
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261201142448.WLRU9hnS-lkp@intel.com>
References: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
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

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-leds-backlight-Add-Awinic-AW99703-backlight/20261130-200807
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261130-bl-aw99703-upstr-v1-2-986a15505ad7%40kemnade.info
patch subject: [PATCH 2/4] video: backlight: Add Awinic AW99703
config: sparc-randconfig-1000-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201142448.WLRU9hnS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/video/backlight/aw99703.c:419:12: warning: 'aw99703_runtime_resume' defined but not used [-Wunused-function]
    static int aw99703_runtime_resume(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/video/backlight/aw99703.c:399:12: warning: 'aw99703_runtime_suspend' defined but not used [-Wunused-function]
    static int aw99703_runtime_suspend(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~~


vim +/aw99703_runtime_resume +419 drivers/video/backlight/aw99703.c

   398	
 > 399	static int aw99703_runtime_suspend(struct device *dev)
   400	{
   401		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   402		int ret;
   403	
   404		aw99703_set_work_mode(drvdata, 0);
   405	
   406		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
   407		if (ret < 0)
   408			return ret;
   409	
   410		ret = regulator_disable(drvdata->vin);
   411		if (ret < 0) {
   412			ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   413			return ret;
   414		}
   415	
   416		return 0;
   417	}
   418	
 > 419	static int aw99703_runtime_resume(struct device *dev)
   420	{
   421		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   422		int ret;
   423	
   424		ret = regulator_enable(drvdata->vin);
   425		if (ret < 0)
   426			return ret;
   427	
   428		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   429		if (ret < 0) {
   430			ret = regulator_disable(drvdata->vin);
   431			return ret;
   432		}
   433	
   434		usleep_range(250, 1000);
   435	
   436		aw99703_backlight_init(drvdata);
   437		aw99703_set_brightness(drvdata, drvdata->brightness);
   438		return 0;
   439	}
   440	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
