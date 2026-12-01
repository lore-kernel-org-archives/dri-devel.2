Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7501D606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZVtTHPQk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E289010E324;
	Tue,  1 Dec 2026 13:55:53 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A77AB10E9BB
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796133346;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
 b=ZVtTHPQk/wI/W/bFRtpwJ5NiX1LPXKVQzAoIVtiA33yzg7PJ3QHZwgSyNjpV0OvgFHIBpR
 dbsJKjhWR+emlse86IhMI/8HkId4qC79immh5DbIr97/zv7qBCGmkKxV2Bp299kh83A2qq
 qB2bNyGCTS70EnOJOcGYGeycLj2rq14=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-RX-O59-zPW6K6EJERxLr8g-1; Tue, 1 Dec 2026 13:55:44 +0000
X-MC-Unique: RX-O59-zPW6K6EJERxLr8g-1
X-Mimecast-MFC-AGG-ID: RX-O59-zPW6K6EJERxLr8g_1796133343
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e4d1e29f3so9922315f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:55:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133343; x=1796738143;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HuUVWA9+Ax0dbEUq18bHbd0q9cc1KIFTBaL2mR804BQ=;
 b=BiSlzZVoBvTm+VRn2pjOpzdjyoLqCmEdmUHgEq5VnzbvEYuorCWslgO0KpyY8aK6E8
 oLnhSkrJGtfLNuL7ld/CxmmUZbF6DFd6IU3dzV2hqXUKUhCVZ3I7hxlZ3/TreMvCwuVx
 vwifsdoL9tGB/G6mNCan9AMrfM0KqdxZUta+LOkis/WhupKOzOfJL7G3Oawna8s62JAc
 o2vJmeRGDliriCJzjtk/5gxaFOZ9z+Q1uoqC34mk/JtTmRGagKYxKYKbMHLk/e6itgIc
 0F0FS4DZKNUKocF4AsbxUEfjXfASXzAznEmOw5CxGbQhQS0by3WPQu3mRuYrSsmqyEVK
 VlvA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsLvLgBkYDhNfaEpzvsu4eFyZOHD1qPeCyVEEw1j0ph2ghHIybTm82776gT9wfC4KPbNgGQk3wGTg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+vNJHOR6XDMfYzPVH7swvdrdHdLq33aJLoVnlqEssU6IUH/e7/
 7Coq1KE420fTITBAByKTeBFS42ag3IowfTW7z6FwyzBmA5KqUckSpeeDMaiE0Ozo3vs6dvjGFS/
 Gmxcj12FcRDiMRmgQHGrzh/hYNv6XdDxAoT/PRX9bXiD4ZSNFoPPP1+kQgtZMCfASdz57TA==
X-Gm-Gg: AZFdTZcFjywGchzB1LyZsF3ExtTDRlOu7wYpfKuq7jSya42ZJo3m44J8v0ZlMRkWEwX
 pOPszTLAzOXSVi4HHm4oaaFiQ+JzZVXz8YCDiYNfDP1/WDBvHqH87o8SIvfEUm2vhvdcDLl8Q0Z
 co1hZsJMsoo+dAuv91KG0lS2Nl7xFy97M3ArxAPdOo9NU5uYd4keqNLsdabAzOBC92nrSv5fOnM
 bpbI+TaxqBXM5A6iJs7RD6e45R75Dq/mr5ATEoneVKySnTgKrDMOROUvfsHZu7enijaUuyh7pK7
 ZS2uibXF8h8rFkB0Niy8eijK9m09ZA+CQ3vdTSLLv3wZmSB1LnSdJTH9OsEdV7GVecNbkVnvsW1
 40m8LgJRuAJQNkCUNI4jC9U3RLzGVtMe0Jje5SZqTYUaQuDggB7vUsjML1CVxGLQaZhPnHRy7N7
 5NyaHxvEB7IGR+9yegSyRO6q1VeJsYOChmXBDHT/g=
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id
 ffacd0b85a97d-4abaac57bf5mr68286654f8f.3.1796133342828; 
 Tue, 01 Dec 2026 05:55:42 -0800 (PST)
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id
 ffacd0b85a97d-4abaac57bf5mr68286578f8f.3.1796133342184; 
 Tue, 01 Dec 2026 05:55:42 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm73317503f8f.8.2026.12.01.05.55.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:55:41 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 1/5] drm/verisilicon: disable the output before
 enabling it
In-Reply-To: <20261118153448.375639-2-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-2-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:55:40 +0100
Message-ID: <xlv133shqf4z.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ICklHevMhyg6Lt6u0Ak7zV_THNocJQvFIcMZFrFROzU_1796133343
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

Hello,

> When either of the RUNNING bits are set, change to some timing
> parameters won't take effect.
>
> This will lead to failure of the first modeset done by the kernel, if
> the bootloader sets a different mode and keeps the display running
> before it.
>
> Flip these RUNNING bits off before setting it on to fix this problem.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/gpu/drm/verisilicon/vs_bridge.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/verisilicon/vs_bridge.c
> index 3a5091c0ac2c0..c9b1422be16d9 100644
> --- a/drivers/gpu/drm/verisilicon/vs_bridge.c
> +++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
> @@ -162,6 +162,14 @@ static void vs_bridge_enable_common(struct vs_crtc *crtc,
>  			VSDC_DISP_PANEL_CONFIG_DE_EN |
>  			VSDC_DISP_PANEL_CONFIG_DAT_EN |
>  			VSDC_DISP_PANEL_CONFIG_CLK_EN);
> +
> +	/* Disable it first to prevent stale hardware state */
> +	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_START,
> +			  VSDC_DISP_PANEL_START_MULTI_DISP_SYNC |
> +			  VSDC_DISP_PANEL_START_RUNNING(output));
> +	regmap_clear_bits(dc->regs, VSDC_DISP_PANEL_CONFIG(output),
> +			  VSDC_DISP_PANEL_CONFIG_RUNNING);
> +

I'm not familiar with this hardware but the patch seems to be doing what
is mentioned in the commit message.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
