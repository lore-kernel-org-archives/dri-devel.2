Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255E8606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iZLtXegK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B42A10F6B8;
	Mon, 21 Dec 2026 14:26:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D683410F6B5;
 Mon, 21 Dec 2026 14:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863205; x=1829399205;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=ADMD4XnJWPz3gkz/qm0sfW9yexkiaBKw5Wy6btMFDww=;
 b=iZLtXegK446hAVO3n/eRwu8s40G3wh2QGLHsbyZSry7Lz2DWQZG7jcEE
 J9M1E8Z1xRqCC6DN1BI4pMVnRHRW7+zfazFGXotb3efMy/EOziqU4KoFL
 yUUR0JnxymgdOD5+TabbV1f9I7uWKAp7cr6ZrDFgLbpYTYLYKExEvar48
 wTdys8CjLzblkwjHfAPpTYY7/EhZsGXjpF+4O1mplnBx1lTBNAYH5sE5Q
 nlpQKv/EPCmH9Ubdqn2leFoQgrFYdRtxy83Y81SE2A2xe9oqjOE8lceOV
 G6P+gsx01PU4W4rT71KAO/qVlni9ti1zP4aOWFNJeETe1ZPKFz/AE5zPP Q==;
X-CSE-ConnectionGUID: rH+g2VZTR8WzJCyDDdNIGg==
X-CSE-MsgGUID: h/NF5txdSP2QXPWWM+qcKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6961246"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6961246"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:26:45 -0800
X-CSE-ConnectionGUID: p1rc5kI7QkGvdFZZPnf6CA==
X-CSE-MsgGUID: u90ivaZbTzapK66n1K4RJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18795444"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed)
 ([10.211.93.152])
 by fmviesa004.fm.intel.com with ESMTP; 21 Dec 2026 06:26:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfeLZ-000000000Q3-2oOc;
 Mon, 21 Dec 2026 14:26:41 +0000
Date: Mon, 21 Dec 2026 15:26:31 +0100
From: kernel test robot <lkp@intel.com>
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 ville.syrjala@linux.intel.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, cengjianeng@huaqin.corp-partner.google.com
Subject: Re: [PATCH v7 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Message-ID: <20261221152435.66YV0tLR-lkp@intel.com>
References: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi cengjianeng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on drm-misc/drm-misc-next]
[also build test WARNING on drm-i915/for-linux-next drm-i915/for-linux-next-fixes drm-tip/drm-tip linus/master v7.4 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/cengjianeng/drm-i915-panel-anchor-VRR-on-the-highest-vrefresh-mode-of-the-panel/20261221-143836
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng%40huaqin.corp-partner.google.com
patch subject: [PATCH v7 1/2] drm/edid: prefer the highest vrefresh native mode for adaptive sync panels
config: riscv-defconfig (https://download.01.org/0day-ci/archive/20261221/20261221152435.66YV0tLR-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221152435.66YV0tLR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221152435.66YV0tLR-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/drm_edid.c:3171:6: warning: variable 'cur_mode' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
    3171 |         if (!first)
         |             ^~~~~~
   drivers/gpu/drm/drm_edid.c:3174:27: note: uninitialized use occurs here
    3174 |         list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
         |                                  ^~~~~~~~
   include/linux/list.h:898:29: note: expanded from macro 'list_for_each_entry_from'
     898 |         for (; !list_entry_is_head(pos, head, member);                  \
         |                                    ^~~
   include/linux/list.h:826:16: note: expanded from macro 'list_entry_is_head'
     826 |         list_is_head(&pos->member, (head))
         |                       ^~~
   drivers/gpu/drm/drm_edid.c:3171:2: note: remove the 'if' if its condition is always true
    3171 |         if (!first)
         |         ^~~~~~~~~~~
    3172 |                 return;
   drivers/gpu/drm/drm_edid.c:3169:35: note: initialize the variable 'cur_mode' to silence this warning
    3169 |         struct drm_display_mode *cur_mode, *preferred_mode = NULL, *candidate = NULL;
         |                                          ^
         |                                           = NULL
   1 warning generated.


vim +3171 drivers/gpu/drm/drm_edid.c

  3148	
  3149	/*
  3150	 * Prefer the highest refresh rate mode among the descriptor modes starting
  3151	 * at @first matching the preferred mode's resolution.
  3152	 *
  3153	 * Some eDP panels provide several detailed timings with the same resolution
  3154	 * but a different refresh rate, and the first (preferred) one is not the
  3155	 * highest refresh rate. Drivers that need a stable anchor for VRR based
  3156	 * refresh rate switching cannot rely on the EDID preferred timing in that
  3157	 * case. Promote the highest refresh rate mode with the same resolution to be
  3158	 * the preferred mode.
  3159	 *
  3160	 * Should be called right after the timing descriptors have been added, to
  3161	 * make sure the candidates only come from the panel's own timing
  3162	 * descriptors: the base block detailed timings for the first call, and the
  3163	 * modes added by add_displayid_detailed_modes() for the second one.
  3164	 */
  3165	static void
  3166	edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
  3167					  struct drm_display_mode *first)
  3168	{
  3169		struct drm_display_mode *cur_mode, *preferred_mode = NULL, *candidate = NULL;
  3170	
> 3171		if (!first)
  3172			return;
  3173	
  3174		list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
  3175			if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
  3176				preferred_mode = cur_mode;
  3177				break;
  3178			}
  3179		}
  3180	
  3181		/* No preferred mode was marked by the EDID parsing, do not fabricate
  3182		 * one here.
  3183		 */
  3184		if (!preferred_mode)
  3185			return;
  3186	
  3187		if (!mode_is_valid_timing(preferred_mode)) {
  3188			drm_dbg_kms(connector->dev,
  3189				    "[CONNECTOR:%d:%s] invalid preferred timing, not fixing up\n",
  3190				    connector->base.id, connector->name);
  3191			return;
  3192		}
  3193	
  3194		list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
  3195			if (cur_mode->hdisplay != preferred_mode->hdisplay ||
  3196			    cur_mode->vdisplay != preferred_mode->vdisplay)
  3197				continue;
  3198	
  3199			if (!mode_flags_match(cur_mode, preferred_mode))
  3200				continue;
  3201	
  3202			if (!mode_is_valid_timing(cur_mode))
  3203				continue;
  3204	
  3205			if (!candidate || mode_vrefresh_gt(cur_mode, candidate))
  3206				candidate = cur_mode;
  3207		}
  3208	
  3209		if (!candidate || candidate == preferred_mode)
  3210			return;
  3211	
  3212		drm_dbg_kms(connector->dev,
  3213			    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
  3214			    " replaced by " DRM_MODE_FMT "\n",
  3215			    connector->base.id, connector->name,
  3216			    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
  3217	
  3218		list_for_each_entry(cur_mode, &connector->probed_modes, head)
  3219			cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
  3220	
  3221		candidate->type |= DRM_MODE_TYPE_PREFERRED;
  3222	}
  3223	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
