Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44541606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJhSlAfI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACD1410E214;
	Tue, 15 Dec 2026 04:48:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EB2E10E214
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A5C746126A;
 Tue, 15 Dec 2026 04:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E241F01564;
 Tue, 15 Dec 2026 04:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310101;
 bh=4+PRmpn9FGPPxKp7yrU69LP2iLqapNeLXJmA1uNyrEQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=IJhSlAfIP28OOjiCJ+7UWDf6Hx4Vpf5NW3LHxnJmwj4fD+ewSamF0c8A4+9DbcsOl
 75fwtdinv2wczlx1zjELiyHqBhz0fwsjG4dYugwwVWbHvNWVgF1RPWr8CMOYUaDQqs
 XBRoViwd4ouVEMYTGhbLZaArEg8PmRcl17UXTyt2WCVUOQHOF+TuQCyIxpVPfMDX2N
 P7hZRTs6YExq511y+v/mkseSC0ImY6t8rcWxwFfI/HBPo34YMefA+iXS2McjosjfR1
 musfv3/rD5tbfajSTCYDLNAWJCyBloy2a8bdftWXM/OgFBU1PifnjyRp9TEUwQQOIv
 Jchw/7hxWsSKQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: display: simple: Add EDT
 ETML1010G0DKA panel
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: neil.armstrong@linaro.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, LW@karo-electronics.de, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261211232833.1103571-1-festevam@gmail.com>
References: <20261211232833.1103571-1-festevam@gmail.com>
Date: Tue, 15 Dec 2026 05:48:17 +0100
Message-Id: <179731009766.23258.3133550561083871566.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 20:28 -0300, Fabio Estevam wrote:
> Document the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel.
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
