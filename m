Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0974606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPYOs+1r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19CBC10F4F0;
	Tue, 29 Dec 2026 10:25:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0D7D10F4D1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539826; x=1830075826;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=SXkoS2AUjPrHW36yVa0Gf1iVXb6+vIVRnjaf26Pct3E=;
 b=nPYOs+1rChDip0/daP5c4chu1Z2Dai5Y7RQXH13q4S5KCZ7XNJbf8zoW
 nRHvWpt42oogV9P7GOBQ568y6OkjKpY6aXSkDP/dbi8xE9EQGw/Saw1g1
 RkO0cfz2GjxIFTWn2718uTSJ6q4gvclFAPCPcV5bEXHUdmUbHGZNoe5HS
 kB9+RjIpob7udKVkr7oS7YQpKd9nAkUgUGoekYWQZpH+I96wxUKiQ/lyT
 pfTBsk7yRFsPjkrBLB4YDDMQ8VcZD65Brtw1GFcdkYwWWXMDRuKNA6Kqg
 /8rdG5u+H/xkMRgSqbVsaNpM6VpsB2+u+8UWui7VzMeTG1iauU/uau/7/ A==;
X-CSE-ConnectionGUID: nvQz8qHqTFKcP/udPFQmwA==
X-CSE-MsgGUID: sFYtsxEiQZObiJhQTCZrtw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7430788"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7430788"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:23:46 -0800
X-CSE-ConnectionGUID: UuuclP2UTRuk62o2X2h+ig==
X-CSE-MsgGUID: CdK9Z565SsC5kwyUuhrLQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17092596"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.230])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:23:43 -0800
Date: Tue, 29 Dec 2026 12:23:41 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikita Rusakov <nrusakov079@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: drop unused argument from
 FBTFT_SPI_DRIVER()
Message-ID: <azOKLU4mbMNXglNx@ashevche-desk.local>
References: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 07:02:06PM +0500, Nikita Rusakov wrote:
> The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
> referenced in its body, because the OF device ID table is defined
> separately by FBTFT_DT_TABLE() in both callers.
> 
> Remove the unused parameter from the macro definition and its two
> call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
> to simplify the interface and resolve the checkpatch.pl warning about
> an unused macro argument.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


