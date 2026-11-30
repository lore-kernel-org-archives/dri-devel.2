Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1A1606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTooJpA9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3889310E0A3;
	Mon, 30 Nov 2026 05:47:30 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA5FD10E0A3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:47:24 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so9101132f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 21:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796017643; x=1796622443; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :message-id:subject:cc:to:from:date:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
 b=vTooJpA99LbDP1MHO4TpfZ0QCQnAsSuh6c4e91IC6DF8yqmg1azfCClVo+aUdF2hxq
 x8QHrcNwKCf/lVX+k78O77JV+571QpWVNf0ZZNcPJC195uO1CaRTt2dnp3IFGKBOqtda
 LUEqWwYEaH9xx3Z+feQUi5IcQZ5ivdfFldMUXtGTs9RE+NLtMFs7I5PEXZXLE3nFJZHl
 qq90a6YoT2KZuwRl9uY/vn5ShWj9EGD5vxtIImXMYhm79ECpG4JNX7lTkCM85h4zj3XZ
 DrH1GMdzMRgBLI5yIF/fCUQH/JsmejuG792MAtvAdXby6jmLJEvmNcWBQP2qaE/PWXny
 9TTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796017643; x=1796622443;
 h=in-reply-to:content-disposition:content-type:mime-version
 :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
 b=LlZX3wx07qsfs67Foc4VyW9nSQ3qT2w0HEPFqfc2ATh21b3j3VxUidvJDYRAof69cc
 0BdShT0swnMDQwG9lm2zj9lQnBBihntVkacEk5617bFSP+uveYG+1+fura+FaCHjeNeJ
 5vOwSjgesYFVA2X8l3UxRBVqzUGn+LCv2D7wRMajYD7uxgcamXIGDkmk1skAe7cNwK8J
 onagvJ0nqt/UgBfp9iz+SjhCivfE1Piw5lPIqwuxCZHEkd/9BP7OxvdaHpoUPuxYXQtp
 t8dbOntqpuB6tGJ7CV+s3ozfKvjNSM19p3vQlZJzI0U0NQtz0VFwr9vWu8++cKIRiLdo
 2BXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFONuLd7dboRLue7KRpuXV3Is85J1j81TFRJFKIlJnkmH1YNGhOvLHebo8UhS8OyEzvxK3IF9O5A/A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8JOAF8f2yI6iuLVRNdHPyyObwuHhT+uvaGVdLiJe7iSOohgMDe
 Fu3LF9JyG+Mp5z7XuZ2jaIO3wz2TmSHWsjMxx6ujYJm7P/vGeAVadyLL
X-Gm-Gg: AZFdTZeQQH3rDtgatPk7AQnw9uUfX1D21UoLkZBXjZaa8Dlr3vSjFzD26ez58T39E+v
 4UiMmInlSNncpPDtco/DfJO10myg3j/9Q80Zrd/3lAwtNeJ8UqYHaUXJj20FgvdDXMhHNdczAg5
 Csz5HxBHg4vluDsMO17Ex5kbL3yOTON+mUA0rARBu1hz7mQD0VlXAIuWX83UNnXhsV9ejwjVwQi
 Kmzwk+kSA0upd7z7AQiuE3ZDAsja/ZmDyRQxz7qd/hmxIJWn7k4spf7HiVrvaCadiJyA6ipS5MO
 BLjpYkLLrVsj7OzWRSoz8+tiR+59BvlhaOlUnMH4iluzSwtrU67q66rT2xEUw91e+ie+73osch3
 ik21kgFqYoEtCVxF9GU7ak22A4hPZFkaCu95ZjEoRhe3vouYwi6+kn9Pf2D5hBgxgvaokvwSDmo
 y8Uom+OJm+X8YCMgoC2uy3YIXGxTZQ75nQ1w0rWF+5dOWWCbjD5HaTs8wLiOG4A3bslNDxLVQqX
 tpLkf5Pp8/EhBnCKLo1J/XyL48/JX5ea0jn11OEfvv16lJwBlO3G+wHQEebHNZrdcOKbYj537S5
 Zhv1qD/POC+CQfTzXfeLtAkK2Z1TTP0kBQCMJQqhE/+eA30v/0ZTCr16iI93Q1d5bud5oaX8B4v
 yuq8Y+BIqFGxoAVMzq+5u9JtI7MpilFg7e/bp4Bh2rxsBXb+fhGBqJeXwYrQNaenntzo=
X-Received: by 2002:a05:6000:299c:20b0:4a7:9630:7b4c with SMTP id
 ffacd0b85a97d-4abb9459073mr45637905f8f.47.1796017642876; 
 Sun, 29 Nov 2026 21:47:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf680fsm71376677f8f.14.2026.11.29.21.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:47:21 -0800 (PST)
Date: Mon, 30 Nov 2026 08:47:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>,
 Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific
 HPD detection scheme
Message-ID: <20261127191930.YPrJQfCE-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125112141.1434903-13-damon.ding@rock-chips.com>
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damon,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/drm-bridge-Select-VIDEOMODE_HELPERS-for-DRM_OF_DISPLAY_MODE_BRIDGE/20261125-192122
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261125112141.1434903-13-damon.ding%40rock-chips.com
patch subject: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific HPD detection scheme
config: riscv-randconfig-2200-20261127 (https://download.01.org/0day-ci/archive/20261127/20261127191930.YPrJQfCE-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c:163 analogix_dp_reset() error: we previously assumed 'dp->plat_data' could be null (see line 136)

vim +163 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c

3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  129  void analogix_dp_reset(struct analogix_dp_device *dp)
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  130  {
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  131  	u32 reg;
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  132  
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  133  	analogix_dp_stop_video(dp);
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  134  	analogix_dp_enable_video_mute(dp, 0);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  135  
709445fb6fc57aa drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-06-01 @136  	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
                                                                                                            ^^^^^^^^^^^^^
Can this really be NULL?

4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  137  		reg = RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  138  			SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  139  	else
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  140  		reg = MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  141  			AUD_FIFO_FUNC_EN_N | AUD_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  142  			HDCP_FUNC_EN_N | SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  143  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  144  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  145  
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  146  	reg = SSC_FUNC_EN_N | AUX_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  147  		SERDES_FIFO_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  148  		LS_CLK_DOMAIN_FUNC_EN_N;
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  149  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_2);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  150  
a2c81bc12c81189 drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-07-18  151  	usleep_range(20, 30);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  152  
bf63a72ea005d5e drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-08-28  153  	analogix_dp_lane_mapping(dp);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  154  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  155  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_1);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  156  	writel(0x40, dp->reg_base + ANALOGIX_DP_SYS_CTL_2);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  157  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_3);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  158  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_4);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  159  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  160  	writel(0x0, dp->reg_base + ANALOGIX_DP_PKT_SEND_CTL);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  161  	writel(0x0, dp->reg_base + ANALOGIX_DP_HDCP_CTL);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  162  
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25 @163  	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
                                                                                                                                    ^^^^^^^^^^^^^^^^^^^^^^^
Because if so we are screwed.

b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  164  		writel(0x80, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  165  		writel(0xbb, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  166  	} else {
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  167  		writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  168  		writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  169  	}
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

