Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16969606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=draS6FNm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8224110F59F;
	Mon, 14 Dec 2026 13:11:15 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 238BF10F5E8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:11:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797253854; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=bh24HRmW45wnpQFECn8tlr9EE2CnPvAMhsMBwxJwQ2B03cWgOi+LnPUnng4E7EgBcLFc2MnaShuRgVjl2htmJkyN4HJYYYfuhNYQzc7p4kCgQiO7K10m19kjW4WVvmSJbXFT27GBDhQhCaIxHabbuCY+HpNrsOT36YLHdAJdd9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797253854;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; 
 b=mil0OasMTd7YXK3sqyF9Dnt92xLvE1JDdmEGORVtTETB2Nha+PSkRXReEwy9AhYUwhOIDFKRHwlz6Rw1xODJ+tWYa2NlgnuY+kSOYpx9FSx/shHSCmXlIIuxRGoOCtFHFfY1vjJhr1dpsB8G+yP1SHZ42I20ikq7/1rpANUQqjs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=draS6FNmFcUA04yqJbpFIu+5R58KjFrHhPLkMY5fUbodvG5hGNNsCOGyyBhgCjn4KtucWjzpftYjFqYZm5n+oSChzPVA8F4x5u6PP0MRzL+PzZizpdrsOUiYF2HL0d4Jx64yLB5qhp4ArdUsqVSzvDI70IPNT6kNA9F0CkuhZN8=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797253850958616.3059084884214;
 Mon, 14 Dec 2026 05:10:50 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 venkat.yadlapati@yahoo.com
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 2/6] dt-bindings: mailbox: mediatek,
 mt8196-gpueb-mbox: Add MT6983
Date: Mon, 14 Dec 2026 14:10:41 +0100
Message-ID: <5xepFrPMRTCs9RgiIAzyUw@collabora.com>
In-Reply-To: <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, 13 December 2026 09:34:39 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the GPUEB mailbox of the MT6983 (Dimensity 9000). The GPUEB is
> never powered down on this SoC, and its mailbox has no clock to manage: only
> require the clock on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml      | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> index ab5b780cb83a..a36780a769d8 100644
> --- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> @@ -12,6 +12,7 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - mediatek,mt6983-gpueb-mbox
>        - mediatek,mt8196-gpueb-mbox
>  
>    reg:
> @@ -41,10 +42,22 @@ required:
>    - compatible
>    - reg
>    - reg-names
> -  - clocks
>    - interrupts
>    - "#mbox-cells"
>  
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: mediatek,mt8196-gpueb-mbox
> +    then:
> +      required:
> +        - clocks
> +    else:
> +      properties:
> +        clocks: false
> +
>  additionalProperties: false
>  
>  examples:
> 
> 

Complete nonsense as per review on driver patch



