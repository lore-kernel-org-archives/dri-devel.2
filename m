Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7536606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MZpatT7z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03B6010E445;
	Wed,  2 Dec 2026 13:43:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1CF410E445
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796219029; x=1827755029;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=EzhQ6IgVu8O/5hBfUwBYtTWN2XaApgvBNnmuYFqfZQk=;
 b=MZpatT7z0NOnWp9FmvFvuJQypUIsvD0YbMZYtY6RYBsm8i5+gcNzhatr
 jt/YKy85ssgPF9IFVPgRhaT3jU9IG5xLAY8SK2uwkm0Plk/FxuWmhmowg
 qYGw1RG+IYF+HZyVDk222YnIW28DpTWkNDXNWzO5RwKJ/vyxNZ+pl3leY
 17O0Y28egLwExx2cC9NHVjsmFJPhvf+lXt2yJ1RyT2fjtqY+UISD7eU7a
 XNgwpr7xJTwYq8n7BrQtyNMEA9Ndckmjw+ErjJ73ymht1yGbGyYFytUqB
 XlCdEcgBSz7flZ51EP4Eid55e6Ry7NCw8oGEEbi9nENnaDfXfs06hA2M6 w==;
X-CSE-ConnectionGUID: YPY5LO7xTUede17YkfrcCA==
X-CSE-MsgGUID: GwiTEnNER8m6MQk1j7qKdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5000651"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5000651"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:43:45 -0800
X-CSE-ConnectionGUID: IiLFbBBYSVaw+cVFYprLeQ==
X-CSE-MsgGUID: 3wcMrLSDQz6bP+mytwymng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13826128"
Received: from soc-5cg43972ff.clients.intel.com (HELO [10.102.88.152])
 ([10.102.88.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:43:43 -0800
Message-ID: <892b3e10-2207-4bee-adb0-95c41c9e2bc8@linux.intel.com>
Date: Wed, 2 Dec 2026 14:43:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] accel/ivpu: Separate VA allocator locking from
 page-table locking
To: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 Jozef Wludzik <jozef.wludzik@linux.intel.com>
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
 <20261201150150.653061-3-dawid.osuchowski@linux.intel.com>
Content-Language: en-US
From: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
In-Reply-To: <20261201150150.653061-3-dawid.osuchowski@linux.intel.com>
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
> The context mutex is held across reclaimable page-table allocations.
> Taking the same mutex to remove a VA node during BO destruction can
> deadlock when destruction runs in direct reclaim.
> 
> Protect drm_mm insertion and removal with a dedicated spinlock instead.
> These operations use preallocated nodes and do not sleep. Keep both
> alignment attempts under the same lock and retain the context mutex for
> page-table mapping, allocation and context descriptor updates.
> 
> Signed-off-by: Jozef Wludzik <jozef.wludzik@linux.intel.com>
> Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
> ---
Reviewed-by: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
