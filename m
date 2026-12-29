Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B963606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DoyPHWpb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9D6B10E66E;
	Tue, 29 Dec 2026 08:56:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BABA510E653
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798534597; x=1830070597;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=fTk1WHH5gbdI/cY6rl6jR2a9X3vwIS+OebAi/acs3P4=;
 b=DoyPHWpbfrHBu7yfg7fWHw5DLtBPWV83AC+G7SoL4rioik5x0lNxilxq
 NXwnQcuDNd6l9MZvt5OdD1Ah9SlpvVIrbdCnYVeYSZAmRl04LpZxN5xgp
 JKCk/XVCwRvdj6X7IrZkUcUvdHAhcEEupR8W3UFqLy6R+nPT4SJAeZj9S
 H62kTp3X4AP4N1gGd8j7v8A2r7dg/DCf6RVa6sy+KinIDQOxxGYac9/oZ
 LCtB8hGjWuwZPihPGS/snJsm+I+FLraEbpF1gHyeOWK8LDSntxR7iadYp
 bxY4K3qiocXDVJyYyHRI2HnD5rMimSFrc5ms0fSU43k64sUXljkHpFKtz Q==;
X-CSE-ConnectionGUID: 3VIKHqUCS6aECYTq9LUKFA==
X-CSE-MsgGUID: l8lIBcZPTv6GUm4vsdeIAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7526488"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7526488"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:56:36 -0800
X-CSE-ConnectionGUID: BVK9sYGKSoi9htEJHmcNjg==
X-CSE-MsgGUID: Vb88Pv/WTEiNZKj+mxR87g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17232383"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.230])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:56:35 -0800
Date: Tue, 29 Dec 2026 10:56:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yash Dodia <yashdodia.work@gmail.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, andy@kernel.org,
 gregkh@linuxfoundation.org, linux-staging@lists.linux.dev,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <azN1v4dFV_YGLZt3@ashevche-desk.local>
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
 <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
 <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 04:39:56PM +0530, Yash Dodia wrote:
> 
> Sorry about that. The first mail was rejected by the staging and fbdev
> lists because it had HTML in it. I sent the same patch again in plain
> text so the lists would take it. There is no code change in the
> resend. I should have written this clearly in the resend mail.

Yes, and besides that your patch is mangled, so you need to use a better tools
or mail gateways. `b4 relay` is usually the way how to send mails to the LKML
without being mangled.

-- 
With Best Regards,
Andy Shevchenko


