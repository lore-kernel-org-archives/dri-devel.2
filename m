Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F346A606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut8Znwdw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60C7710E9A6;
	Tue, 22 Dec 2026 10:19:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB87710EDFD
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9BCCC4411F;
 Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA791F000DA;
 Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797934748;
 bh=/kyoLNyF4ZUAR/WWoEPLoVUNVIsxSW/pjDi74olrfBg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Ut8Znwdwp257syQMOXnP4q+PP8+wv7vBBnn6C3jHaH96xE8LBVvth5Zaqt0MIiKl3
 Apr4LozmGFqm+PUmhfgLKx1cP5iRZ8kTp6ZOaakI/NUI/Zv8sIGKb5TMCaG+LUXvdr
 BZF1ARWHmh9ih9GsWD/+WZEcVwjWK+8bww3iGdfeRNeRrJFyfIyLT63UVfFmvnIrHF
 89hdUfnfnFgmYkhRWaEU0fETXBLUkTrK7aQ5Ed+XgqDLvDsEKXokHAPvlD+c5N2XlV
 WXIzud0FeDEUi78Tyoy8MzGMZzODDefdtb4hL28AUErDUal9FVTI9S6W4OZsS3mpXn
 AJtFpNlj2J6wA==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Srinivas Kandagatla <srini@kernel.org>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: document the Seca
 compatible
Message-ID: <20261222-fluffy-puffin-of-enrichment-01cfcd@quoll>
References: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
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


On Mon, 14 Dec 2026 16:42:36 +0100, Bartosz Golaszewski wrote:
> The Seca compute DSPs expose a FastRPC channel compatible with the one
> on Kaanapali, same as Nord.
> 
> Add qcom,seca-fastrpc with the Kaanapali fallback.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




