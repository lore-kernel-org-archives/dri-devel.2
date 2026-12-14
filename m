Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA6A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEyl3Hvx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 136C210F758;
	Mon, 14 Dec 2026 15:38:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DEDD10F758
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797262706; x=1828798706;
 h=from:to:subject:in-reply-to:references:date:message-id:
 mime-version; bh=z4GNUdwoh+HDUiS/GeTg/pXKpT9cfW/q7x5YAxDUZ/g=;
 b=KEyl3HvxTS+kQz3gc3oAnxnH/pWlvTa6t4WMpUJv2Pxd2qJlYOgo4cHf
 XNDTegaGeHjmWCQtGZrHB3Cs2w8m/ik9V5iMMBFJw92pG/TqwvZULUsUK
 f3uRGa9k4PSvLc1LTUHWpvUQjeYi0MtVPDwosGO0A6e6HZZmZdBK72Zuj
 cx5s1BXd/ngrEDINOpkUisLdFM38vhaqIVtQ7rSdeWEWqtdTECZuEOed/
 iShOfno0BIm/1z1JffOyp9npptivb641YtTGOPi/DW3ewVlNVmq1RqDVc
 AlGZjeBTfA7RgRY8rWddEyAyZSZw0Kk73VWCMlBvE3aLN7JbHWzbaekui g==;
X-CSE-ConnectionGUID: XbXEHdpeQpWRkfFkP6xKsw==
X-CSE-MsgGUID: 5snTsGmERXiwH5QC/TNdGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="593325"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="593325"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:38:25 -0800
X-CSE-ConnectionGUID: CJrahDzrTJuNCKtmQnBkaQ==
X-CSE-MsgGUID: AhrYm/bwQ6aO/uUEJjQg+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="18327862"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 07:38:25 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Matthew Auld <matthew.auld@intel.com>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm: fix kernel-doc issues in include/drm
In-Reply-To: <f8600163-4d6c-4f53-8202-0bd525a25701@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261211114837.236296-1-jani.nikula@intel.com>
 <20261214092806.885381-1-jani.nikula@intel.com>
 <f8600163-4d6c-4f53-8202-0bd525a25701@intel.com>
Date: Mon, 14 Dec 2026 17:38:22 +0200
Message-ID: <e763d1b94e3fe6492d2e9d16c704e4977241eae4@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Matthew Auld <matthew.auld@intel.com> wrote:
> On 14/12/2026 09:28, Jani Nikula wrote:
>> Fix a handful of kernel-doc issues in include/drm.
>> 
>> Found using 'make HEADER_CHECK=include/drm headercheck'.
>> 
>> v2: Remove @peer from struct drm_pagemap_owner_list (Sashiko)
>> 
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>
> Reviewed-by: Matthew Auld <matthew.auld@intel.com>

Thanks, pushed to drm-misc-next.

BR,
Jani.

-- 
Jani Nikula, Intel
