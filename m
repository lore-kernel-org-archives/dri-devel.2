Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4E7606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kmMNAJCN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F9C510FF9B;
	Wed,  9 Dec 2026 07:14:14 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA6410FFB2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:14:08 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so374888b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796800448; x=1797405248;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jgwWYILFYXXCE3onEX+8sTH0EfgdH+P/re02hhns+hE=;
 b=kmMNAJCNP7LjyHP803y2bvSVQyx5DPYUjZtDNTzHjlvH1SM2MWHpqbMbJfGgfoqQtp
 DzFPtCB5HI8/5w0sZ122cKlqkFTLPfoGN1UJaWrWTyxaIuqnopW5nvqtvcCos8xd8xMq
 Ub9rBos0Sw88xKRXABekS60y/wBKGrDpPqkOQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800448; x=1797405248;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jgwWYILFYXXCE3onEX+8sTH0EfgdH+P/re02hhns+hE=;
 b=o+XygU92eFntfd0RhkrOmTIKimCD5TCFKeZg/XIfy/VxRpQ8HPP5JgtxZmrIOW9bLv
 64rpsreWOMCBS+3FUPjl0naN8HogLhxnSIe+fYIGaAxJmoRGTIlt8pvwwhevXfb2JEzW
 BH4groESkgC6c3e7CyjZqdoO7OW2yIFFQ3xI1rssd/6Eh0iAg2Xl6Q+u68PKAsIP/sZG
 l8toYsUqnLDSCrOpiK5SSELPuV68rMuOBwWhDNwBlX+qdEzSJHMoP3FkQF4KPJ7ST0jQ
 yWuBvREIElKMWapdPUGsHOopsjShUpdp02Vp5Lks4fyCKsB6kgVSCZxKRmrdAWSBWPhG
 7+oA==
X-Forwarded-Encrypted: i=1;
 AL+hErGh61et7eovkYgXNWO1vWQ2kxbdOeD6D7xlQI3Nk/a+TOiS7hAoBptvH67av8k2MRKIWYfkrMSwuSI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/nLkTfcoJ00Uij6B2VrEkRHeDtR/uSCmaMswHVEgFSgEqMzu9
 f8tm7mD+gsaisL+y1uxU/IVzvTwobgOWHnWs+WRSClzzaceV0qM7c8Thm7yjRapZi0YddbsGZjf
 nm/LBhg==
X-Gm-Gg: AZFdTZdZq6AceC1b/p9ftPp2dngEKnY/MCraNW2NlS28wKD0kjcVMkB02ES8DkbGNeC
 y1dBQUzfWVmoI8IYYFIyyB5wuGf7ss6R1oOvOvS6v1hISGV2GvjGAK8G5KPeCxXbxCjSh9HMG1u
 9fZHA/aznWRCLZ8Uyj0xlfEiK63KhnRjD8z77YT4Ki/1LNzuS+YvQdXwJG3MtEb5/ILU8JDjsHL
 YR/ElbRTRo1QIBthhV9mmdSLuC7C58eufBEUEg6zMW5edf2HYqLWw0xyi/0Nmomcun/YQ8Sa6Gx
 4IqhkChCypPmS/RjjTSEdTDdxduCbCyI3OPX/HLdaU4CPEbncqYEZBTml0jRYyw/9zmSRKL28we
 fBC+HVzn8wbsMDnx56bE2k9HlUwQNPAOGmU1XBg7Tpox7Osxfw7tSzKfDT0JhF9RV1M1x8VVtDC
 JtI3w3aLntPwwkyDOsIURbYSruF7DOKVrZrdrh5bl/RhVHZ37py8u3jBKHpqpdYAS22s63WSxvq
 idH0HuDUWIekt5F2rtRZl4DJ1PLKNkUGoaBZlJJxwLyMqzGhxNxNjBimV2Z4v7faSr5S5HilPBD
 93t4qkGsm+HD9cYVw1+nKJSFfwxFtNaadZ0i6WEgMQdcTpNbredfe7E8YE9CPyXuIxuJeUriA1i
 1tZ8NfueoBY0=
X-Received: by 2002:a05:6a00:140d:b0:878:34d7:697b with SMTP id
 d2e1a72fcca58-8e5000aa19fmr2128436b3a.41.1796800447878; 
 Tue, 08 Dec 2026 23:14:07 -0800 (PST)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com.
 [74.125.82.179]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fb7ba51esm1096004b3a.28.2026.12.08.23.14.06
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:14:07 -0800 (PST)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38747f42472so829016eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:14:06 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHZ0IWTSWi5SiCAO7Ha0wyG0AlyNijBc8pLmJdWGa+Be7J9jRkc6edpGNNIdbS2YxEZ/7c/SXvG7LM=@lists.freedesktop.org
X-Received: by 2002:a05:693c:8202:b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-389bc393a52mr1920318eec.29.1796800445188; Tue, 08 Dec 2026
 23:14:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116023740.2257699-1-anx-upstream@analogixsemi.com.cn>
In-Reply-To: <20261116023740.2257699-1-anx-upstream@analogixsemi.com.cn>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 9 Dec 2026 15:13:27 +0800
X-Gmail-Original-Message-ID: <CAC=S1njUuLqnA7CH=0jOsxzCU1D0LrLgUfGXRqra1V0_rPmNmQ@mail.gmail.com>
X-Gm-Features: Aa3M54oyGs_p3YikL85EftrFjQLZKsfSdScaM5peRI8CBBi3rDixcDUufS2vobk
Message-ID: <CAC=S1njUuLqnA7CH=0jOsxzCU1D0LrLgUfGXRqra1V0_rPmNmQ@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: anx7625: switch to drm_edid_read_custom()
To: Xin Ji <anx-upstream@analogixsemi.com.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 bliang@analogixsemi.com, qwen@analogixsemi.com, Xin Ji <xji@analogixsemi.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 10:38=E2=80=AFAM Xin Ji
<anx-upstream@analogixsemi.com.cn> wrote:
>
> From: Xin Ji <xji@analogixsemi.com>
>
> Currently, sp_tx_get_edid_block() only reads the base block extension
> count at 0x7e and ignores CTA-861 HF-EEODB overrides in block 1. On
> displays using HF-EEODB, the driver only reads 2 blocks, which
> drm_edid_valid() then rejects due to the size mismatch.
> Switch to drm_edid_read_custom() with a per-block read callback so DRM
> core handles block count discovery (including HF-EEODB and >4 blocks)
> and validation automatically.
>
> Signed-off-by: Xin Ji <xji@analogixsemi.com>
> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 172 +++++-----------------
>  drivers/gpu/drm/bridge/analogix/anx7625.h |   4 -
>  2 files changed, 33 insertions(+), 143 deletions(-)

Tested on a ChromeOS MT8196-based product using ANX7625.

Reviewed-by: Fei Shao <fshao@chromium.org>
Tested-by: Fei Shao <fshao@chromium.org>
