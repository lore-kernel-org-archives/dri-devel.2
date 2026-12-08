Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9FE606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAwEjlHe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0915110E6C5;
	Tue,  8 Dec 2026 21:59:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17FDE10E3E3;
 Tue,  8 Dec 2026 21:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC10D44755;
 Tue,  8 Dec 2026 21:59:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B191F0092B;
 Tue,  8 Dec 2026 21:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796767165;
 bh=WVVLQTRcH0MJuyeY44jImW1TDOjvip7Ne296QmG+YpY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=dAwEjlHe1CMFGIk44ZnQFBCDrarayWx34xP6SNCGgnJzO0kL/lMdAkf3LMlODR8wB
 w4PUtJuUSVXXxBfyqe0ONJyQkZOoJS8gqvO1o5u/hWtMbppniiSS7rtLUSH7E8oaIs
 0DD0ePwc2IXthr/yFbfkpezX4Mc2i/uYFwgmENzWD1zhkQQKESsk9geYRfRthv3DZ1
 CE0LhUavvUv93S231rlmOhpcLCAn+c+N/DcaNB/4Oaq2SsCX0vxeNp3Hv9V5KHpgI2
 JXQ6nrNIIlXcyAzR+LAk9gVHu7dvCpiuoRvEg7Kh+otPWSomamqW5cjjVGursutheq
 Zn9rdsEt91oNA==
Date: Tue, 8 Dec 2026 14:59:20 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
 linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
Message-ID: <20261208215920.GA858219@ax162>
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jani,

+ Julian, in case he has some thoughts

On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
> 
> I'm trying to use the "transitional" kconfig symbols, seems like a
> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfig
> and drivers/gpu/drm/xe/Kconfig.
> 
> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
> block, and that is in turn included from drivers/video/Kconfig inside an
> "if HAS_IOMEM" block.
> 
> It took me a while to realize those if clauses were the cause for the
> "error: transitional symbols can only have help sections"
> messages. Apparently they effectively turn into dependencies for the
> transitional symbols which you can't have. The error messages weren't
> really helpful at all, but I figured it out.

Thanks for trying to use this and reporting the poor experience. It
definitely seems like we should do better here. I am not sure how
quickly I will be able to look into this though.

> The bigger problem is that I'd have to move the relevant kconfig symbols
> somewhere pretty detached from the driver Kconfig files to not have the
> dependency. It's ugly, and I fear they'll also be forgotten there.
> 
> Is there a way to ignore the dependencies for transitional symbols that
> are not immediately in the kconfig description itself? I think we'd want
> to use the feature all over the place in the drm subsystem, but as it
> is, this requires a separate "Kconfig.transitional" dumping ground
> Kconfig files included somewhere high up or similar.

It is possible that we may want a Kconfig.transitional file anyways if
we want to clean these symbols up periodically. We had briefly talked
about  letting them proliferate to a certain number of LTS releases so
that configs could get updated then removing them at some point upstream
but it has not been long enough to actually consider doing that yet.

-- 
Cheers,
Nathan
