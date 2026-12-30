Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29913606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ+kZSri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 928A510E056;
	Wed, 30 Dec 2026 10:19:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE6AD10E056
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:19:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10A6B60D67;
 Wed, 30 Dec 2026 10:19:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9221D1F000D9;
 Wed, 30 Dec 2026 10:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798625957;
 bh=gBQpAndv5PavbPmxnfX/DVFoFxeT5i2bxKViulusxZM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WZ+kZSriBZQGgE2WH5QF1nZX+mjMx19/1eejXuUsKc4cjxz8uI4aHbuT3H154SUdT
 5o1jpwfwB5H33tWSVfr/lzq0QpRW036nrVjQ1V+Gqm7x8exBAabfF2CkeekO8Mr1BO
 R9WZQl8LmBgXdTv8PwIxnOmGDCYEUKKy/rk59ySwdhGbjeIzT9y6AmxeytU5rfK2zg
 yc40M3fYWG7nTjT4qReRtiULTxh6NU4L4EjuwobI8SEWWekVJdRrQyt4LI6uM5tGAg
 tqYmGjR+hnhpeozTYv2o6aKi+rGdvMqwJ7ofduWQxZxXm0DzJVKTgAIiVrV5sC3V2V
 8CFTjuggnWnZg==
Date: Wed, 30 Dec 2026 11:19:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Jayant Shekhar <jshekhar@oss.qualcomm.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
Message-ID: <20261230-delightful-lemon-bonobo-fd31f7@quoll>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
 <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 12:15:30PM +0530, Jayant Shekhar wrote:
>    reg:
>      maxItems: 1
>      description: DSI virtual channel
>  
> +  exvdd-supply: true

As you explained in v2, EXT_VDD is not a supply, but input pin.

Best regards,
Krzysztof

