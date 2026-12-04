Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D566C606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=p7PmaeQ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4798A10E691;
	Fri,  4 Dec 2026 10:14:30 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 426A410E68C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796379261;
 bh=DHjcrb/8fyoQLafkgtCdSGdvUkrB7dFlnQBo2kqxPkc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=p7PmaeQ9xf8vvAIq0ivBUgqe+xJDEvxwMSTlVtIIlo1ljCbXqC7S8kRL7oGDI+0EW
 C+lJ8AVZvpANnhcOT0TdiShax6+dBdKGgf0s6aPKVvv0+r1OREYZ/h+5JgppIQ/PqR
 vRlOMmzgQrYzhWwrpj649uO5HoKvWKve6QjSDCX4idtz/L8pngBpE/sCnXG9KFBW0R
 IATt+/pCtI/HuuIiRo+R+/TRJmgy8+7JanN1gi2Y0raVMWa0X9lGmMHXDZuoo1HEC3
 zM4b0Dw4xq2MUDva724SjQh6C6bwHuPgjoP+9X5zkSunQQnD2/rQsAmswS7HE3uL75
 2aU06agt4fQQA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id A26F317E03CC;
 Fri, 04 Dec 2026 11:14:21 +0100 (CET)
Message-ID: <4b068df3-f632-466e-9318-f1aaac24fe55@collabora.com>
Date: Fri, 4 Dec 2026 12:14:21 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: guard Linux-specific headers behind check in
 drm_mode.h
To: Simon Ser <contact@emersion.fr>, dri-devel@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>,
 =?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>,
 Daniel Stone <daniels@collabora.com>
References: <20261025113946.111649-1-contact@emersion.fr>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261025113946.111649-1-contact@emersion.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/25/26 1:39 PM, Simon Ser wrote:
> Non-Linux systems (e.g. FreeBSD) ship drm_mode.h but don't have
> Linux headers. This causes build failures [1].
> 
> Guard Linux-specific header #include behind Linux checks (kernel
> and user-space). The macros depending on these headers are not
> usable, but this at least unblocks libdrm upgrades. A future
> patch may re-implement the required macros.
> 
> [1]: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/462#note_3473512
> 
> Signed-off-by: Simon Ser <contact@emersion.fr>
> Fixes: 4c684596cde4 ("drm: Add CRTC background color property")
> Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> Cc: Matt Roper <matthew.d.roper@intel.com>
> Cc: Nícolas F. R. A. Prado <nfraprado@collabora.com>
> Cc: Daniel Stone <daniels@collabora.com>
> ---
>  include/uapi/drm/drm_mode.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/include/uapi/drm/drm_mode.h b/include/uapi/drm/drm_mode.h
> index ed1a660a3dfd..b0e3d8c4df9f 100644
> --- a/include/uapi/drm/drm_mode.h
> +++ b/include/uapi/drm/drm_mode.h
> @@ -10,8 +10,10 @@
>  #ifndef _DRM_MODE_H
>  #define _DRM_MODE_H
>  
> +#if defined(__KERNEL__) || defined(__linux__)
>  #include <linux/bits.h>
>  #include <linux/const.h>
> +#endif
>  
>  #include "drm.h"

LGTM.

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
