Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D742B606A689
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPPvnOA/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39B5A10EE44;
	Tue, 22 Dec 2026 11:39:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03EED10E530
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 11:38:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DCA0A436B0;
 Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FDC1F000D9;
 Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797939534;
 bh=AolmSorCBzOhV9hiAWyMMjtDOU36fu5Q8p33c2iuQrI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=CPPvnOA/p//UbZtQJg2Y2vKRkIi36IewNWNNsx3uenCBhR8tL7NuooODJKWD/9tZe
 fJ9Dfp1G+7Xy0NnOa5Lmi3PIwg4wEPGldRi8M7lJ3WaZefmw34qqGScxKFvKgCR2Pf
 6VvfCjYNK2otSSGqPeHERs3oZVhRbqgtpnmFSC8+3ROUUoFa7/46r/vrzdpuHHS0vk
 7dadH8td+WQz5YgZ94yHtLseI0QOHz17cRM6k415HQCp0drEN5nGlcgLz+I2KXRdcw
 9llu/+ncnhIMICUzxIW8O9olwutO1aeWDjddnkWx3LM0nHBecbAXVco8ofQxdxSdap
 6ov9l2HRVn+7g==
Date: Tue, 22 Dec 2026 12:38:52 +0100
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
Subject: Re: [PATCH RESEND 6/7] dt-bindings: arm: rockchip: Add Higole F8R
Message-ID: <20261222-speedy-bird-from-atlantis-8fe366@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-7-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-7-dieselnutjob@tuxtab.com>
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

On Sun, Dec 20, 2026 at 10:37:19PM +0000, Philip wrote:
> Add the Higole F8R, an 8" RK3566 tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.

This does not belong to commit msg, but changelog.

Also, you cannot test it on hardware.

> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Please use full name.

Best regards,
Krzysztof

