Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D865606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOr1MWxe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7581810E3C2;
	Wed,  9 Dec 2026 08:26:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2FA410E1F0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:25:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6098D44F41;
 Wed,  9 Dec 2026 08:25:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744A81F0092B;
 Wed,  9 Dec 2026 08:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796804755;
 bh=lH9HIrf/YNMNJYzejuoPEmfVX8WeYn8/Yid2JODteoc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=EOr1MWxeikmEkg6OaVOaR9SCF4+SN4dxJ1/gPaUFTx9OiEC0N+qqH+nlGjSQ/QkzL
 l4SrBKnfy5Zp5D7DpO4rf2rZWmahiIK/5fJDS/9Z5nl/iCQNBV8AKjqbIAUhUqNc4A
 Z3tWPkoJze4INpP8wNTL4KkGqRkgppZh2UogjGRM7o06681mpIL2WVBICIzfebzloO
 z+9IuK+MvV31JQEF+pp/SjQ04PFTtO52ZhYEJUdP2QGYrqBSDisb8cT61AP4SrQUTv
 dbs15bF8gstqrZ7FD2ZR/feFtURlbgB0X3gLaG9Ma9OCECANSXEmvVT905jZQfmjvE
 wjyNXwsbVd/LQ==
Date: Wed, 9 Dec 2026 09:25:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 thierry.reding@gmail.com, sam@ravnborg.org, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Goworld
Message-ID: <20261209-pastel-lorikeet-of-tenacity-2fc3ce@quoll>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
 <20261207150206.561354-2-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207150206.561354-2-alessandro.zini@siemens.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:02:04PM +0100, Alessandro Zini wrote:
> Add the vendor prefix for Shantou Goworld Display Technology Co., Ltd.,
> the manufacturer of the TFM19048B LVDS panel.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

