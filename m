Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF1606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME+fXiD8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03BB210E029;
	Tue,  1 Dec 2026 03:49:57 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30A5E10E029
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:49:51 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-5495d549924so118066071cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:49:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096990; cv=none;
 d=google.com; s=arc-20260327;
 b=ZzZ+ovMv5L0xaJj9u4laZS5HnwaTEPGSr1CaUw4t4hNSGWoT/ItR1NFAmFPtkehsJr
 BPgjvwL52A7MiiONxfRhHp+KbruIa0rSEAN5twlkz7B2jz/Sf8kCxW0+FGlXmcc7GYFt
 DgP/kzDAjRXSFxKjmcNcgPCENkSVS9F4tSZB4EY2a0bVCsRsdrqX7KOcJraYuXttHAtN
 GW9C3Yt9wkLYHRmCOvCA1oQh2um3FgcFWmH6Vyu+yd54JePsPHcHIDMSiWTc67NPgTrM
 hMzuDG31rCtD+D4Vai3tFKvKzj7VudfF3For+DRVTLmcGhGG5xkBednHkVYCfY+e2Ysk
 6AYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
 fh=QNI0Y9OomeQEG3sL2/BMlTyGg1SE905pedLRIPpzzcU=;
 b=gcA5OJK55Q1fA4EkbHKc8BuhYZY7KbmQAMSzkRCf7rfHyPC4PLYpRSKGKBpTGYIYIF
 2Gm0soXvM69i4d4to7Q7u7/i05e/0eFqJYYpOMJUk+HMyz1meFX16s4sa8aRhzMe0A5J
 6XPTwOXwX3Z0bo2QPrXP0QWZhX10QFzt+rgBzo1/ndKKC0ikhXEheVA5PHbVdQXkfMG/
 KxL2wQibdkQQB9qsWd+RM9oT8KVcf6fPKy+VsAfQQj5go8r9RnTmDd0/LeLb7uwsU6Jf
 y2fMGsIkDK+CW2DRMSKanfjJKxPVrqbE7ZukHeOfqmfqieegUDX6b5tNM1smyXQDPSMW
 sgMg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096990; x=1796701790; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
 b=ME+fXiD8NUodl7WYfUuUY1+RClSowWV0OmHh8zBgklyTKGTFbn39jXMM8qJUfclg15
 pWAo15k61/Cpa5Ie3Rjwh1Ftk5GF5HmJHslhbnrhiZ8txW2JibonsZb1QZlvtakdlYJ/
 SkDSGjE+q1nSeZgNBzo+ns4kxEoQ1f66LHwOH3xV+6/KlbOvWUnd8DIIZOSOiLGlJGBb
 gxf9BKM82lNbTD/e1Ya5KsxQIitx1OLRQOkUDgoFB+FGW/UHkigh7/4iq6pS0KJhwIPo
 1rDEeedtn3zJFT5axlLTY3L9VWbnDDjbW47hKcUvmgsLevo9OOv3GAizTtSoTPBrijhm
 3l2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096990; x=1796701790;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
 b=czDdhD916Q4+cA31rETtAM50sVGPc9jIB+aeVe7XH0rTIFC6kTESrpuH5ONh6cY8lD
 lQylxnlGk+d4eJvybrzvnh+7D0NkNnsdmrU+VXJtNHTF8Jpt9IeJtAw8lFjAEfwxa3OG
 jaDxNORk781h/vR9CeW8+3T7+AzOghwRgWlIP3X6zJCo4k54hlgZUp7O+bqFcOr400hp
 1S1QgKVUbvz6vE6G9dQ/HkNoIXxkrezAVjfr80qFKMrF6/4ZH3jv0mWC4tBVhVzIJ8nv
 1d0AQRcYucLx0shswlCsLBhU1tGQboruREXxROlJ3U9yTfpbpyq/pxFXMNTiypzxpg3j
 Rw2A==
X-Gm-Message-State: APuU4Z8boasKSJjqm+JAEzsIhZfPko7sTqcmrv63NfgATtkHmpJvy3gH
 9HA1B17ZB6NJDD3VTvdxDUJzoaCrZNl6mRAlq6okx++wlv2Z9GgsAKbDU8DWB5cT/qveEh+z2Pu
 a0iCBgl625okl+UQYJVB5W6tjPlhf1p8=
X-Gm-Gg: AZFdTZdMWbSLfw/g9RCt3K8c1Ktgi5Anm5aR1lGzY389u6kGOJ2AQjwgaHpizDq5cbY
 Yf5jkZv8zt7dzRxg7GFOtUNu43YSiNe44K4JEVtPkYUVLtmkyfMu+YksqikxtGr07tztqF+i9Hk
 JPQalfK0eSkvVsgGIlquydlFwILrA5otI38v5cGgafiDtdjsH0jJEn2Dy5+s/DP+d6DkTA08nrx
 Q3QfI8MGQq659tZB08ODjJv/ftCkmftnCLP50V9CrCuCWt4NGgi7814tUWQ+fDvhMt7uqYFR7Cv
 DiRX8cvu4rCMZPJD0uWpXZxXi7R98MfWChRtN0qUoTVlB1vjzWh8JABY0mIG22IfYBETjM7R85n
 wrUa1sAAP20Yx7q+BdV8WBXTJg68Q/an5JRHdf1xG7uK1aFF5Vue+k1Mxn0KCZMeeGM4OgxU0Yf
 5D6H4uDoiAFtRes/DsayFoXg==
X-Received: by 2002:a05:622a:5916:b0:536:5004:6347 with SMTP id
 d75a77b69052e-55d769e11c6mr651794931cf.25.1796096990005; Mon, 30 Nov 2026
 19:49:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130224525.188618-1-lyude.paul@maintainer.cc>
In-Reply-To: <20261130224525.188618-1-lyude.paul@maintainer.cc>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 13:49:38 +1000
X-Gm-Features: Aa3M54oaNW_NliOALc7IwlUNBqBOG-vfiQMMw8MKjYgfHyz1DT0lzoZ5YxGR_YM
Message-ID: <CAPM=9twjcT-eZpfSoZP_2Z+Nsbr+Zfmu2OW+SUSH=5Y+zuJ_PA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: Update my email in MAINTAINERS
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 08:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> I'm not using my Red Hat email for patch submission or review anymore, so
> let's update this now that my maintainer.cc address is finally working.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>

Reviewed-by: Dave Airlie <airlied@redhat.com>
> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0afa391498d0e..9965093264303 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8574,7 +8574,7 @@ F:        Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
>  F:     drivers/gpu/drm/panel/panel-novatek-nt51021.c
>
>  DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
> -M:     Lyude Paul <lyude@redhat.com>
> +M:     Lyude Paul <lyude.paul@maintainer.cc>
>  M:     Danilo Krummrich <dakr@kernel.org>
>  L:     dri-devel@lists.freedesktop.org
>  L:     nouveau@lists.freedesktop.org
>
> base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66

> --
> 2.56.1
>
