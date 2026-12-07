Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E330606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N+uSX65j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B6B210F4D8;
	Mon,  7 Dec 2026 17:12:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E165A10E196
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796663537; x=1828199537;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=QpJg+jhaBtx+A6NIdAzwZXFLVuzfxBzmnJRF/446Mio=;
 b=N+uSX65jpKd/lh3ETJ/hNE8Bev+ONw0pbHwfZOX3BoJ8OmkBc02VX+mw
 efhLNwg+JXkmVZRD1XyaraAaj2otqHS8D0ZfkhETEPMhun7YbaZalU9Jw
 U/Wuk75jWcKRrEwF3laGi9WuKqzbPeHScx11PWn2fNXlpLECk9+LpCU+X
 R3y4i58m9mUvcSPfV3CsxomZMR9sX9ifxTHntKTHuDtnvQYmVUZcMtPBx
 Sh0IMEOI/506iOI9G/4pGvqmA6ev1t/AjqdwVe+g7yotWDOxDcIuA9VUz
 13smq+ov33dPv4+ASX/QTXkbabeL2oTIaot6/kRQETmueadUQWmug0VzN Q==;
X-CSE-ConnectionGUID: nX0EI40zSPq23bkRbRx8xQ==
X-CSE-MsgGUID: 1gx1JMUQSXuGDQrFAlDhMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5491324"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5491324"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 09:10:29 -0800
X-CSE-ConnectionGUID: 4Qbh2HxRRgWMLZMf7jlQkA==
X-CSE-MsgGUID: LgSJP7RdTcafa78KzzQ2Dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14961234"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.251])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 09:10:26 -0800
Date: Mon, 7 Dec 2026 19:10:24 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com,
 cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <axbogG0ak8Mwgtga@ashevche-desk.local>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> 
> Remove trailing semicolons from macros and address checkpatch warning.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


