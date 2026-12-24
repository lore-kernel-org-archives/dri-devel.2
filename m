Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D72606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7hIIQbp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7B4110E5A8;
	Thu, 24 Dec 2026 10:37:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90B7C10E664
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:37:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B3E1660E5B;
 Thu, 24 Dec 2026 10:37:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6811F000D9;
 Thu, 24 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798108654;
 bh=il1gbqzpH1RtV7FavmnElSm+x3nGmnblzytR13PThto=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=P7hIIQbpgc7Sk0QsikdUf6l8mEK68dVO+T016xDS4tcIJayRntBGsUgZFUDOl2hx8
 MxDLfBJvYdt9Gktj/PLyAc+fpsXZYgRfG2adfDKejcxX5shHXJFGgWL5FYiYnTigTy
 Oj6G9KQzCiHP8bd+FXxR2fXG6znWFbckMbcLRM2rUm4oOoGgaP5trpZDErSTujY0k+
 mJSVjuPaojyi5lsafLZersftBf3p5WS5ShjamaPc/i9aAJis/MFToKmwbZLAeoGXvh
 5m6hRMuMELcmKxBhrFIPjmx9nhaHZudJ/+VLBRL38lyTKmm9FbS8Bgqz6rHu2Ie5dZ
 LWUh6h+A7nn6Q==
Date: Thu, 24 Dec 2026 11:37:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org, 
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, 
 simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com, 
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add
 Freenove panel MCU
Message-ID: <20261224-finicky-silent-ibex-bc2cfc@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:31:01AM +0800, Zhentao Lin wrote:
> The MCU on the Freenove FNK0118C DSI panel implements the same register

so freenove,fnk0118c is your compatible, no?


Best regards,
Krzysztof

