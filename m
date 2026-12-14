Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67923606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkPTnyU1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF35310E8DB;
	Mon, 14 Dec 2026 07:52:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BBA010E1E5;
 Mon, 14 Dec 2026 07:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234772; x=1828770772;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=WpEhs/P18b675IpEfMY0stwm8dbnaMme1FRCp3Al4LU=;
 b=AkPTnyU1f0q6v066d9SFBJSEb2Caa9Vt+naxfn8GdB+qZwKoy80vM01q
 +p3NKniDJxxyb/V6DPb7YVweHai4QTqYq/cIeMEfymBh01DYrQ/6Gw/CI
 NZvqxTE/yfxPNLf1J4nmbkYI+0y97U2MgMPjG+hHEvK/GtUKF7KOBZtSw
 aVOr0noAdcdHpc+q8uphtROCdH7/QT5guU19nY0blMHoslZdufE+zuQiw
 xZGSchfzBEawm28lzjXyp+hWZvLm8Q+gxgw371orbaKp3RskZX+mliJt4
 T04h1FPX3rp+52RJHlqdsKUeTY0WAANLqqsW+RH9rIKMyrQgxsjG5KEHK w==;
X-CSE-ConnectionGUID: T89RzF82RRaVyDP3o7I2SQ==
X-CSE-MsgGUID: SVxM2OwpS8egFgwMJSy51w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6219325"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6219325"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:52:52 -0800
X-CSE-ConnectionGUID: ienQ28kURmK4OsiEIUyRvg==
X-CSE-MsgGUID: /CiIVOqRQ66PUpFOswvwcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18193492"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.158])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:52:48 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
 <179698617024.91948.11345040314442737388@jlahtine-mobl>
 <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "Brost,
 Matthew" <matthew.brost@intel.com>, "Romanick,
 Ian D" <ian.d.romanick@intel.com>, "Ceraolo Spurio,
 Daniele" <daniele.ceraolospurio@intel.com>,
 "andi.shyti@kernel.org" <andi.shyti@kernel.org>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>,
 "tursulin@ursulin.net" <tursulin@ursulin.net>
Date: Mon, 14 Dec 2026 09:52:45 +0200
Message-ID: <179723476530.18730.14878519694006792472@jlahtine-mobl>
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Vivi, Rodrigo (2026-12-11 15:46:39)
> On Fri, 2026-12-11 at 12:49 +0200, Joonas Lahtinen wrote:
> > Quoting Tvrtko Ursulin (2026-12-11 11:12:22)
> > > On 10/12/2026 19:59, Rodrigo Vivi wrote:
> > > > The i915 request watchdog (20 s default) has two problems that
> > > > break
> > > > long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
> > > >=20
> > > > 1. A cancelled request records no reset. ANV returns VK_SUCCESS
> > > > and
> > > > =C2=A0=C2=A0=C2=A0 apps silently get wrong results.
> > > > 2. Time spent queued counts. Short requests queued behind others
> > > > get
> > > > =C2=A0=C2=A0=C2=A0 cancelled, while xe only counts time spent runni=
ng.
> > >=20
> > > Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I
> > > was=20
> > > raising this issue from the start, but we still had to do it like
> > > it was=20
> > > done. :( Ie. tie it to dma-fence lifetime and not the actual
> > > execution.
> >=20
> > Indeed, the conclusion was that it needs to be tied to wall clock
> > time
> > and no amount of counter arguments changed that.
> >=20
> > If you only count the running time, you'll effectively introduce
> > unbounded dependency for completion time time for the dma-fences
> > and then indirectly to core MM.
>=20
> Well, I agree that fences must stay bounded. But the contract itself
> doesn't require that bound to be wall clock from submission.
> This was an i915 decision.

As Tvrtko said, definitely was not a i915 decision. But let's leave
that discussion at that.

If you get a DRM level documentation patch with A-b from Sima or
Dave that clearly says that dma-fence signaling delay[1] from
creation can extend beyond the reasonable time after which user
will reach for power button then we may resume discussion.

Until then, a strict NAK for any patches that work to extend the
workload durations.

If user is OK with long running workloads like compute jobs at
the expense of system level forward progress (not just GPU),
we've had the modparams for the longest time.

If they don't have root permissions, then they maybe should
not be hogging all the resources on the GPU or potentially
starving core kernel memory management requests from others.

Regards, Joonas

[1] I'd also then like to hear what the actual new limit then is,
1 minute, 2 minutes, 10 minutes, 1 hour?
