Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271A2606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2yAuBGs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 931EA892A6;
	Mon, 14 Dec 2026 14:12:10 +0000 (UTC)
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com
 [209.85.167.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3408F892A6
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:12:04 +0000 (UTC)
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso3184901e87.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797257522; x=1797862322; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OqUIaZZeBiaZS49bzb6L7zdkTzKldhrxgUxme708oDA=;
 b=Z2yAuBGsiGWp9UT/PvR/lsG4bzzEg0ujteyF3+bWHvMHQAaOQrEqwUVgh0grop77yh
 wZzDcfUy3JbjOTmw53datIQEoqgC/aN+S78OKjaaEjS91383i31awuZ3THKsktUvWxOZ
 xdYNq0AJf7zY60opb34ezQR2HySzAXtUBmiFb0qkfqxz8WAHPC37JGB+NzIwuJv6yY38
 CWJDlQCVImWTa8KZedqmh1i+q49llOkt41EtMmEZsrAv8hyRzKHhVkjP61KsoXWWiT9O
 JA9nMXpH/N1C2IwDPgvprGi3jJWPd0TfRP5CBPmMMWdT1pp5r4n8ZOEwKajDNA6K5IrP
 ZB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797257522; x=1797862322;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OqUIaZZeBiaZS49bzb6L7zdkTzKldhrxgUxme708oDA=;
 b=0orNSFEecjLwApNd9hkIEnZxqIUp3nfVepl+hTjv8L8VovFqOBy7UR3sbZeHmK1bmd
 GVX7eAbCrZhL8+Yf5eNVRmXhbSxFU3u79VC/3uy8XqBE31dbfvT8zBQQGeT7wJyRefLY
 7qCivhIr6qmih8IdmPHru0ctsFN9CTu7GDxp32btHY4sF/3Gy160TJBhhtFX0CxiX/Oz
 LspziyeJmlWPHuK52KaimYbiDPEl++Yu+u+kg64f95QcAta0HVfI6cY90cZGCZPajTLI
 dYKzaGXGPVh+kNyqS7fBuzB2mqmuDQk6xyC7TACNhUYIG1ZaagYEn5WZ1gF8KGw3qiaM
 9PXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFu20wghEzPHCdW3i1BYlD21q0ZKxUaEhuOwYVvlSuyQhUQ66mK42b7pDz/YuA73RWIvPhunc30s9A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrpUKB+KBeru25hO7fd5fT2xwfKzXZY6EG2rQ+J8zd7vdzAQCv
 0CWiqYRhPMD0xyK0vZXp4PBpzYoKy+94I5ZIYihw50GCCNkd9Wdtctk+
X-Gm-Gg: AZFdTZfK4Mn25yTNcDnuIJGheyGeUKFIdeT+HSxzg1vZNs9x98FUmJLCct9e65A8jRv
 XvgQqt+xHi/ypT8OzA1XRFGSss3XuCiH5zgWwcN2ynK6oJzlVAAZqjuQQB0lmcaKUS7XlD4Y8Sk
 YPfKXykGJRT2g7kkMl+xM4V/GNWOPXTPlyUpifJkDeh4RlmAs81E98NdNsIWOr4+CnT9Yhjp/7Y
 sZA/A+AfYCxvK1F11ameWZ8235o1R0IfcGLxoPBJ0wJ/WEvfO5XgmkXe7FSYcr6JSJflv1McUqi
 LGlfBKKPB+pSqSpSsNp9d3KHF/vwgHZhpyRt/cH3EYGuaQmOniQPbk/WjSl/cY6Yhmrg9n1X2+h
 3zPLYOgZWjQGdUn2NKD5v5qsqnSAU5xTSFSG+sgwTWvpJ9AkqoL3tvKPv1xk7Ijk0/hGdT1INbE
 uZl8vGE2LF7ybFO3TTXDfieKMwrrOp1JOMhfaOoODVbsFKm9phjZk/LzE6IIYzKRLv4QVsPFDe0
 sszBycboXXbFiO1WOhFGmGdVHFDCq2l98o6xwfEa/Tmd8REQAbyOlqoCOLxna3ePopZsYsYmjvx
 nben9+MLuKzQxyPZsErf/1D2DsCZsHFOvCWIm8wBK2gVXH+Sbz9ouuMmjiAx/PUjlx+YjZTJRUl
 gw7H1r6cqWq5+YoEL8uKJwNESGzWA8f09WvqIekJXEDgCvMULPZPeQS46RmMlMayc6YDa5CsvrK
 g00lfV/dcpN7fSDA2FHAsRB3IKQUG7bQnL2y3VMyVQ5lgFm9Ex/Ozl
X-Received: by 2002:a05:6512:230a:b0:5c3:9e8c:3f7d with SMTP id
 2adb3069b0e04-5c51897cf65mr1628405e87.55.1797257522154; 
 Mon, 14 Dec 2026 06:12:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b5bebf9e04sm11300801fa.6.2026.12.14.06.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:12:01 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Douglas Anderson <dianders@chromium.org>, dri-devel@lists.freedesktop.org,
 phone-devel@vger.kernel.org
Subject: Re: [PATCH] drm/panel: novatek-nt36672a: Make use of
 prepare_prev_first
Date: Mon, 14 Dec 2026 16:11:44 +0200
Message-ID: <20261214141144.81485-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
References: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 00:46:03 +0300, Alexey Minnekhanov wrote:
> The DSI link must be powered up to let panel driver to talk to the panel
> during prepare() callback execution. Set the prepare_prev_first flag to
> guarantee this. Errors without this patch look like:
>
> sending dcs data ff 22 failed: -22

Tested on the Lenovo S5 Pro (SDM636, Tianma NT36672A panel), with the
driver from next-20261211 built as a module for a 7.3 kernel. The S5 Pro
panel entry is not upstream yet; I will post it shortly.

Without this patch the first init command fails as above. With it the
panel comes up, and three screen off/on cycles went through with no DSI
errors.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Lenovo S5 Pro
