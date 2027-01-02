Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1785E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 04:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QimqnLAR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79A4610E2A1;
	Sat,  2 Jan 2027 04:05:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FF0F10E2A1
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798862705; x=1830398705;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=6pAp+NI384cV1X5CqIqKGPYy2elhyTzCs5ECv0/rPlw=;
 b=QimqnLAR/4IKI4HQd+epui31VeE09XX3Z1Bd+rhIudfPEtP0ocJfbtTu
 rs5rhzLt2ZNLQepc4jNHMpU7Rypw0U6LGuc/Y5PaQJTEn/id/ezcq8fGf
 9zgGQOnKujVJBmZb26rOj7N7y4Og31ZidWbdhoG/tmcaaEX0rz3FDXVt7
 8mfOklChJKnAA2EDAl3JtfW6GsvYQvAzGRluoHOZg7LHxHzvEYyrcxfA/
 LTIIffu9ko0BVgHHH2mmYBmoMLUyN9tMzQJa9/6a+c8mnuDkuQfC4DJPv
 cmWAR9/rysCQRHKxmELt6PPd3oPPWDrqUU+WYzBTuT82qDs4sNbJ8FXVH Q==;
X-CSE-ConnectionGUID: zbxOjsqLR/awsFxv/E2F/g==
X-CSE-MsgGUID: IVt5FaEBTb+a+1pHok3pHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7653989"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7653989"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Jan 2027 20:05:04 -0800
X-CSE-ConnectionGUID: Hn/ltYVQSP6cJe6R3mCH+A==
X-CSE-MsgGUID: K7XkOCJ4SNaiFranwovq8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; d="scan'208";a="21855212"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c)
 ([10.211.93.152])
 by fmviesa010.fm.intel.com with ESMTP; 01 Jan 2027 20:05:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xjqMV-0000000018Z-3yQT;
 Sat, 02 Jan 2027 04:04:59 +0000
Date: Sat, 2 Jan 2027 05:04:25 +0100
From: kernel test robot <lkp@intel.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backlight: qcom-wled: disable OVP IRQ outside
 wled->lock
Message-ID: <20270102045904.Qvm83XAs-lkp@intel.com>
References: <179881396506.30927.16467473423046714002@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179881396506.30927.16467473423046714002@whu.edu.cn>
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

Hi Keqin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on lee-leds/for-leds-next]
[also build test WARNING on drm-misc/drm-misc-next drm-tip/drm-tip linus/master v7.4]
[cannot apply to linux-review/Keqin-Zhang/backlight-qcom-wled-use-disable_irq_nosync-for-OVP-IRQ-under-wled-lock/20261222-111719 lee-backlight/for-backlight-next lee-backlight/for-backlight-fixes next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Keqin-Zhang/backlight-qcom-wled-disable-OVP-IRQ-outside-wled-lock/20270101-223245
base:   https://git.kernel.org/pub/scm/linux/kernel/git/lee/leds.git for-leds-next
patch link:    https://lore.kernel.org/r/179881396506.30927.16467473423046714002%40whu.edu.cn
patch subject: [PATCH v2] backlight: qcom-wled: disable OVP IRQ outside wled->lock
config: m68k-randconfig-r2105-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102045904.Qvm83XAs-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102045904.Qvm83XAs-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/video/backlight/qcom-wled.c:349:1-20: wled_ovp_irq_enable() asserts &wled->enable_lock is held but lacks __must_hold(&wled->enable_lock) or __must_hold_shared(&wled->enable_lock)

vim +349 drivers/video/backlight/qcom-wled.c

   346	
   347	static void wled_ovp_irq_enable(struct wled *wled, bool enable)
   348	{
 > 349		lockdep_assert_held(&wled->enable_lock);
   350	
   351		if (wled->ovp_irq <= 0)
   352			return;
   353	
   354		if (enable) {
   355			/*
   356			 * The hardware generates a storm of spurious OVP
   357			 * interrupts during soft start operations. So defer
   358			 * enabling the IRQ for 10ms to ensure that the
   359			 * soft start is complete.
   360			 */
   361			if (!wled->ovp_irq_enabled) {
   362				wled->ovp_irq_enabled = true;
   363				schedule_delayed_work(&wled->ovp_work, HZ / 100);
   364			}
   365		} else {
   366			if (wled->ovp_irq_enabled) {
   367				wled->ovp_irq_enabled = false;
   368				if (!cancel_delayed_work_sync(&wled->ovp_work))
   369					disable_irq(wled->ovp_irq);
   370			}
   371		}
   372	}
   373	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
