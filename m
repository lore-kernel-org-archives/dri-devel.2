Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D365E606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iSSjTDNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3803F112CD5;
	Fri,  4 Dec 2026 12:47:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7733710EA4A;
 Fri,  4 Dec 2026 12:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796388461; x=1827924461;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=xdDkQZBzldqtMRx3we/7guVXVnlxhrQY0jTx9MYFmYA=;
 b=iSSjTDNk+0z1ZShcNuskIXgzccgaDk3ofSJcI9Lmjkxc+3+bEoPPmsD8
 VehTxDo073Cds/19YmBP7aG9qwYSqWJa+XshA8VX/jbzAvd/LXET6RVZW
 AMIbHXu3RHFMU2vrnm1xLwzRpZmvnSruo0mvv6Lr/nV3vn5ZjLzaoyxcp
 tV0onj7ScrmORIocqcChjD6ErH4x6qM35HDfdxZvmsNHBFPjJOqen7HtT
 Xyb8sFxPIXTBYwGCvtygcxJgk38wt6Gx07sY9BDngrGTvfk7l4PgDnW/D
 ZvalHtNZP5Uukk9vYTVcE4ygQarxDj9r/Vz/ZbBsbFgzvZ9Zn+DkBgayO Q==;
X-CSE-ConnectionGUID: CH8yzl0qR3SYKcEohBopRQ==
X-CSE-MsgGUID: Mca3EZyZQ2CJ+FHtpE3M4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5272913"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5272913"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:21:20 -0800
X-CSE-ConnectionGUID: wUuhSuOATdGa9wcMdny+sw==
X-CSE-MsgGUID: xwjs2ES6TK2Liw1MB9++NQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14231534"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.12])
 ([10.245.245.12])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:21:18 -0800
Message-ID: <aa002b30-d916-4495-8a4d-b2429c64cf6c@intel.com>
Date: Fri, 4 Dec 2026 12:21:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 26/35] drm/xe: Don't DMA map tt pages after device
 unplug
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 stable@vger.kernel.org
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-27-matthew.brost@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261203202352.4153159-27-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 20:23, Matthew Brost wrote:
> xe_bo_pci_dev_remove_all() drops all DMA mappings on device removal:
> non-exported bos are purged and exported dma-bufs are moved out to
> system. However, nothing prevents an exported dma-buf from being moved
> back to TT afterwards, e.g. via DMA_BUF_IOCTL_SYNC ->
> xe_dma_buf_begin_cpu_access() -> xe_bo_migrate(bo, XE_PL_TT), which
> re-establishes a DMA mapping for a device that is going away. Once the
> pci device has been removed from its IOMMU group, unmapping that tt on
> dma-buf release dereferences a NULL iommu group.
> 
> Refuse non-eviction moves to TT once the device is unplugged.
> drm_dev_unplug() completes before xe_bo_pci_dev_remove_all() evicts bos
> under their dma-resv lock and the move runs under the same lock, so a
> mapping created before the unplug is evicted, and any later move to TT
> sees the unplugged device. Evictions stay allowed:
> xe_bo_pci_dev_remove_all() itself moves exported dma-bufs VRAM -> TT ->
> SYSTEM, where the copy out of VRAM needs the TT mapping and the final
> TT -> SYSTEM pass drops it. begin_cpu_access() already ignores
> migration failures, leaving CPU access in the system placement.
> 
> v6:
>   - Allow eviction moves to TT after unplug, xe_bo_pci_dev_remove_all()
>     needs them to move exported dma-bufs out of VRAM (Sashiko)
> 
> Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: stable@vger.kernel.org # v6.16+
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

