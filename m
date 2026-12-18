Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630D8606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CstcLGAK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC84510EA7E;
	Fri, 18 Dec 2026 00:47:26 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5253210F155
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 00:47:21 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd7ee932ffso31095e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:47:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554840; cv=none;
 d=google.com; s=arc-20260327;
 b=J7MRW+H3JxSRvHW9cC5g7tMEkB3LQsqKkDmc6oddfChHitWTt77grmBgm0/pebS1EC
 7RHc3Ewl6a807GuZU//sXfl7NyXZ9BcbzAA/icxp74sClzrnOszGTtAjpfEj+0FFPnqJ
 3oOQBLVTXRVgm1Q6lpntvd84MkcqJlxRpdGtqeSylkzswqTXFu04radTFINoZ8sPzOjs
 uvJIPNcyVkbX28CnAFPYlLlDVw/VTttXqNbfBTT/a3NN8ouHGzcRbPkoHsbktxrPw36Z
 JjRp5/E16oy2ehNq7goDkO5GMxn0Qxxuc02IUc8Q8j6NCdFeKoMRmsv/8uOSc9pKVn35
 odVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
 fh=/cSYVRhtghYtlTyA6gmvaLLSm9YKCJZ5K6sAZ6wW1+s=;
 b=LAz+Ibz159gYdZQojXo31+KZaLzzApRVkUnRBLk4afc4EebUjnZVdeiMQcG1/xW0VA
 BBtf8ktiDJR2V/Gi2hAWz9+qBgnTnm9KemhDlyZS84Cfw1oUui085Mb11Yrtu3MqQjWv
 SI5FgwIITU0TxNA6iPwPQJTBJHjL/+M9TAxRdlGU3RtnCSlQtVNA7ROFABkzxytoEVHT
 iYW4NZriZF5ym+fwerSekH4xs1fAhcIxadYIxkHISi1sf5P8urKdOri10fRKqSjhY+ld
 hYAIB6ImdpZ5Qv+A1g6QNXY0A+JNR5c6J938av3OF05mmRWRKWbTKzPl+7EZtUBRgvYk
 g8Gw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797554840; x=1798159640;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
 b=CstcLGAKwMJYeRQk9PdyJdQx7JWJ/F3zwYW5Jj13Xi8fO5tyOsU1PNBv6NyLpQN9eW
 cjATDOu366bVd/vDPu7R2m11t4+tZim2SZFRFLECZkR8nbPQVYaFVejTIFbRoIObrf9J
 cGOdfhItbOeU1ajl82AHzI9RwkqOAXM/skqtKpCh9o1w/4urvXrDK8G3w1qWPZycxpN8
 fTRm8tF8mZv0gJLvMoGn8/V+1YHP5G8ZcdEWnkLJ/3na/X4gV2aWefdEwOuy4jIyfvkz
 7PQyuN4igERl0zfE0my1FSS8ZxnpZ2hyFUGeov/hisYUwB0qThql3wvd300Sn3XQh25b
 zLYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797554840; x=1798159640;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
 b=FXjMKHydRxtNlMGmz6zCZu35PO7QZWkSZVcolp/3vbJeWypGwb7dk7uxZ2ye9qs0Wj
 ZNJ6W0VENX4qTx5v6FgOZBra5o0vrRvKfxKQTPLkIHrTPQOBsy/cub+TeqG1TXEHqYws
 ysgXLiETwPfPnF7lIxLqOYhjrzHwYPK9xChsF2TQ2ItAzuXKiRGZ0XiNNoDNqvI98w1o
 fM180WmdF7glgqM1MF/mYwDMybxN5KstuAd+ZtI+e/hrPVYDGTQIlJJizvnW9sKeRO6j
 i2hqrsHajh82Nur5VcSvHZFig8eVme8xtPwcqHsVVKF4Pvq9I/g8KOau0UtBCIr7B5ro
 SH0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHlPmWDRd9TrIw7B1JbPsVVGcIDQXSFUcuD1LeEFhE3D3f0K7k0lut0++43IsorWUQOdS95Cmun91Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0CkP3zyQ+GYbNwuj7J5p+cRMGqlXvBkXvhGM2xYxm5pRTip9A
 EwjeOCR+lHeTjpHfDtHzYAmmDsKarHqMuf/jgocsCfEHn3UPz/JRHXZa7+q6b/8ZF4Zip5wPmIg
 H4wYR2374/OdDlN0QeqT9z8IeyPMVighB63p0XURZ
X-Gm-Gg: AZFdTZeWf0WgTpD2LqfI9UD8GWJyt+2J9mpOrKcFvPQh7LFQRNzbrZe/7R1z26WiG0/
 4p6I3YRMpdfguInZs9GZLn6BwkC28Pe+S4fP2S+Lyj6FmA2iMgDtYRsbMrmWhjqHC1za9Njz+2u
 Ju334lbB5eis41fASTQdC/NYODArTpc90fCFrW/rQ1LgQmgiusp3Ck8jIB+8rMDSrV29h9xxgI2
 UfHZ8PRu8k8BCCvzxt2gZm5FyLLCEft8lAa4/ON0rAbrSnTIJIl6N48QQFiZq8JpiNwFJ1pEPvo
 0ain5umn4DIbkEv530aRGgcXR4VKkz2wRwP5bvv5U73MZZOkXFk05o9brkOKPkaMflaAQ75XOCp
 L0BslSvCDF3Tdtb5mMuT8RE0hyjsshx4+/dYlpDyo1sF0Lyn+yEyslmyk23kM9KB7sYo48zBmPk
 29PJ2JP+uDJ60F32LXHQUUZ/LKFbqGo7adz9TjBapU0ANB
X-Received: by 2002:a05:600c:468c:b0:4bd:a6ff:a2ce with SMTP id
 5b1f17b1804b1-4bda6ffa5bamr21635e9.32.1797554839374; Thu, 17 Dec 2026
 16:47:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217234536.2274583-1-cmllamas@google.com>
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Thu, 17 Dec 2026 16:47:06 -0800
X-Gm-Features: Aa3M54r3f-fvKQY_5FT64MDFXJcuq00_A6qITPRyoJZt1a3WENdZInem6x_jGqc
Message-ID: <CABdmKX36X5iinFbQzMxoZXsLTYw8my2QOk0Fx7Lo_qVA5NsGUg@mail.gmail.com>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 kernel-team@android.com, 
 linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>,
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, 
 "open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
 "open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
 "moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 3:45=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
> DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
> attribute flags. The DMA API expects the flags to match as explained in
> commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
> released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
> as well to silence any "device driver frees DMA memory with different
> attributes" warnings reported with CONFIG_DMA_API_DEBUG.
>
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: Leon Romanovsky <leon@kernel.org>
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap f=
or explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
