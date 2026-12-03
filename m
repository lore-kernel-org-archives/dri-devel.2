Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E95606A681
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0PKiFFS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB3F910E0FE;
	Thu,  3 Dec 2026 09:19:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B6DC10E519
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796289536; x=1827825536;
 h=date:from:to:cc:subject:message-id;
 bh=6eHHFKuK56QwjjwcEkJWFKLsjhSJeDhUtc8NN80/yls=;
 b=K0PKiFFSyZSNJ9aAXPcgziH8bovfa+UQPCcBbLuH9EFIR81zXNYw2ihU
 o/RHLPv+j2PKJJzurRO2AQbVjhKuz2MJnB8d6rA1xaJ34AnNgFkvqCrxH
 ro/TgMLLcjvcnOQ9aT/to2fzGreCi8QRfdP545d0nECl1f9kt4OBlFNpN
 Ulyy3PN2yQ3lsgzNEsUI1u0ayIzAx/3Lo21RoJ3+jZHUvYf1ZwT0CoYMl
 5IMxHP0Xvz9omZFgcPjN4LApfCMFi0cpL+1iF4ogD+4PoytyA/gU87L2R
 de26E5heFgPBt/c2MXJQjSlxTm+IAWkB60mNS3SVc/SRQfVmG/LNTBXrr Q==;
X-CSE-ConnectionGUID: mt4URfneSxOShLC0zcHGvQ==
X-CSE-MsgGUID: EZ1q9jO6RICTdDaCootA5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5257529"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5257529"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 01:18:55 -0800
X-CSE-ConnectionGUID: 9oBf2xuaT8qB9ylQ3Gfd+w==
X-CSE-MsgGUID: hwIDSFyrQ9uHOogRjDoVvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14006899"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1)
 ([10.211.93.152])
 by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 01:18:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZ2xn-000000003eK-0Lv2;
 Thu, 03 Dec 2026 09:18:51 +0000
Date: Thu, 03 Dec 2026 10:18:04 +0100
From: kernel test robot <lkp@intel.com>
To: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Riana Tauro <riana.tauro@intel.com>
Subject: [drm-misc:for-linux-next 2/2]
 drivers/gpu/drm/drm_ras.c:868:25: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203101329.rV8xRWbh-lkp@intel.com>
User-Agent: s-nail v14.9.25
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
X-Archived-By: <archiver.kernel.org>

tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git for-linux-next
head:   5d497f28288c605eeb35424b1b21095a8da9d29e
commit: e359433ebb682d4ae6b5def9ca9871a7cd7d9bb6 [2/2] drm/ras: Add retired-pages node type
config: i386-randconfig-2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203101329.rV8xRWbh-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203101329.rV8xRWbh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203101329.rV8xRWbh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/drm_ras.c:868:25: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/drm_ras.c:868:25: sparse:   also defined here

vim +868 drivers/gpu/drm/drm_ras.c

   852	
   853	/**
   854	 * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
   855	 * @list: Snapshot passed to the query_retired_pages() callback
   856	 * @page: Retired page to add
   857	 *
   858	 * Return: 0 on success, or -ENOMEM if @list cannot grow.
   859	 */
   860	int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
   861				      const struct drm_ras_retired_page *page)
   862	{
   863		struct drm_ras_retired_page *pages;
   864		u32 capacity;
   865	
   866		if (list->count == list->capacity) {
   867			capacity = max(16U, 2 * list->capacity);
 > 868			pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
   869			if (!pages)
   870				return -ENOMEM;
   871	
   872			list->pages = pages;
   873			list->capacity = capacity;
   874		}
   875	
   876		list->pages[list->count++] = *page;
   877	
   878		return 0;
   879	}
   880	EXPORT_SYMBOL(drm_ras_retired_pages_add);
   881	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
