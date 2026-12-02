Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0F9606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I5wYLcae
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 728641121F1;
	Wed,  2 Dec 2026 13:08:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38A6C10EA1A;
 Wed,  2 Dec 2026 13:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216932; x=1827752932;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=evEK0G/cabo4pJ2QeXpa0gJ/LjE0xcDwP9+6f1Ed4bM=;
 b=I5wYLcaeSPztvxhIkt9cUb5MI/y21RIbuRHPLJwwPZ3tOoo9zRKCYMT1
 gwJ4yHDTYmMKgnF1XuhbdA6n95BTAUJ+LbZX4r+XRqGfhyzLVtXrEDeoi
 Wd3rbkCQ9Veiqe81IH02HuajfP3hp7wtKS8sgP3FkYzeBDempeBo9ha0z
 a05ioaXV1xvgQrBxvk4Cn/+jhAONFiAzPpKXhDaWFcufQDp3AXh+AfVkl
 aeyEYR2AnJ0mHtbWC6zNyvCDHMbdGbdaSwQJso1Xsidl53c4YWyXQn4Dc
 v+HwpzBu22TU7LPgt7YhruMqFM94MUCZaW636fVqolDkPVGMTNKNjn7Pv g==;
X-CSE-ConnectionGUID: Zv5b2HXzQuyJBFyRrjhhfQ==
X-CSE-MsgGUID: dTkN+fvWTFanEL+WLfQYyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5139063"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5139063"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:08:50 -0800
X-CSE-ConnectionGUID: LC1C5XZdRBmZQmn1+VCfXA==
X-CSE-MsgGUID: AFapa9iTTa6Mmyk+Bz/AFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13730349"
Received: from inaky-mobl1.amr.corp.intel.com (HELO [10.245.245.166])
 ([10.245.245.166])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:08:45 -0800
Message-ID: <33bc311d-a43a-4f40-8539-4fec1a59b8ac@intel.com>
Date: Wed, 2 Dec 2026 13:08:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/20] drm/xe/eudebug: Introduce discovery for resources
To: Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: simona.vetter@ffwll.ch, matthew.brost@intel.com,
 christian.koenig@amd.com, thomas.hellstrom@linux.intel.com,
 joonas.lahtinen@linux.intel.com, gustavo.sousa@intel.com,
 jan.maslak@intel.com, dominik.karol.piatkowski@intel.com,
 rodrigo.vivi@intel.com, andrzej.hajda@intel.com, maciej.patelczyk@intel.com,
 gwan-gyeong.mun@intel.com, michal.wajdeczko@intel.com,
 dri-devel@lists.freedesktop.org,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-7-mika.kuoppala@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261109135549.4128280-7-mika.kuoppala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/11/2026 13:55, Mika Kuoppala wrote:
> A debugger connection can occur after a client has created
> and destroyed an arbitrary number of resources. To support
> this, we need to relay all currently existing resources to
> the debugger. The client is held on selected ioctls until
> this discovery process, run in the connect ioctl, is complete.
> 
> Based on discovery work by Maciej Patelczyk for the i915 driver.
> 
> v2: - use rw_semaphore to block DRM ioctls during discovery (Matthew)
>      - only lock according to ioctl at play (Dominik)
> v4: - s/discovery_lock/ioctl_lock
>      - change lock to be per xe_file as is connections
> v5: - helper to get eudebug instance during discovery (Maciej)
> v6: - complete_all even if no client (Sashiko)
>      - don't flush on detach (Sashiko)
> v7: - guard close with ioctl lock (Sashiko)
> v8: - discovery lock comment fix (Maciej)
> v9: - disconnect on failed discovery (Sashiko)
>      - avoid close race (Sashiko)
> v10: - unordered discovery workqueue (Sashiko)
> v11: - -EBUSY only from the ioctls that wait for discovery, keep
>         -ENOTTY (review-prompts)
> v12: - discover in the connect ioctl, no worker, killable gate (Mika)
> v13: - exec queue uapi, helpers and exports moved to their users (Sashiko)
>       - scoped ioctl_lock in attach, no goto next to __free() (Sashiko)
> 
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Dominik Grzegorzek <dominik.grzegorzek@intel.com>
> Co-developed-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
> Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> Acked-by: Matthew Brost <matthew.brost@intel.com> #locking

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
