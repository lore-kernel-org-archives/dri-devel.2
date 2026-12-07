Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588AB606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2S5nxne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8EE610E220;
	Mon,  7 Dec 2026 06:02:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8185210E220
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:02:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 693A242E14;
 Mon,  7 Dec 2026 06:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3971F00936;
 Mon,  7 Dec 2026 06:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796623366;
 bh=NJ9N4RM7Iqwd6f3/ihM3Af++TPOwNHfH/WTdy0B/vQc=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=S2S5nxnenpEwLYlyE5ZCrfOhD57XTNbVbrenlckAvGZfMHSPpDfALSbUexVqSqr+e
 85yHx13KgFgkNasjDDf9BXkl9q8nZXHaI2sekYvV7Bj4zpCF0ikzxymp0DYV4YkX4O
 Nw5doh8jQTaa3UFn2+rmXNUcvpxPf66m+H14s/I9eNPfuPFebcTUnHyGaStEJtV+CR
 D4OOpy3/wN0INNdqyHIDFdusTjIMsEcUPLPnSFhaYvn+rRXIKA08huRz+usn6L6Afy
 O+nrLBgBqKVByBOBt77+QJSxdjnutcwSpzER8Y4Q74VJ7o+CBTJR8FgPa2hjQzvqe7
 lXAUNCjx35lrA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: display: simple: Add Techshine
 TS-P0700031A panel
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 thierry.reding@gmail.com, sam@ravnborg.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, Andrej Valek <andrej.v@skyrain.eu>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204151201.515408-3-alessandro.zini@siemens.com>
References: <20261204151201.515408-1-alessandro.zini@siemens.com>
 <20261204151201.515408-3-alessandro.zini@siemens.com>
Date: Mon, 07 Dec 2026 07:02:42 +0100
Message-Id: <179662336299.586375.15002260444733135807.b4-reply@b4>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 16:12 +0100, Alessandro Zini wrote:
> Document the compatible string for the Guangxi Techshine Electronics
> Co., Ltd. TS-P0700031A 1024x600 single-channel 24-bit LVDS (SPWG) TFT
> LCD panel, which is driven by the panel-simple driver.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
