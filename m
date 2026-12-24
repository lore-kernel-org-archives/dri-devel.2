Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37683606A699
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqh6VgB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80A3F8989C;
	Thu, 24 Dec 2026 10:43:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C71B8989C
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:43:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A64A861B4D;
 Thu, 24 Dec 2026 10:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC88B1F000D9;
 Thu, 24 Dec 2026 10:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798108980;
 bh=usL2uzWF6vntIJNWuOwNTir7zjGpgzKT2T5Blp3UgKw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Gbqh6VgBQlyu44sZpOXSpvJMwNZkgOoHYOoovUsN57hRe1RP4fOX4hVKBn22tNTvc
 4WpQDEwyp3uQbCFeenthQZjAdlSFMlvH0kUh/Ox+zg+wBpXFtN2EUMuZIeUpCNuNS8
 A192mmeGRdA9lD8SoK02t54EmdvFkZ5OuRK6tQV6GUGy2qTQUoTxTQlylNOp++BFke
 bIW5AHHpZBS1v1+Dm3FyZKu15Wjs2ZplA+3Hda/wFZhNMkEbapMnk/o9sLy1Jpqgo9
 2TEE1I1ih7pripw93XQ0lBIpnQ3O3nRaEY+AJ5qAAmC/bxsH+3ExcwmV6rCn+wqSis
 cv9DzXClLk7GQ==
Date: Thu, 24 Dec 2026 11:42:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: tzimmermann@suse.de, simona@ffwll.ch, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, robh@kernel.org, 895761900@qq.com,
 brgl@kernel.org, 
 dave.stevenson@raspberrypi.com, maarten.lankhorst@linux.intel.com,
 airlied@gmail.com, 
 neil.armstrong@linaro.org, conor+dt@kernel.org, jesszhan0024@gmail.com,
 mripard@kernel.org, 
 krzk+dt@kernel.org, linusw@kernel.org, dri-devel@lists.freedesktop.org, 
 dmitry.baryshkov@oss.qualcomm.com, devicetree@vger.kernel.org
Subject: Re: [PATCH 5/6] dt-bindings: display: panel: Add Freenove EK79007
 panel
Message-ID: <20261224-loud-cordial-pigeon-cd3e62@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_D7CFDF203170CAB52C5B9ED3DAE93DD4F409@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_D7CFDF203170CAB52C5B9ED3DAE93DD4F409@qq.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 23 Dec 2026 10:31:04 +0800, Zhentao Lin wrote:
> Document the Freenove FNK0118C panel, a 7-inch 1024x600 panel based on
> the EK79007 controller. The panel is powered from two supplies and reset
> through a GPIO provided by the on-board MCU.
> 
> Signed-off-by: Zhentao Lin <173039613@qq.com>
> ---
>  .../panel/freenove,ek79007-7inch-c.yaml       | 70 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 75 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




