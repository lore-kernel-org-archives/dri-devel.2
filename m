Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEF3606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKiXM0f4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E352D10F3E5;
	Mon, 14 Dec 2026 09:26:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03B1E10F3E5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:26:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 58F2C4088D;
 Mon, 14 Dec 2026 09:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741CC1F00936;
 Mon, 14 Dec 2026 09:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797240403;
 bh=LX+bOD+1AfDxWTT3ZkQVMkb5kT2aBS+Uj6kxFO2UQ7U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=UKiXM0f4P9DdglOwN7KDEQt4IJrMs4Y93ybSwl1WJoV2akYPEWGGCX3xRdx8IIMPG
 x5+PSEmyhnjT9AJqqUVxwIn4H+EXxhRJcjefLdOYgNftsWkpA+rlBc7R6cnTbwkQRJ
 gNJ5iEhf7J3hdHYeA8hZiWrzYJ7UgXxqLRRBqsadvyt6VdafLVMH2LIA34qjKeUhg2
 gNnoXTC7SYhQdAgnpdhBpQieenA52JvngORn/7RFzZsHzJyfxDPZHXAVD5lmFX0cho
 leAZ7izcz6qEUtqSaZPnbjTIAhL3ofS0xY9vltFgbCtUsiSlCY9iqZ+uek9C1WDj4E
 5XItzaVxQcYUA==
Date: Mon, 14 Dec 2026 10:26:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sumit Semwal <sumits@kernel.org>, 
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, 
 Tiffany Lin <tiffany.lin@mediatek.com>,
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: soc: mediatek: Add the MT6983 VCP
Message-ID: <20261214-indefinable-wealthy-kraken-cc0c19@quoll>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-vcp-v1-4-29d691be3039@yahoo.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:05:09PM +0530, Venkat Yadlapati wrote:
> The Video Companion Processor of the MT6983 (Dimensity 9000) runs the
> firmware that programs the video decoder and encoder engines, which
> it references.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/soc/mediatek/mediatek,mt6983-vcp.yaml | 99 ++++++++++++++++++++++

Please read writing bindings and writing schema.

Best regards,
Krzysztof

