Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAE6606A693
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeNFztTH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E47DE10E32E;
	Tue, 22 Dec 2026 11:36:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3261B10E32E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 11:36:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5EA144380;
 Tue, 22 Dec 2026 11:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89701F000DD;
 Tue, 22 Dec 2026 11:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797939399;
 bh=Vo28uPa4fJrzcUSi0ZJQlSp3ar/XdTp5J5nVM/J7zWw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=TeNFztTH9BckuYy12vygxa6qlEuK3ZP/Xgq8Ax1UtfBpjBIFiXoG/sEp9PENNjU6/
 XleyT909Mk6IBfCD03nFodrsGzBOvlzz4RL237xqmobK1BxdyZRyKVQgEe+kMe4yNz
 COHPtRICMn5dDFS4tIM793KzUWr2eK3cGGegEL9Q+ubwI7RMaQVlsBDI0SEreVAooI
 3DnwDfgr+XoQ2Lfmf6G1wXKFTrsw5JR1sh/MnGShcCZd2EBmbULaXLThIDtjODuWsO
 O8u+cN7lVP2d6VMa9GHX++4qyxE7wrBFr+/TlCOAB4IMYTUVTTAjWKWUviLTISMNvB
 zzRZL1jwby8/A==
Date: Tue, 22 Dec 2026 12:36:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Philip <dieselnutjob@tuxtab.com>, Andy Shevchenko <andy@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, Heiko Stuebner <heiko@sntech.de>,
 Jagan Teki <jagan@edgeble.ai>, Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
 Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
Message-ID: <20261222-cautious-jaguarundi-from-tartarus-b2b50f@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-6-dieselnutjob@tuxtab.com>
 <20261221192808.0eafbe56@jic23-hlaptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221192808.0eafbe56@jic23-hlaptop>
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

On Mon, Dec 21, 2026 at 07:28:08PM +0000, Jonathan Cameron wrote:
> On Sun, 20 Dec 2026 22:37:18 +0000
> Philip <dieselnutjob@tuxtab.com> wrote:
> 
> > The MXC4005 and MXC6655 are listed as trivial devices, which rules out
> > the mount-matrix property that the mxc4005 driver already reads and that
> > boards need to describe how the sensor is mounted. Move them to a
> > binding of their own that allows it, together with the optional
> > data-ready interrupt and the supply.
> > 
> > Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
> > set externally by the pull-ups. The supply is optional so that existing
> > device trees without it stay valid.
> > 
> > Written with the help of an AI assistant (Claude); reviewed and tested
> > on the hardware by the submitter.
> This AI tool use section now belongs under the --- 
> > 
> > Signed-off-by: Philip <dieselnutjob@tuxtab.com>
> 
> Sign off needs be a recognisable name. Whilst it doesn't have to be a ful
> legal name, there are a lot of Philip's in the world. 

It has to be a known identity, so if not full legal name, then known
identity requirements are applicable (e.g. signed key, vouched identity
etc).

Best regards,
Krzysztof

