Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A860606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=htWo61q6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E00210E36E;
	Wed, 16 Dec 2026 07:49:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5703B10E36E;
 Wed, 16 Dec 2026 07:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407369; x=1828943369;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=I6WieHPmlTPZmtCiYMv0Wvs4T7m8hRP6ILUXXlm3r/w=;
 b=htWo61q6FaZ1LA13LPuMTOzYgrm703oJwckrKhd9/WziybFSlfEvqWQ7
 Yqg8EM9E6KOaipj/pZ8uReXKV61TeF92BVJtrAEJPPIG5xyL3T+QoDTfo
 i5MEsurFlysRzZxl8Pe/Z81LSLAXRRzIkFCLj7lRg6ePbUNfD8/cr/LZ2
 V5jwKgkp9AI5Lral3Se+yNqaRsBj1SeBkxiOBFLnFtMXHd8kLzhde09XU
 HSYGxOs8PP4wYh/oT3l0tEoTo4HYD3jlDSqt7e7Jn4ybGXheHf6xdlXKF
 b7pZgaAQvX9M6GlHNvhh6UPbxVSJpCt4U2bkiRugAKyGKzlNpW04/mnyR Q==;
X-CSE-ConnectionGUID: QbZHFoNTRPy2PyS6WF1rcA==
X-CSE-MsgGUID: MdPA/yv6RQmXO75B+ZQZFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6347413"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6347413"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:49:15 -0800
X-CSE-ConnectionGUID: PDUroxHmQX+bARH8RwZokw==
X-CSE-MsgGUID: PcvIjEToQv2K3rDUnD79/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17434305"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.226])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:49:10 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <8d655dba-950c-4e33-992e-bba6b3ff86d1@kernel.org>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
 <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
 <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
 <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
 <179681627134.87011.16250073802184723229@jlahtine-mobl>
 <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
 <179734753286.142857.15969812248733817544@jlahtine-mobl>
 <8d655dba-950c-4e33-992e-bba6b3ff86d1@kernel.org>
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
Date: Wed, 16 Dec 2026 09:49:07 +0200
Message-ID: <179740734762.12629.3692151273586716869@jlahtine-mobl>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting David Hildenbrand (Arm) (2026-12-15 18:06:04)
> On 12/15/26 16:12, Joonas Lahtinen wrote:
> > Quoting David Hildenbrand (Arm) (2026-12-15 12:34:41)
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
> >>
> >> "catch accidentally modifying them" and "debuggers still want to poke =
break
> >> points into them" just isn't possible unless you support some form of
> >> MAP_PRIVATE where we do exactly that: not modify the actual file but s=
ome
> >> private temporary copy.
> >=20
> > It seems like I may have misunderstood the ptrace() capabilities to be
> > more than they really actually are.
> >=20
> > If ptrace() will not write to read-only MAP_SHARED, we absolutely don't
> > need to or want to do that either.
>=20
> Exactly that's my point :)

Ok, thanks for confirming that.

> > If we're only using MAP_PRIVATE mappings then, would access_process_vm()
> > and/or access_remote_vm() with FOLL_FORCE | FOLL_WRITE then be an OK
> > way to facilitate those GPU breakpoint modifications?
>=20
> Assuming we'd add support for MAP_PRIVATE (for non-mmio) then, yes, FOLL_=
FORCE |
> FOLL_WRITE would replace the shared page/folio by a anon folio copy
> (copy-on-write) in the page tables that you could safely modify.

Excellent, I'm quite glad we can finally agree on a way forward.

We're currently building up a harness of tests around this area and I
will return to this after the holidays once we've ran more experiments.

> The problem is that for MMIO it doesn't make any sense to work on a priva=
te copy.

Agreed. However I leave the MMIO discussion for Christian as we don't
have a need for such access in debugging.

Outside of debugging, any MMIOs that xe allows into the CPU address
space are meant to be CPU writable. Otherwise we would just put them
only in the GPU page tables or only write to them from KMD.

Regards, Joonas
