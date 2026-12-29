Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B3606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRxo57xG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDB0910E0DE;
	Tue, 29 Dec 2026 10:37:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7923310E0DE
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798540622; x=1830076622;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=VBPkaM6/ITspruEcCdV4LwHWhF9KZMz442lrtbnmekI=;
 b=NRxo57xG7YHOOe4fVTMQQFZG9NXisBI9/7GATilT8X4xsOPVylxDhJgQ
 rKsiX5aq9ibU9GheWhYLPvyPM+dUZETiatwEIapJmKCflxVBToAy+IzeO
 q3mw3nzK8H8lJnm3z6QRdyFYBzU8aDiNZu6ZIxZNSc4K6vKILLLybpqEf
 5J0XCvivJsTjc1eHwV3XibySoWNjSe/hxk9ImIwxYztCVeBm/hpejZ2in
 7Kq5FKhkfPKhyvWK57awZ9N0B0APvM9qfkmHE2qevBVHzfCvKzIkJkRce
 lPz/vopMy7KnciuqHEo4cUPSWbvwdJb0xi6Bq4Sl1X1Ov00GapW7CYDnx Q==;
X-CSE-ConnectionGUID: ywMI4WoVTe+eVW/8VIPP+Q==
X-CSE-MsgGUID: ismppduuRxuqQXyev2O6YQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7479108"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7479108"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:37:01 -0800
X-CSE-ConnectionGUID: xts8L4yuSJWrEv3QqLdDug==
X-CSE-MsgGUID: cbjLGL33Q1iAGdHIV91FMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20736594"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.230])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:36:59 -0800
Date: Tue, 29 Dec 2026 12:36:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: yashdodia.work@gmail.com
Cc: andy@kernel.org, gregkh@linuxfoundation.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <azONSat6n3o-mita@ashevche-desk.local>
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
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

On Tue, Dec 29, 2026 at 03:48:30PM +0530, Yash Dodia via B4 Relay wrote:
> 
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
> 
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.

> Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

This should go after the '---' line below.

> Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
> Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
> ---
> Resend with no code change. Previous mail was mangled by Gmail.
> Sending via b4 relay as Andy suggested.

...

> -	values = kmalloc_objs(*values, count + 1);
> +	values = kzalloc_objs(*values, count + 1);

Nice, but have you read the code?

>  	if (!values)
>  		return -ENOMEM;

...

NAK. Please, try to understand what code does before modifying it.

-- 
With Best Regards,
Andy Shevchenko


