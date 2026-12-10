Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51507606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hIc1PRcb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7F7B10E448;
	Thu, 10 Dec 2026 04:17:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE0D010E04B;
 Thu, 10 Dec 2026 04:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796876232; x=1828412232;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=kesGprBjis7MAxPVj2b8CKt9PD9DH7Zd/wTjnsb34K8=;
 b=hIc1PRcbWIjhUNBqqrFQJwAvadjTa+ZEBo8RT75AM8R8L7PrHLsUAqPi
 ngTZChOfTai13ZPKQGnFeo6Ppz4Xqlyl7XRVV9omBxeIgvoBlydaiEl8x
 bGrJ8DAHWn/1ukfqL2la6upHzgzBTKdVZMes9gGHZ2wte9Hi7VurPgWf4
 5uKyjRL0ZTIyZrvOA364musHvSvwbE69hHlgV2zq1RCm2gvrwfgmHvj8l
 WZDE1Dp4U2R9kDxPB6kiAc8CAnYcO6V9RMeHY+kAZhpXtiIgkq4/nMIil
 /yLTiIXo/bhsVRDOu2FUEhEoODnpH+mAjvQZK62BjWf5KPc71ATxkK7FW w==;
X-CSE-ConnectionGUID: a39GWTldSsSlySTFZz71Tw==
X-CSE-MsgGUID: Y/CrWpc8To6Gs8VmaglPlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5766349"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5766349"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:17:12 -0800
X-CSE-ConnectionGUID: 6bltbOVBToexraPPu8xOvQ==
X-CSE-MsgGUID: H8ej40FtQOSTErirEbSt0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15294691"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 20:17:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xbVad-000000004k3-1QPF;
 Thu, 10 Dec 2026 04:17:07 +0000
Date: Thu, 10 Dec 2026 12:17:03 +0800
From: kernel test robot <lkp@intel.com>
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 ville.syrjala@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 dri-misc@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
Message-ID: <20261210115802.7T20SsKz-lkp@intel.com>
References: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi cengjianeng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on drm-misc/drm-misc-next]
[also build test WARNING on drm-i915/for-linux-next drm-i915/for-linux-next-fixes drm-tip/drm-tip linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/cengjianeng/drm-edid-prefer-the-highest-vrefresh-native-mode-for-adaptive-sync-panels/20261209-173610
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261209093611.1839943-3-cengjianeng%40huaqin.corp-partner.google.com
patch subject: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261210/20261210115802.7T20SsKz-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210115802.7T20SsKz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210115802.7T20SsKz-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_panel.c: In function 'intel_panel_fixed_mode_vrr_highest':
>> drivers/gpu/drm/i915/display/intel_panel.c:179:13: warning: unused variable 'vrefresh' [-Wunused-variable]
     179 |         int vrefresh = drm_mode_vrefresh(mode);
         |             ^~~~~~~~


vim +/vrefresh +179 drivers/gpu/drm/i915/display/intel_panel.c

   156	
   157	/*
   158	 * Pick the fixed mode which drives the panel at the highest vrefresh of the
   159	 * family of @mode. Only used without a vrr_ref_mode, to anchor the pixel clock
   160	 * family the pipe is started on: VRR can only stretch the vblank down, so every
   161	 * lower refresh rate of the family stays reachable from that anchor without a
   162	 * full modeset.
   163	 *
   164	 * Membership of the family is decided with is_vrr_compatible() rather than by
   165	 * comparing the resolution, which also matches the fixed modes of a different
   166	 * pixel clock family (e.g. alternate EDID timings for the same resolution).
   167	 * Stretching the vblank of such a mode cannot reach the refresh rate requested
   168	 * for @mode.
   169	 *
   170	 * Modes the panel fitter would need to scale are not considered: the pipe is
   171	 * always driven at the resolution of @mode, so @mode itself still gets picked
   172	 * when no unscaled fixed mode of its family can reach its vrefresh.
   173	 */
   174	static const struct drm_display_mode *
   175	intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
   176					   const struct drm_display_mode *mode)
   177	{
   178		const struct drm_display_mode *fixed_mode, *best_mode = NULL;
 > 179		int vrefresh = drm_mode_vrefresh(mode);
   180	
   181		list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
   182			int fixed_mode_vrefresh = drm_mode_vrefresh(fixed_mode);
   183	
   184			if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
   185				continue;
   186	
   187			if (!is_vrr_compatible(fixed_mode, mode))
   188				continue;
   189	
   190			if (fixed_mode->hdisplay != mode->hdisplay ||
   191			    fixed_mode->vdisplay != mode->vdisplay)
   192				continue;
   193	
   194			if (!best_mode ||
   195			    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
   196				best_mode = fixed_mode;
   197		}
   198	
   199		return best_mode ?: intel_panel_fixed_mode(connector, mode);
   200	}
   201	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
