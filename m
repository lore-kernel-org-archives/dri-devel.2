Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C62606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJ4OJ6B+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C425011357E;
	Fri, 18 Dec 2026 10:31:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0680E113580
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:31:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C9FE241367;
 Fri, 18 Dec 2026 10:31:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3551F000D9;
 Fri, 18 Dec 2026 10:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589880;
 bh=rpMsST/CWObChjg9QCzLIq+uB+TvL6MUaFdDa+RZSpQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=cJ4OJ6B+NUCQeWnUcI9w/Rb6QCBpAWnFYBKx5hR48daACDQ9IjlgSRa0mEsPmv27r
 AayZ73Xm7Ycv4yLaPY9neHoRKAcO4Q0OlLrQLtaARDvEG0TH6U20SETq1A3aMsfYue
 eoxGBzjTO08PZsuQ0xf/N9ZQGnLpSlC3YIR2PwNt5CEgeF52xCsSZpJnBLo8nSZBF5
 fxFDCvB0oosbudAr5/SV8iugJKVtLzavbG3yRZGQ9zdizuFE2k3zXr+sdXTbs/aA7O
 yV1doZPhBMKefpNg9RDglK08n9aw2Y/iOt1Y2zpT3MHgSRy/zc1+0UmFDOaC9aiUY0
 HgrPRlYK9/nPg==
Date: Fri, 18 Dec 2026 11:31:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: devicetree@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, David Heidelberg <david@ixit.cz>, 
 Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>,
 dri-devel@lists.freedesktop.org, 
 phone-devel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: display: novatek,nt36672a: Add
 Tianma TL062FVMC32-01
Message-ID: <20261218-quaint-papaya-chimpanzee-4442a5@quoll>
References: <20261215231018.168707-1-gabin278@gmail.com>
 <20261215231018.168707-2-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215231018.168707-2-gabin278@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 16 Dec 2026 01:10:17 +0200, Andrey Derkach wrote:
> Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
> (lenovo-sprout).
> 
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




