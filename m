Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC66C606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZpgRuL+k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17F0A1124F9;
	Thu,  3 Dec 2026 10:18:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 242521122DE;
 Thu,  3 Dec 2026 10:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796293090; x=1827829090;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=nyLip3GjFZMdW/gEhqTQxRa3XOOxQor6lnFI3uQIfa0=;
 b=ZpgRuL+k/xY566YshhDuv2f2SwmX9/5y7uk9xn6pBVSJaSIef3xo/dMK
 /fuC6K8OkiWwpGonjyFI+cRP71LytUJgaFRxQEt2KR0OKSiVjIg4jES7t
 D8I/zV8xqRhDadKef2Sts57pTJIJ8Dwtln0h7PO9uW5w2uiFSOs8RPxmE
 Fiq02Hd7+ZNElwCVgG0DcpVN0O6HYdt80ysCA2kLwwg5tfE2XTqMSavBY
 m832p+8Ecu6OQwAoW5zWPelEBF5sOKg+CmJgzv5FNXfHHJsyjMTCkYqB1
 qZPOgsDWm+hTgd8AlRDf4RldafHK+PtvGXoB5pehPJ3En+DRyIelxu+3O Q==;
X-CSE-ConnectionGUID: gkgGmRWnQYiS7PObyuzczg==
X-CSE-MsgGUID: +w8IbBnyTQmg4jlRPM98Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5294229"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5294229"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:18:09 -0800
X-CSE-ConnectionGUID: o8EQXlMwS3OGZtvs7fjzOQ==
X-CSE-MsgGUID: Wf2VrOgJSdi9MAkNBY1ZFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="15439912"
Received: from alekseim-mobl.ger.corp.intel.com (HELO [10.245.244.94])
 ([10.245.244.94])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:18:07 -0800
Message-ID: <ba315743-92e1-44e4-b39b-637776ef7939@intel.com>
Date: Thu, 3 Dec 2026 10:18:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] drm/xe: Undo pinned BO eviction on suspend failure
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 DRI-devel <dri-devel@lists.freedesktop.org>
References: <20261203085321.235694-1-thomas.hellstrom@linux.intel.com>
 <20261203085321.235694-2-thomas.hellstrom@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261203085321.235694-2-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 08:53, Thomas Hellström wrote:
> Pinned VRAM BOs are evicted at suspend by copying their contents to a
> backup object, while the BOs themselves remain in VRAM. Pinned kernel
> BOs are additionally moved to the evicted lists.
> 
> If suspend fails after some or all pinned BOs have been evicted, either
> in xe_bo_evict_all() itself, for example due to -ENOMEM when allocating
> a backup object, or in a later suspend step, nothing undoes this, and
> the device continues operating with the stale backups. That causes:
> 
> - A subsequent suspend skipping the BOs on the evicted lists, and the
>    following resume overwriting their VRAM contents with stale data.
> - The backup objects of pinned external BOs being leaked through a
>    reference cycle when the BOs are later unpinned.
> - A subsequent PM notifier prepare step hitting the
>    xe_assert(xe, !bo->backup_obj) in xe_bo_notifier_prepare_pinned().
> 
> This has been an issue since the initial driver. Before commit
> 86f69c26113c ("drm/xe: use backup object for pinned save/restore"),
> pinned BOs were instead moved out of VRAM, and with a failed suspend,
> the GuC would continue to access the freed VRAM through the GGTT while
> the CPU would access the moved copy. This patch only addresses the
> backup object scheme.
> 
> Add xe_bo_evict_all_undo() that drops the backup objects created by the
> eviction and moves the pinned kernel BOs back to the present lists, and
> call it on failure in xe_bo_evict_all() and on failures after
> xe_bo_evict_all() in the system- and runtime suspend paths. Backup
> objects pre-allocated by the PM notifier are kept and released as
> usual by the notifier.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Fixes: 86f69c26113c ("drm/xe: use backup object for pinned save/restore")
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: intel-xe@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v6.16+
> Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

