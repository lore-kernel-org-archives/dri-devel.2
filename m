Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3159606A69D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUwRf43T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BCF810E321;
	Tue, 22 Dec 2026 11:37:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DED2B10E321
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 11:37:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A97CE40BF5;
 Tue, 22 Dec 2026 11:37:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D49A1F000D9;
 Tue, 22 Dec 2026 11:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797939446;
 bh=uwZAuE3xMazfsLyKq18gZp7PBgLIBuEYAMmHRxoUURM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=aUwRf43T/swmmYDDvY3wdCnHMbBFK3vSnlkALJcjYbpWEour5AaaJuRk+YHIP/c3Q
 m4icnXsnlFyUSCial737Y/IVabglq8jVN7RLObGAiK0ZlupPGPeUes5frXgHM4nxwQ
 86zk8puvTbgoK+upAIP/CmzoAiyf36xkmP5roshZkRLrwN9q3vSrXNRJ00chuq/CWF
 HcBac7HBLQJCHI3k9XpF6nTlYGQFZ3aCjoPW4tikO8iU2KBr8q1FoMax/Su02Fr3tk
 lDRAdJSh1FeCodEl58+Vv4Pr780O3E9rKAPwuUErtN2GwJ4Qqvrt98f7l7PqaUl0RX
 vP7P5qeUQxKQA==
Date: Tue, 22 Dec 2026 12:37:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>, 
 Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 1/7] dt-bindings: vendor-prefixes: Add Higole
Message-ID: <20261222-notorious-handsome-monkey-1dad22@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-2-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-2-dieselnutjob@tuxtab.com>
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

On Sun, Dec 20, 2026 at 10:37:14PM +0000, Philip wrote:
> Add the vendor prefix for Higole, maker of the F8R tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

We cannot take anonymous patches.  We need known identity. Please use
full name or get your identity known, e.g. signed key.

Best regards,
Krzysztof

