Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930DB606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o13IbkVq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA3E210F54A;
	Mon, 21 Dec 2026 11:09:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB3E410F54A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:08:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 899B5440DF;
 Mon, 21 Dec 2026 11:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41961F000D9;
 Mon, 21 Dec 2026 11:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797851336;
 bh=xD8OQ1VFGuBLPpq6tX1zMITSuF38og8bW6vcfrqUWvQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=o13IbkVqSK/qFzSyGCC5alpjrYKYN2DhJuhxBR+6dYbD6Bnh4PnBmdsB/LjKlVIlA
 tYi1o3wL9CxiIb4iP8eVhaW30mt1PlSriz5KWzISxMTl6bKFd+qmI0fo7lSAKCovpe
 Fmw202Yo9o85/VCC9i3MMYD8ZOtF1Mve96o9xcvcm83XYr2L8ABcGHzE9QiSa5/9+G
 9L2ZVcDcltbTs4p6+1ch3JgqQPDUYL8zeTv3isKcz0VdqwMBN+oSBcvJoJSdjaGXcs
 oKLIjeUgcnrVsfW8S6x5HBLyc6hMKEq8+mmopD+pGmVzuMVZOA46e9I6fn0SrNIH49
 EUKNBHmRdij7g==
Date: Mon, 21 Dec 2026 12:08:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, javierm@redhat.com, devarsht@ti.com, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Dalian Good
 Display Co., Ltd.
Message-ID: <20261221-vigilant-macaw-of-imagination-ba7de3@quoll>
References: <20261212224815.548589-1-pmazzini@gmail.com>
 <20261212224815.548589-2-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212224815.548589-2-pmazzini@gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:48:13PM +0000, Pablo Mazzini wrote:
> Good Display makes e-paper display modules.
> 
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++

This is already on the lists.

Best regards,
Krzysztof

