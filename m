Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03447606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMka7ptq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71F9B10E39F;
	Wed, 30 Dec 2026 08:41:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD31910E39F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:41:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C615D4040E;
 Wed, 30 Dec 2026 08:41:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF7D1F000D9;
 Wed, 30 Dec 2026 08:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798620103;
 bh=7RfiCbg4kUAE0MNUrORVzgCbUOaPxWGNEQVoCovpH/U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=nMka7ptqV0tS6jVBcCaaUR+biYBMGWN9ZDBoEP+tQ5i6W92vLzmt54NK9Bs4eRwn7
 ttnuA/zKRITNuEC3Uf/3AyZ/KBn1LKS+S9gM3Ml8kECROl79xFhdblC9axieY2kXdc
 0EZaRyLMxdv7UX6e/7ON1VoAiEGk6NPD3rLxb1G6vwWtM1CbEVlzgmT12Q8u68EjcH
 baiJHODeiVMaUHKTdFDUEc34UYxJbcBSCIoevXHPy5tOjJShLz8cDg7E6Gp8tn0iJs
 zw07QnZcIbHtA9b7JV1SSbgwlW+PQCCRGSL70iODKtgbv5v7ruB7OBJgBBriHE+6Q7
 xBkz9BdIgUNWg==
Date: Wed, 30 Dec 2026 09:41:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: robh@kernel.org, dri-devel@lists.freedesktop.org, conor+dt@kernel.org, 
 maarten.lankhorst@linux.intel.com, airlied@gmail.com,
 linux-kernel@vger.kernel.org, 
 jbrunet@baylibre.com, tzimmermann@suse.de, vkoul@kernel.org,
 neil.armstrong@linaro.org, 
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org, mripard@kernel.org, 
 martin.blumenstingl@googlemail.com, krzk+dt@kernel.org, mani@kernel.org,
 simona@ffwll.ch, 
 khilman@baylibre.com, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v3 3/6] dt-bindings: display: meson-vpu: Add the CVBS DAC
 properties
Message-ID: <20261230-colorful-crab-of-fury-fef936@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-3-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-cvbs-community-v3-3-04e920cf14ea@amlogic.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 29 Dec 2026 08:50:36 +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> The CVBS DAC converts the digital video signal to the (analog) composite
> video baseband signal (CVBS). This DAC is part of the HHI registers.
> Add the phy and phy-names property to describe the relation between the
> VPU (which outputs the digital signal) and the CVBS DAC.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>
> ---
>  .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




