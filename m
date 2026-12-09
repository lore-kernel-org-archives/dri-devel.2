Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E247606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ci6Irn+4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B19510E79D;
	Wed,  9 Dec 2026 13:15:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81ADF10E79D;
 Wed,  9 Dec 2026 13:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796822126; x=1828358126;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=n733DdT3DmrP1suL1z0yv2BQCtCj3QftDvnfOoRjbhM=;
 b=Ci6Irn+4NJkH0BDfy9RRwQJLZoRs5sfrYmM8qW8ptkWBxSs6yUDIMNhc
 tsLtWP+dGigX4I8qUco5s8AkU7GrJaoumjQp1fkUtmyeSdeYbaMT8pjoq
 lpfrG/anhPpK29s3muEtAaPQ+tnbJjOONQc5Z7qE922gIg+uXDkKY1zqx
 RuJ2QDey1u1kgZTEFaHG1HozDy6s7DUrHPd69TokNdLhKlg/CYXgnWlMI
 TJayZwbintvacIcIR6uxi6E5zN4AxmX8cJF3p+OoBi2zOhSE2lxR57Qp7
 eLL0RuwLNC0FKkfB+GpPTjbXPFIKH4PVOAdrJGyf0tCnupf/NPapqbund g==;
X-CSE-ConnectionGUID: BL/YQzgvR3iyXNO0s5Nx9A==
X-CSE-MsgGUID: Le40r8EfR6iR0DRkYDPXaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5697175"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5697175"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:15:25 -0800
X-CSE-ConnectionGUID: y10T2VAFQTWR+zz1MX/cBg==
X-CSE-MsgGUID: e2E7XcG4T+eXI7owwUbaFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285575"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:15:21 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Julian Braha <julianbraha@gmail.com>, Nathan Chancellor <nathan@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: kconfig transitional symbol woes
In-Reply-To: <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
 <20261208215920.GA858219@ax162>
 <b5b55c7c-198c-4e8d-a3d7-c8c0151d26e7@gmail.com>
Date: Wed, 09 Dec 2026 15:15:18 +0200
Message-ID: <913560899fd47b2a7b3021d512d2b27edfe56688@intel.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026, Julian Braha <julianbraha@gmail.com> wrote:
> On 12/8/26 21:59, Nathan Chancellor wrote:
>> Hi Jani,
>> 
>> + Julian, in case he has some thoughts
>
> Thanks for the CC -- I have many thoughts, as usual:
>
>> 
>> On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
>>> I'm trying to use the "transitional" kconfig symbols, seems like a
>>> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfig
>>> and drivers/gpu/drm/xe/Kconfig.
>>>
>>> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
>>> block, and that is in turn included from drivers/video/Kconfig inside an
>>> "if HAS_IOMEM" block.
>>>
>>> It took me a while to realize those if clauses were the cause for the
>>> "error: transitional symbols can only have help sections"
>>> messages. Apparently they effectively turn into dependencies for the
>>> transitional symbols which you can't have. The error messages weren't
>>> really helpful at all, but I figured it out.
>> Thanks for trying to use this and reporting the poor experience. It
>> definitely seems like we should do better here. I am not sure how
>> quickly I will be able to look into this though.
>
> I've got this one, will send something soon
>
>> 
>>> The bigger problem is that I'd have to move the relevant kconfig symbols
>>> somewhere pretty detached from the driver Kconfig files to not have the
>>> dependency. It's ugly, and I fear they'll also be forgotten there.
>
> Yeah... it doesn't make sense that 'transitional' simply can't be used
> in drm
>
>>>
>>> Is there a way to ignore the dependencies for transitional symbols that
>>> are not immediately in the kconfig description itself? I think we'd want
>
> Kconfig is already full of hidden complications so I'd be afraid to add
> a caveat to 'if..endif' being syntactic sugar for repeated 'depends on'.
>
> But, I think we could effectively reach the same UX result by making
> 'transitional' simply *ignore dependencies*.
>
> And then add a (more helpful) warning message if the user adds an
> explicit 'depends on' to a 'transitional' option.
>
>>> to use the feature all over the place in the drm subsystem, but as it
>>> is, this requires a separate "Kconfig.transitional" dumping ground
>>> Kconfig files included somewhere high up or similar.
>> It is possible that we may want a Kconfig.transitional file anyways if
>> we want to clean these symbols up periodically. We had briefly talked
>> about  letting them proliferate to a certain number of LTS releases so
>> that configs could get updated then removing them at some point upstream
>> but it has not been long enough to actually consider doing that yet.
>
> Another workaround: the drm subsystem currently has 100+ duplicate
> dependencies on DRM. I sent a cleanup patch earlier this year, but the
> maintainer would prefer to get rid of the 'if..endif' rather than the
> explicit 'depends on' lines. [1]
>
> The maintainer's approach would also resolve Jani's issue.

That still leaves drivers/video/Kconfig sourcing drivers/gpu/drm/Kconfig
inside "if HAS_IOMEM".

BR,
Jani.

>
> [1]
> https://lore.kernel.org/all/9937cd6d-7724-47bf-8bf6-a5d0580bdd60@suse.de/
>
> - Julian Braha
>
>
>

-- 
Jani Nikula, Intel
