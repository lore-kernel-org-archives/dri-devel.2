Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9962606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQBiN07i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1396910E6C1;
	Thu,  3 Dec 2026 03:40:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8859D10E083;
 Thu,  3 Dec 2026 03:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796269219; x=1827805219;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=Ce4SL2rxHefaD6aY6nF0mpndsK8doSyelku8/VJzJGk=;
 b=hQBiN07iOFBdOQb5i+IEesAJp0fiN56APcV1LPKtOHqyF17g9Br032S4
 79jLelRWCz8rvGFjfrJtTYay0280h6KIao+KUM4tK5g7x5ZIsr97gfTHK
 cdV9vluw24Dos1GhclGu/IlLUrywR+UvOIatJlIFh9NV0C+/l1An5LgI4
 smckRAxgCRS5VdKx1NEfZVriWpNYafi4L9veiXlRpBH5ZgGA0bbOppBst
 TPVoHX6W7nFKX9tm6c67yafwDTH4CmPFT1R9PV+CeQI1DXj2E60HxIRMA
 U1FVuDQKxh3Xcd0J/pTPh/t5FzPutVwWYUJpeOurwrFXfH6gQJoVLJ+Br g==;
X-CSE-ConnectionGUID: EIfdpT2BRmW2i1+ELBbsPQ==
X-CSE-MsgGUID: DRaGnhAkT76zHRm6J9IFPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5128402"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5128402"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:40:18 -0800
X-CSE-ConnectionGUID: AElEpTSiQlyWzl6sojQcSw==
X-CSE-MsgGUID: dJAkgQ4fRQ2BiHDKFENZZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14261055"
Received: from aiddamse-mobl3.gar.corp.intel.com (HELO [10.247.148.61])
 ([10.247.148.61])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:40:16 -0800
Message-ID: <557d1d2d-fef5-410d-ab8c-7be2a3b53f6c@linux.intel.com>
Date: Thu, 3 Dec 2026 09:10:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/3] drm/xe: Expose retired VRAM pages via drm-ras
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 tejas.upadhyay@intel.com, zachary.mckevitt@oss.qualcomm.com
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
 <axBpzsm7tKwbLq92@intel.com>
Content-Language: en-US
From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
In-Reply-To: <axBpzsm7tKwbLq92@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-12-2026 00:26, Rodrigo Vivi wrote:
> On Wed, Dec 02, 2026 at 10:00:57AM -0500, Rodrigo Vivi wrote:
>> This is v8 of:
>>
>> https://lore.kernel.org/dri-devel/cover.1796060999.git.rodrigo.vivi@intel.com/
>>
>> Changes:
>> - Document the retired-pages node type in drm-ras.rst (Riana).
>> - Rebase on the enable_vram_page_offline configfs attribute, which
>>   fixes the build on today's drm-tip (Riana).
> Patches 1 and 2 pushed to drm-misc-next. Patch 3 depends on commit
> a6276b686dd3 ("drm/xe: Invert vram_page_offline configfs attribute")
> that is only on drm-xe-next. So, it will go through
> drm-xe-next after the next backmerge of drm-next later.
>
> Thank you all.

Thanks Rodrigo for owning it and taking it to conclusion, appreciate
your help.

Regards,
Aravind.
>
>> Userspace consumers:
>> - IGT test and tool:
>>   https://lore.kernel.org/igt-dev/20261127181133.801215-10-rodrigo.vivi@intel.com/T/#t
>> - Level Zero sysman:
>>   https://github.com/intel/compute-runtime/pull/1071
>> - XPU Manager:
>>   https://github.com/intel/xpumanager/pull/200
>>
>> The node can also be read with the in-tree ynl tool, without any changes:
>>
>>   ./tools/net/ynl/pyynl/cli.py --spec Documentation/netlink/specs/drm_ras.yaml \
>>       --dump get-retired-pages --json '{"node-id": 2}'
>>
>> Thanks,
>> Rodrigo.
>>
>> Aravind Iddamsetty (2):
>>   drm/ras: Add retired-pages node type
>>   drm/xe: Expose retired VRAM pages via drm-ras
>>
>> Rodrigo Vivi (1):
>>   drm/ras: Check the node type in node lookups
>>
>>  Documentation/gpu/drm-ras.rst            |  23 +-
>>  Documentation/netlink/specs/drm_ras.yaml |  78 ++++++-
>>  drivers/gpu/drm/drm_ras.c                | 282 +++++++++++++++++++++--
>>  drivers/gpu/drm/drm_ras_nl.c             |  26 +++
>>  drivers/gpu/drm/drm_ras_nl.h             |   6 +
>>  drivers/gpu/drm/xe/xe_drm_ras.c          |  78 +++++++
>>  drivers/gpu/drm/xe/xe_drm_ras.h          |   1 +
>>  drivers/gpu/drm/xe/xe_ras.c              |   2 +
>>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c     |  58 +++++
>>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.h     |   2 +
>>  include/drm/drm_ras.h                    |  68 ++++++
>>  include/uapi/drm/drm_ras.h               |  34 ++-
>>  12 files changed, 633 insertions(+), 25 deletions(-)
>>
>> -- 
>> 2.56.0
>>
