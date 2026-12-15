Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD16F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kjUtZz0D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A9BA10ED0B;
	Tue, 15 Dec 2026 15:47:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40FBA10ED0F;
 Tue, 15 Dec 2026 15:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349652; x=1828885652;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=kfaOAqzB6OKlwsxqWEOIW8y8MdMM/jw5ro42MoowXJ0=;
 b=kjUtZz0Dtzknk/g5Op/VD9EDkNCDDw2sH7chVMve5shXmvRdMMqHt+gn
 DTHy8K+2q6KSgwQv3uk+6mj/0DyyPinLx0tSD0KHoG3Us4s/VLNOp5Z/W
 qnq5p27C4Kud5v3wbUo2pgxG+j6d2BnN2p93esc5bbzfHo3TNgpFXXeVl
 lJJpkLcPt3VSM4ALVXgjQ1glpSqWznvZmIVgNzpnmI+F4jGMuvyX2LU2d
 4Ex+XoPQ5RAwnrqX+qvvgRA3vgbqbZ/e9/lPhViaQ4tvyo2/KZeSQH/y5
 KGOBPDHWOo9lKFmwaX4t6JBTM/ZtT6HoQM/6LgPyci4mq0/x0Bl65i1IH w==;
X-CSE-ConnectionGUID: xR/Bj1AnTpaGt77YKSCu8A==
X-CSE-MsgGUID: VOz+iBaPRUe5NIKk+MTC6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6316621"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6316621"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:32 -0800
X-CSE-ConnectionGUID: rKSqINHJQcaGcRfUchpLVA==
X-CSE-MsgGUID: GYUzyFnJTiqje1wLGGHCOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8586486"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.244.69])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:27 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <593e6f7d-e4a7-41c5-bec5-1f01b451c06b@kernel.org>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
 <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
 <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
 <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
 <179681627134.87011.16250073802184723229@jlahtine-mobl>
 <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
 <d59a150d-05f7-4d6b-ba3b-b13cb791b125@amd.com>
 <593e6f7d-e4a7-41c5-bec5-1f01b451c06b@kernel.org>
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
Date: Tue, 15 Dec 2026 17:47:24 +0200
Message-ID: <179734964407.149706.7973637350011341264@jlahtine-mobl>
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

Quoting David Hildenbrand (Arm) (2026-12-15 16:58:43)
> On 12/15/26 15:13, Christian K=C3=B6nig wrote:
> > On 12/15/26 11:34, David Hildenbrand (Arm) wrote:
> >> On 12/9/26 12:37, Joonas Lahtinen wrote:
> >>> Quoting Christian K=C3=B6nig (2026-12-09 11:05:17)
> >>
> >> Really, if the user (through the mmao'ed file) doesn't have write perm=
ission
> >> then no write should be performed on behalf of the user.
> >>
> >> What you are describing is what MAP_PRIVATE is for: just like debugger=
s not
> >> modifying your read-only bash executable when you intend to debug bash.
> >>
> >> There is simply no scenario where writing to a read-only file is valid=
. It just
> >> doesn't make any sense, and that's not how it works anywhere else in M=
M.
> >=20
> > Which I completely agree with.
> >=20
> >> "catch accidentally modifying them" and "debuggers still want to poke =
break
> >> points into them" just isn't possible unless you support some form of
> >> MAP_PRIVATE where we do exactly that: not modify the actual file but s=
ome
> >> private temporary copy.
> > MAP_PRIVATE just doesn't make any sense at all with MMIO mappings provi=
ded by drivers and neither do ignoring that an user process doesn't have wr=
ite permission to a VMA.
>=20
> Exactly. It only works for memory without side-effects.

Just to clarify, we only need to touch memory without side-effects here
to enable setting breakpoints in CPU memory that is bound
in GPU page-tables.

No MMIO or any other special mappings needed.

> > If I'm not completely mistaken debugger/profiler people just need to gi=
ve up the idea to not interact with the debugged application. That concept =
simply doesn't work for all use cases.
>=20
> 100%

Again, as explained in my much longer earlier e-mail, that's not
the case at all for the Intel GPUs at least.=20

Being able to write into CPU process memory *that is bound into the GPU
page-tables* based on the GPU virtual address is all we are lacking.
And we'd like to protect that memory from writes by CPU - that's all.
Again, no MMIO or weird mappings. Everything else already works.

As my longer e-mail explains, all other options seem to be riddled
with races, CPU address space being too small or more ASLR concerns
in the interface. Not to mention not being compatible with core dumps.

If we really can't agree on this, I guess the next best option for us
is to just drop the write protection for ISA in CPU memory when
debugging and then we'll do[1] kthread_use_mm + copy_from_user/
copy_to_user here.

Just feels silly because we seem have all the right functions in place
to actually keep that CPU protection and still modify that MAP_PRIVATE
memory.

Regards, Joonas

[1] kthread_use_mm + copy_from_user is what the xe vm snapshotting feature
is already doing.
