Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D8F606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E9ZCIMQM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0226C1121A9;
	Wed,  2 Dec 2026 13:43:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6148E10E445
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796218979; x=1827754979;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=pMOv5eeucNn+9bnse8BSt1abO73Ot+wYdq73sBSXDaw=;
 b=E9ZCIMQMsoVrOZnVE0CR0JFABgjXfMAsdUphIfELzB9lcC2kwbzxBGd/
 bSieaH6d6qs0FCXdf5vWQT1AwCt7pqX/ocw9/VT+CDiRnUMQK0EPOaafp
 PZ15XjGumQJKjpqizuZvEjRzfHGn348Ogp0uoToUIdEC8q3YZvA/WhExj
 8fia0Nt4pIZhGWpE2K8A34bRu0w36OGq69i9PnDshcii/wcdkrT1GFDXf
 pw6RMFoRK+CoQwDx6pBCCHI+I9mjTvPDwRXHimCYtiImPrVlMqykwG3P9
 emo+HeaY+mV3MVBDN/nKcLNgCuR+g2cIbLBKiNFqj0VXKow1Xj+flCLjL A==;
X-CSE-ConnectionGUID: DA2mBwQaTcuoc/oWQ9PfFg==
X-CSE-MsgGUID: Sevcece+S0iHqtYR65UHvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5000565"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5000565"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:42:59 -0800
X-CSE-ConnectionGUID: PeHpwp8GTzC9ua8gIFdRhQ==
X-CSE-MsgGUID: Vr7f9/leT82KULnvb7JKvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13825947"
Received: from soc-5cg43972ff.clients.intel.com (HELO [10.102.88.152])
 ([10.102.88.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:42:56 -0800
Message-ID: <bed96dea-ea77-492d-bc23-befc415ccee1@linux.intel.com>
Date: Wed, 2 Dec 2026 14:42:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] accel/ivpu: Avoid taking the context lock when
 unmapping pages
To: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 Jozef Wludzik <jozef.wludzik@linux.intel.com>
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
 <20261201150150.653061-2-dawid.osuchowski@linux.intel.com>
Content-Language: en-US
From: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
In-Reply-To: <20261201150150.653061-2-dawid.osuchowski@linux.intel.com>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-Dec-26 4:01 PM, Dawid Osuchowski wrote:
> From: Jozef Wludzik <jozef.wludzik@linux.intel.com>
> 
> Unmapping a BO only invalidates leaf PTEs in its reserved VA range. The
> caller serializes access to that range and keeps the context and VA node
> alive until unmapping completes. Intermediate page tables remain
> allocated until context teardown.
> 
> Remove the context mutex from scatter-gather unmapping and use
> WRITE_ONCE() for leaf PTE invalidation. Keep the write barrier and TLB
> invalidation, as well as the existing locking for mapping, page-table
> allocation and drm_mm updates.
> 
> Signed-off-by: Jozef Wludzik <jozef.wludzik@linux.intel.com>
> Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
> ---Reviewed-by: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
