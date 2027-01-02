Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9122606A684
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmCPhhb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24E3D10E134;
	Sat,  2 Jan 2027 08:58:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F8C10E134
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 08:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798880299; x=1830416299;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=f28mMK773vaxNkTjEjczJR4oSUvPFv4f4DqcE6cVzcs=;
 b=VmCPhhb/hDjqBxph29uG7uDKkj4JLV5I5tWU9rwy2/2T0UFZcF0uH07Q
 7vlbNH3JZeVuTqeRKvrviGQPA/NIBhk/95rKx0XqdrDz7Jr5mpDuVdtQu
 BYvVBTyfGpj4OGOuJpU4YbeKJzNQJalR/tTTv0RXyNGk8ZUfvrPU6RA5g
 vM0oiG9QqlXVh6MthwfhIMsQK/hh1yIJanI8B3hr/ZKGsAUQNs6Yd8r1u
 QwzLRDrD0so+Mq7RHdqGW2qnaLQyDt5bgg1DoTZJTc/F6Hn+sdKLi0eOB
 B3cX90kPNbLobQ+TfQGolyu0nfWzEPtmtjy0uBQe7fOJZycYNiQfnCoSb w==;
X-CSE-ConnectionGUID: Xa8tO6JVRrqyy/LPaBtZWw==
X-CSE-MsgGUID: 2g0H5FyjSISY5rM0lRhiZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7659737"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7659737"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Jan 2027 00:58:18 -0800
X-CSE-ConnectionGUID: xR0jRXO7QQ2VmX470BrTjg==
X-CSE-MsgGUID: amU4aj7KQrOasejgDLFpNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; d="scan'208";a="21036199"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.210])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Jan 2027 00:58:16 -0800
Date: Sat, 2 Jan 2027 10:58:14 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
Subject: Re: [PATCH 3/3] staging: fbtft: small style and delay cleanups
Message-ID: <azi8Jn9uMUspslF0@ashevche-desk.local>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 07:57:02PM +0100, Aditya Dhruva Bhaskara wrote:
> This series contains three small cleanups in drivers/staging/fbtft/
> found with scripts/checkpatch.pl --strict:
> 
> - Fix continuation-line alignment in fb_tinylcd.c.
> - Replace busy-wait udelay() calls with usleep_range() in process
>   context in fb_ra8875.c and fb_upd161704.c.
> 
> Note: These patches passed checkpatch.pl --strict.

Please, start participating in the community works to understand why this all
three changes easy to find, but all wrong. Especially when there is no HW to
test. This driver requires HW testing (for patches 2 and 3).

-- 
With Best Regards,
Andy Shevchenko


