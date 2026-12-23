Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E95606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R3aHtrFD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FE8189143;
	Wed, 23 Dec 2026 23:32:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 967B689143
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798068770; x=1829604770;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=q0B9f54eS47Riu56cOfyl8nqR7mkxZ32K2mZrQQizeg=;
 b=R3aHtrFDuuw6zJcQKYECLQydLpgJYk01/fINx4sWy6YzY99WKkB4+/UE
 BNi8WiO2/LGY/CxYHwZDOX9Ku1kIoHIn7+5RAAjS9qpElz04MeVQLJgDD
 JUr9uyxiAQDoPoenKQNY8IBGOq7458aG8S9MxvpIvhhLFDVrvmL4zKNJt
 qFvoKmR+OgNwFibEUMgCsw3xkHlD6x89Y2oyiDIMWeFTcr27dYGM1BqLB
 8sjNnIiUvsGzDIlYet+NglII/NiFI4G+iMQ7W2kiXRjbeUS+veS47kNkk
 O0UNn9yt9/LSROqouc5baMA+hy2Cw7bvmfyMFmZ6PprQxFvZ3gE5JgKPy A==;
X-CSE-ConnectionGUID: vnvEF1sATcKPmc+5jO41cg==
X-CSE-MsgGUID: Z5h6d0fFTIumChcH8++79g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7083863"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7083863"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:32:49 -0800
X-CSE-ConnectionGUID: 0mv6PSN/SK2GJB1WNLip7g==
X-CSE-MsgGUID: VH8twePkRsuUmUGj+qLRlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19166537"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 15:32:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgVp4-000000001Yt-0WFp;
 Wed, 23 Dec 2026 23:32:42 +0000
Date: Thu, 24 Dec 2026 00:32:19 +0100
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
Message-ID: <20261224002602.nQiOEdhd-lkp@intel.com>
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
config: m68k-randconfig-r2109-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224002602.nQiOEdhd-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224002602.nQiOEdhd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224002602.nQiOEdhd-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: drivers/gpu/drm/meson/meson_ivcs_hdmi.o: in function `meson_ivcs_hdmi_audio_set_acr':
>> drivers/gpu/drm/meson/meson_ivcs_hdmi.c:1499: undefined reference to `__udivdi3'
>> m68k-linux-ld: drivers/gpu/drm/meson/meson_ivcs_hdmi.c:1497: undefined reference to `__udivdi3'
   m68k-linux-ld: drivers/gpu/drm/meson/meson_ivcs_hdmi.c:1504: undefined reference to `__udivdi3'


vim +1499 drivers/gpu/drm/meson/meson_ivcs_hdmi.c

  1473	
  1474	/*
  1475	 * ACR configuration, ports the vendor set_aud_acr_pkt(). The N tables
  1476	 * are keyed by the pixel clock: it equals the TMDS char rate for
  1477	 * YUV422, is scaled by 16/bpc for YUV420 and by 8/bpc for RGB/YUV444.
  1478	 * N must be a multiple of 4 for Dolby Digital Plus, but the audio
  1479	 * codec type is not conveyed by the DRM bridge audio API, so that
  1480	 * case is skipped.
  1481	 */
  1482	static void meson_ivcs_hdmi_audio_set_acr(struct meson_ivcs_hdmi *priv,
  1483						  unsigned int sample_rate,
  1484						  enum drm_output_color_format cs,
  1485						  unsigned int bpc,
  1486						  unsigned long long tmds_char_rate)
  1487	{
  1488		unsigned long long pixel_freq = tmds_char_rate;
  1489		u32 n;
  1490	
  1491		/* CTS is generated from the measured TMDS clock, no FRL */
  1492		regmap_clear_bits(priv->regmap_core, ACR_CTS_CLK_DIV_IVCTX,
  1493				  ACR_CTS_CLK_DIV_IVCTX_FRL_SEL);
  1494	
  1495		if (cs == DRM_OUTPUT_COLOR_FORMAT_YCBCR420)
  1496			/* half of the pixels are carried by the TMDS link */
> 1497			pixel_freq = tmds_char_rate * 16 / bpc;
  1498		else if (cs != DRM_OUTPUT_COLOR_FORMAT_YCBCR422)
> 1499			pixel_freq = tmds_char_rate * 8 / bpc;
  1500	
  1501		if (cs == DRM_OUTPUT_COLOR_FORMAT_YCBCR422)
  1502			n = meson_ivcs_hdmi_audio_get_n_paras(sample_rate,
  1503							      COLORDEPTH_24B,
  1504							      pixel_freq / 1000);
  1505		else if (cs == DRM_OUTPUT_COLOR_FORMAT_YCBCR420)
  1506			n = meson_ivcs_hdmi_audio_get_n_paras(sample_rate, bpc,
  1507							      pixel_freq / 2 / 1000);
  1508		else
  1509			n = meson_ivcs_hdmi_audio_get_n_paras(sample_rate, bpc,
  1510							      pixel_freq / 1000);
  1511	
  1512		/* reg_aud_n is a 24 bits value, programmed as 3 bytes, little endian */
  1513		regmap_write(priv->regmap_core, N_SVAL1_IVCTX, n & 0xff);
  1514		regmap_write(priv->regmap_core, N_SVAL2_IVCTX, (n >> 8) & 0xff);
  1515		regmap_write(priv->regmap_core, N_SVAL3_IVCTX, (n >> 16) & 0xff);
  1516	}
  1517	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
