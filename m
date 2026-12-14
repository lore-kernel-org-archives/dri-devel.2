Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60539606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M10pBfMU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB83E10F56C;
	Mon, 14 Dec 2026 12:21:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E18C10F56C;
 Mon, 14 Dec 2026 12:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797250879; x=1828786879;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=BYuhOM3RzEBrFdXXUP7S/oRSMSJ+RHLNIlViFuEW51o=;
 b=M10pBfMU9EN+KrDdFqI7bNuVLXQPu6xLReb+4aOiFaQW51ir92P2/Cra
 Yor2rCUuPKmEtBL1WOfKpnahXb/35RkNI+utycILm0uAePqoC9Mv9l27w
 3HeKGDtnhblDa2CfeB0AptRyfiQRFfXWai6Isu9NAT8cuOrREfh+YlLJZ
 +sxxG9R5GQ5nSXC3viLe37x9IuuYDEQ7jf0mfvPfu16JTW+l03WUia0U4
 sIGSCBZxDlrdxoX8ix5B1VKKsP3vmFHqmPd5eb6/9hGv0XB2p41PoHrdr
 569J9VEUjrHkYqPcnBNEjWp1Dsm2P4zvPt609q9anyJrrlUtoyDOZb4lz g==;
X-CSE-ConnectionGUID: GmjMSEJLTzGOnzvWeUufrg==
X-CSE-MsgGUID: EHoqOzrQRV6IdAee3zJMGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6263043"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6263043"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:00:09 -0800
X-CSE-ConnectionGUID: nX1SlQABQia9DnGgHFMVsw==
X-CSE-MsgGUID: 7cNZHY8iTrqHJw208xGPRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16528798"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.198])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 04:00:07 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Yitian Shao <fighters390@qq.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 0/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
In-Reply-To: <tencent_9DB7E7ACBB33EF26CBDAA4FAF40293F48807@qq.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <tencent_9DB7E7ACBB33EF26CBDAA4FAF40293F48807@qq.com>
Date: Mon, 14 Dec 2026 14:00:04 +0200
Message-ID: <b0b1ba6b7d170e34176cb0d65d03d260e338c423@intel.com>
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026, Yitian Shao <fighters390@qq.com> wrote:
> This series makes HDR work on pre-ICL eDP panels that decode the metadata
> through the Intel AUX HDR interface instead of a gamut metadata DIP.

Please fix your setup. The patches are supposed to be in-reply-to the
cover letter.

BR,
Jani.



-- 
Jani Nikula, Intel
