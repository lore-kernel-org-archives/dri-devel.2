Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831D6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DsS5xqbZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A3B710E434;
	Fri, 11 Dec 2026 10:49:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A77A310E1FA;
 Fri, 11 Dec 2026 10:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796986176; x=1828522176;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=mNd1DGRgYPND8B+Bff46aWAsw7/fMBXQEz6an08Keg8=;
 b=DsS5xqbZeN0KMQqpW84Dx1gRPeVPR7vV3467mE+jdUyMnq73rRjmtS6F
 /XrXqMOZkB4covnh62hHcAJOil5rus06bNUgxjzPTo8vqkDMyntY8iyOY
 Kq3QQrNWL8vZ1P2+I/tXmEXep2SCmvWiRZM7MqDVpioGR/QfEjMYS2THc
 VG+OHc8K4WPG20yPyHgJR8XYcviIvqEOPmiEiGT3Onj6fIc3y1DyP8YR7
 ny9cX766Zr4hamInnjBDjy3kC4dHFPv0N28l1XFnEGS4SL0meFS4W4T1s
 +KdQK0wRH/NBOz2hpjmkJaghBdgoCuEN5zzn01kvV7eTPCbLomjKzMGix Q==;
X-CSE-ConnectionGUID: PeQw9bvFT9eKfcxT2oCnig==
X-CSE-MsgGUID: ASf4OBK7RxWFTFr1a9Sm9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6020631"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6020631"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:49:36 -0800
X-CSE-ConnectionGUID: gTlXLmxoT6GvunFxBe3IMw==
X-CSE-MsgGUID: 1VRFlB+RSfCSHB++ijM4Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15954319"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.140])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:49:33 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Andi Shyti <andi.shyti@kernel.org>, Ian Romanick <ian.d.romanick@intel.com>,
 Thomas =?utf-8?q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org
Date: Fri, 11 Dec 2026 12:49:30 +0200
Message-ID: <179698617024.91948.11345040314442737388@jlahtine-mobl>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Tvrtko Ursulin (2026-12-11 11:12:22)
> On 10/12/2026 19:59, Rodrigo Vivi wrote:
> > The i915 request watchdog (20 s default) has two problems that break
> > long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
> >=20
> > 1. A cancelled request records no reset. ANV returns VK_SUCCESS and
> >     apps silently get wrong results.
> > 2. Time spent queued counts. Short requests queued behind others get
> >     cancelled, while xe only counts time spent running.
>=20
> Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I was=20
> raising this issue from the start, but we still had to do it like it was =

> done. :( Ie. tie it to dma-fence lifetime and not the actual execution.

Indeed, the conclusion was that it needs to be tied to wall clock time
and no amount of counter arguments changed that.

If you only count the running time, you'll effectively introduce
unbounded dependency for completion time time for the dma-fences
and then indirectly to core MM. This is because holding core MM locks
and waiting for dma-fences was deemed an OK use-case to simplify code.

So we're not going to revisit that discussion. The Kconfig options and
modparams are there to allow one to build and run a kernel that'll be
disabling the limitations but moving the ownership of ensuring forward
progress to the user.

> It could be that changing this requires revisiting the top level=20
> DRM/dma-fence discussion. Sounds like xe is already not compliant with=20
> the rules mandated back in late 2020/early 2021?

I hope this is addressed by f784750c670f ("drm/xe/hw_engine_group:
Introduce xe_hw_engine_group") and the counting of running time only
applies to fault mode contexts. Added Thomas to chime in.

For dma-fence submissions it definitely needs to be the same wall
clock time timeout as for other drivers.

Regards, Joonas
