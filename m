Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B3160A2601
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8TdKtf3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B9CA10E714;
	Fri, 18 Dec 2026 01:59:12 +0000 (UTC)
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1722010E714
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
 s=smtp-int; t=1797559261;
 bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=b8TdKtf3JEmqz1HKBw6KYRIbtA+KDhWhJBxCHVql2bpF1rDOtGdCVDTcW8W23xKa3
 TCDVCKu4X9hirGXIajnmiKhsCBLrFnj84MPvpNW6KvdleaXulWpncFB3TeT689BRM7
 DC0ek6Et++++Z4mgXe090C6ybaW24ca2MG3gydJEfON6KWKMAbSDTI1ajuQZRoNc5S
 xqJMgRvPIlk++efj88kN90t+HlftEwBtjFxUecWb77bjvgT/RRZJKpQxrHIwY45uqk
 yrpV5BoE9KbHEh2hjyFXxFbodEDjGACGM3bd1rdyxm8fVC59kWKpXCDxoRXNGnrrHs
 1IvPVLlCwrwIA==
Date: Fri, 18 Dec 2026 09:58:56 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
 fugang.duan@cixtech.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
 akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
 chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
Message-ID: <aySTYGgImnzAaf9b@cix>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
 <ayLb-696Afqcw-Aw@e142607>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLb-696Afqcw-Aw@e142607>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liviu,

On 2026-12-16 18:44:11 +0000, Liviu Dudau wrote:
> 
> With these changes:
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
>

Thanks for the review.
I will address these comments and pick up your Reviewed-by tags in v6.

Best regards,
Cunyuan
