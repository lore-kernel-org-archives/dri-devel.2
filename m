Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741D4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNDbXF8F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5D6210E0C2;
	Wed, 30 Dec 2026 17:30:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36F4910E0C2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:30:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 58D7E600D8;
 Wed, 30 Dec 2026 17:30:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA131F000C2;
 Wed, 30 Dec 2026 17:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798651829;
 bh=4t8DBsaufazuuc2TE1tTGIQTAxDTXJYL+7nSCxQ8DXA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=bNDbXF8FxHL1YraLMWhU7hKV9xP9TGMlaRz9DJFlLtmNRcsPI+bQC29KnBlcye0Q3
 cNuzN2xAZldoswzGruTsPCFk1VEVYACEAcpfKZugw8rQQZtsj9lQUqI0siY83Tooz/
 1uuYxLi2P+c/F20+tUuiPrTjCgxYPfxwqgVEnMbCKxy/TYGi8FpEuExhb9dsIM8X6k
 NwkkcadgSEREmSbyEDzxPDjkHkCp/jfM7N/LBDGSHrQHpxdwLN+vOUJ7e1SpI+QSt9
 1fYtEYfrrayzKJ3XLPO3v5uwQRcHWvlQRcbWgFw8dT3V9uXwJa3bIJn7fJKSK1o0km
 tP1SAMaEYFW2g==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: fix double-free in
 vm_ctx_init_with_ranges()
In-Reply-To: <20261205100058.1569600-1-0xbeac@gmail.com>
References: <20261205100058.1569600-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 19:30:21 +0200
Message-ID: <179865182113.70172.4932309489828455361@kernel.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuansheng,

Thanks for the fix.

> +	if (ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] ==
> +	    ctx->va_range[HL_VA_RANGE_TYPE_HOST])
> +		ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] = NULL;

Comparing the pointers looks right to me. If HOST init fails,
we still have two separate allocations even when the device
uses a single range for both page sizes.

I tested that case in QEMU with a mock context. I also tried
failing DRAM init with shared and separate host ranges.
No KASAN reports.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
