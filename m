Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FF8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MHfboUH2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1D0010E902;
	Tue, 15 Dec 2026 15:12:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D808F10E2D0;
 Tue, 15 Dec 2026 15:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797347550; x=1828883550;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=zKhl6FiiZpHw8WK2C/92kFIH2tdobMUBs2xjasyko/s=;
 b=MHfboUH22WwLi7a5j7Y+y2G5yYU55xHh4ED2OR+IW4NxA+oJZeVbBxWS
 4UOCqVKakSeLvIsQ1m7X88iS4xi7xzdocUwzcFMg5D22AWk1gHXu4Kvqk
 nxKDqMM18mmdl4AbgeAUL+jJGqbVAOl0CXwB0cWrBKUDjFrqHYrS0Gc30
 dwSh0rcVacB9Y1WxeJYumLk3gLffX/rJeXbwWmJLeYDsO+4VUvQIDWpzQ
 vbqcpFaSLT/I4FsqLNXal5oJR3KkaKKjED90yp/FKSXba5g4tVqQuiCc7
 sLPk9VEPx6EoSR1OypvQVfvUXuq1MW+8+/3BGKxY/eSnnmNUXeOrZnmkm A==;
X-CSE-ConnectionGUID: bDjD3WiDSyujeiDlipqgUw==
X-CSE-MsgGUID: KMoYlI1tS9ybSYVqlVMRow==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6296790"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6296790"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:12:22 -0800
X-CSE-ConnectionGUID: WoCw9wchR7mg5XKSRwDaHA==
X-CSE-MsgGUID: l10VVKZNR1ONkjG0AA47Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17135522"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.244.69])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:12:16 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
 <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
 <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
 <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
 <179681627134.87011.16250073802184723229@jlahtine-mobl>
 <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>, intel-xe@lists.freedesktop.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 gustavo.sousa@intel.com, jan.maslak@intel.com,
 dominik.karol.piatkowski@intel.com, rodrigo.vivi@intel.com,
 andrzej.hajda@intel.com, matthew.auld@intel.com, maciej.patelczyk@intel.com,
 gwan-gyeong.mun@intel.com, michal.wajdeczko@intel.com,
 dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
Date: Tue, 15 Dec 2026 17:12:12 +0200
Message-ID: <179734753286.142857.15969812248733817544@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting David Hildenbrand (Arm) (2026-12-15 12:34:41)
> On 12/9/26 12:37, Joonas Lahtinen wrote:
> > Quoting Christian K=C3=B6nig (2026-12-09 11:05:17)
> >> On 12/8/26 17:37, David Hildenbrand (Arm) wrote:
> >>>
> >>> Yeah, but that's usually a setup error.
> >>
> >> Unfortunately not, for an acceleration/GPU debugger some of those are =
actually a perfectly valid use case.
> >>
> >> For example shaders and IBs are often made read-only by the applicatio=
n after compiling is done to catch accidentally modifying them. But debugge=
rs still want to poke break points into them.
>=20
> Really, if the user (through the mmao'ed file) doesn't have write permiss=
ion
> then no write should be performed on behalf of the user.
>=20
> What you are describing is what MAP_PRIVATE is for: just like debuggers n=
ot
> modifying your read-only bash executable when you intend to debug bash.
>=20
> There is simply no scenario where writing to a read-only file is valid. I=
t just
> doesn't make any sense, and that's not how it works anywhere else in MM.
>=20
> "catch accidentally modifying them" and "debuggers still want to poke bre=
ak
> points into them" just isn't possible unless you support some form of
> MAP_PRIVATE where we do exactly that: not modify the actual file but some
> private temporary copy.

It seems like I may have misunderstood the ptrace() capabilities to be
more than they really actually are.

If ptrace() will not write to read-only MAP_SHARED, we absolutely don't
need to or want to do that either.

If we're only using MAP_PRIVATE mappings then, would access_process_vm()
and/or access_remote_vm() with FOLL_FORCE | FOLL_WRITE then be an OK
way to facilitate those GPU breakpoint modifications?

Regards, Joonas
