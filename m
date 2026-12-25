Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3D2606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXJkniEO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A6C310E2E3;
	Fri, 25 Dec 2026 17:54:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A326D10E2E3
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:54:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C2135602CC;
 Fri, 25 Dec 2026 17:54:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E461F000D9;
 Fri, 25 Dec 2026 17:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798221257;
 bh=tP+46wA+3zg3RBiE/+uaOYf+wS1niw7cv//CI8Uk2bQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VXJkniEOzs/ToJJKnBfjJZfiJqUBJhh8kv4FpFge6NxVBGlMsc7+5eqZkvvb/+yZ0
 051wGCVdas6U4lPSCgAawkNKLqaGstDyiP5YoymVKJ45VD32f/QlTNSqq/AUnckKRF
 Mx+toD/vlnaii7pGbNfxP/X1MpjKQE7QcOhGVU5/wRD68j3PxbE86SFQiXSpJWABxE
 tHg3cnDRCr6Xr7uxwSW6nwQsk4IbOqfE6JVo7kEWWzfSR6GtCxQyOgyX+N4Qvri7Av
 n8I8zqWITjgJ5miGpqCnq9ydSAh3OqW//8Y619mpuVp0g9qvFm5uRzbCg/jPcbQVJL
 cdA7mEnnE9img==
Date: Fri, 25 Dec 2026 18:54:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: linux-gpio@vger.kernel.org, dave.stevenson@raspberrypi.com, 
 895761900@qq.com, airlied@gmail.com, dri-devel@lists.freedesktop.org, 
 robh@kernel.org, linusw@kernel.org, linux-kernel@vger.kernel.org, 
 krzk+dt@kernel.org, simona@ffwll.ch, tzimmermann@suse.de, conor+dt@kernel.org, 
 dmitry.baryshkov@oss.qualcomm.com, neil.armstrong@linaro.org,
 devicetree@vger.kernel.org, 
 mripard@kernel.org, jesszhan0024@gmail.com, maarten.lankhorst@linux.intel.com, 
 brgl@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: Add freenove vendor prefix
Message-ID: <20261225-greedy-silkworm-of-warranty-0dc74a@quoll>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
 <tencent_CB302ACA992C1D9E27DB133CB6F417DE6E09@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_CB302ACA992C1D9E27DB133CB6F417DE6E09@qq.com>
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


On Fri, 25 Dec 2026 09:46:23 +0800, Zhentao Lin wrote:
> From: SuhaylZhao <895761900@qq.com>
> 
> Add the vendor prefix for Freenove (https://www.freenove.com). The
> prefix matches the company name and domain. The FNK0118C DSI panel
> bindings use this prefix.
> 
> Signed-off-by: SuhaylZhao <895761900@qq.com>
> Signed-off-by: Zhentao Lin <173039613@qq.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




