Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4DA606A699
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gdIZRw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9224410E46A;
	Tue, 22 Dec 2026 11:37:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2C7810E460
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 11:37:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9044D4343C;
 Tue, 22 Dec 2026 11:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7051F000D9;
 Tue, 22 Dec 2026 11:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797939467;
 bh=P0jQdnJVJCzCQ+A1biiCCyGjANm2EpKZzyiNyj8SD7k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=e1gdIZRwPkVoeOowOWqTop8gwCjbcDiSxXWNe8TRlfAIuyzDUQTdBrFv5TUIrSihM
 snZn/Ltghq15/0+7qEUtEm+SjXKH+xzTXPUahPZKhRgyZAktPi+O2u9cC/Y/QAwFTK
 oXj1wbP9Px4fchLwEVh7iskz1tYA/v9yu8XZDMu7vNq0QiSh4Q6CX9YeQj+DAHSP8A
 03IhoETRXu+UU/A15FRGoh0tK3MhX0t/OJ5KMtxawVjnRqWRvGSxcyR+o3Upf23813
 wcDr45D1JnyXGbSzIH1j3cbhZu2aePsakXDVwidYMAd/YhWST9cjUNwqllo35ZN4hp
 uDkwklxaJr6Tw==
Date: Tue, 22 Dec 2026 12:37:44 +0100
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
Subject: Re: [PATCH RESEND 2/7] dt-bindings: display: panel:
 jadard,jd9365da-h3: Add Higole F8R panel
Message-ID: <20261222-meticulous-junglefowl-of-effort-2792eb@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-3-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-3-dieselnutjob@tuxtab.com>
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

On Sun, Dec 20, 2026 at 10:37:15PM +0000, Philip wrote:
> Add the 8" 800x1280 MIPI-DSI panel of the Higole F8R tablet. It is
> built around a Jadard JD9365 (it reads back ID 0x93 0x65 0x04). The
> module maker and part number are unknown: the F8R is a sealed,
> waterproof rugged tablet, and opening it to read the panel markings
> might compromise its sealing.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Same problem.

Best regards,
Krzysztof

