Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D3606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2KZJ9uw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBA0910E516;
	Tue, 22 Dec 2026 15:43:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 097D310E576
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:43:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2F186620DC;
 Tue, 22 Dec 2026 15:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4311F000D9;
 Tue, 22 Dec 2026 15:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954217;
 bh=/boLZ0K5rb4qW/Qh42xPwbNigNXwtDGfAiAw91kp5PY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=h2KZJ9uwU8yNdFSaV9H/Iz2KY11v+Bsguy6DdJjkO8tMk6DmFF0wCpy5PxMYHDLWc
 cuI9mWjIuSGIv3Hvn7zBMRE4mVfr4BhP9dX3YdnxAkMdYD64P+2+PUcHCzLN1VGkSt
 RElNH9mKC2Lca/cfDd9QtO7HAloPovjXsf8Y4AG8FnIjRVKyoL4IQDZ4CqKV9kwWSl
 uoxIUlopGVCOaVmIlYIRn6F5qP5rBrBPB/m1hlxJUKEG6e6J/UxIaROW+761jozZK9
 LzLZk4GpbhZkcjtj9Vobnrh7GUFqj37uLuGkE7KKC1QU0D47zgrDmlhZwOnhQS3Hbf
 fbdGvPvq3AsjQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add
 rockchip,rk3576-rknn-core
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, ddrake@baylibre.com, royalnet026@gmail.com, 
 sidong.yang@furiosa.ai, ulf.hansson@oss.qualcomm.com, 
 abel.vesa@oss.qualcomm.com, sebastian.reichel@collabora.com, 
 chaoyi.chen@rock-chips.com, shawn.lin@rock-chips.com, 
 finley.xiao@rock-chips.com, diederik@cknow-tech.com, alchark@flipper.net, 
 leonard@lausen.nl, vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 iommu@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
Date: Tue, 22 Dec 2026 16:43:34 +0100
Message-Id: <179795421476.221401.13470484182166941515.b4-reply@b4>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 18:29 +1300, Jiaxing Hu wrote:
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 4
> +        clock-names:
> +          maxItems: 4
> +        resets:
> +          minItems: 2
> +        reset-names:
> +          minItems: 2
> +      required:
> +        - sram-supply

All this will conflict with other patches in-flight, so be sure one of
you rebase that part correctly.

> +    else:
> +      properties:

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
