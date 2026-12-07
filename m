Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD37606A336
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0Z2g4uw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D54710F58D;
	Mon,  7 Dec 2026 18:14:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5622610F58E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 33F5F414C9;
 Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78201F00A04;
 Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796667287;
 bh=iXZCe+ld+0CbJ/w1Zv/ICSntMciIjt2ENkRRuJYyBMs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=j0Z2g4uwRgGRZ9PNc4vQoEQrttdlKUSY5SCWFNkvNqQIIua4suNIfbCRySWRpewav
 Cm4GVz9e1Chd/URMqmpO4fDfym6LPU7wAlnLCZlTWP8qRUmZ5QCx6T0L2Tl7HubJXV
 YCJLECCLD4oTx65T69ROCGn2uKdBdOZ9S1iPBQPn+EOVhMgAFFSXjNCh65M7+FgbON
 jnwoW9OG+Yw7aijMf5MC4GZvCxcb6jWuxK0/t3bPt/OR+BYGK8BTSzFZcCHo+30nLv
 qiebVhUBBYyqaTfC3EzgdYKLRw4wuOsYOOFPr4dz9stg/mkD9H2ypm3mBqX/Xsr8+N
 c7vnLZgu9fTFw==
Date: Mon, 7 Dec 2026 12:14:45 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Ritesh Kumar <quic_riteshk@quicinc.com>, devicetree@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Bjorn Andersson <andersson@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v2 01/10] dt-bindings: display: panel: novatek,nt36672e:
 Describe the reset GPIO as active low
Message-ID: <179666728490.1609417.13144325663920474309.robh@kernel.org>
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-2-vz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126134508.320700-2-vz@kernel.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 15:44:59 +0200, Vladimir Zapolskiy wrote:
> The RESET_N pin of Novatec NT36672E panels is an active low signal, and
> panel-common.yaml expects active low reset GPIOs to be described as such,
> however the example in the binding describes the reset GPIO as active
> high, which does not match the panel hardware, but matches the inverted
> reset signal polarity overlooked in the panel device driver.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>  .../devicetree/bindings/display/panel/novatek,nt36672e.yaml     | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

