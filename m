Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E16B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNoS2Sxr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B0810E3FA;
	Tue, 22 Dec 2026 00:22:14 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF84710E3FA
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:22:07 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so2701935e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797898926; x=1798503726; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XJV/fLe8yb0ZjOSgYIP+O+Y/YugHicpX7eqLLvJ5sys=;
 b=eNoS2Sxrai1i+ojEOKzZbnJpPtQpFiIdcFZbpjOVOlKn320ebARJlkaNp6xZAUSOC+
 CL2cHsVebgw7VxoJmERpKEAuNftTXD2Nb/QhxSb8nKAJc092BTU/DGyaEnXm00abw3I5
 PA9iUGb0wpHfnzy7t7U4sR2me/8kTjCOafjVD4/yrsD1VAyaGdt1kNEoFeAFRzg3o60H
 018cwrqIbVTxY3sLq1EUKWdaV0tWiQOZDlZzU16CZSe+c0S3PrvirxH+UjlhFnZ+/7KC
 CRVEqx5/WzseGEtgaNgy2yO8TM+Uj1jP4omJOkIrL87iv2BKAcxArXSn7HCODwfhgCni
 Rz2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898926; x=1798503726;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XJV/fLe8yb0ZjOSgYIP+O+Y/YugHicpX7eqLLvJ5sys=;
 b=2UZb7kzI3d92LM6hFMB4dvnjhJl5jXmKsV3dUyFcDV0Te0hX7mfo8VP8TAw3u0LRSe
 YFmCP8XSoK6KObrFYaBl0O2ZJ50vyAzlBloyn6pib2ljJjnYE7TnLR2pYUYKNdFbN0QD
 GAtva8IhwQlXb50fKK8vV3IYkmEhQk7n1N+GdYtadKPckpEM7GHmo8y7S5WyuhvXtKPU
 cvuvrKL7+jTqg6UwCgTDv6IwDMTX1BFau1ki4tghmCEsm9RyHmUcHDMFEBtCMAqA5GAF
 5QZ2vTopdAZRdDD9Htr5RKqG00uP3JIqi7qyibRcd9UoPYVprGFm9QNeMovsy4B4RHVL
 5SIw==
X-Forwarded-Encrypted: i=1;
 AL+hErHCOxe4zSj5GZhUlO8ovVtmv/kOnSKtJACJ5P8n9A545XWTk4bWFe7Ur2CgYwZI1Pa78x2NQMElemM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG30O9inHmPoN6FwWCl7rRv9j5ok3Vh1vnwrWMEHFqmbepvVh25
 FonoedhprPpTomUpu9IJvNnOgbvCi8SIu2rZQbK/SI7FXrX3sHxVkbr1
X-Gm-Gg: AZFdTZeWdooEKUeiIBqeSsZcD2b/JgRumYk1IGp6DxiDrrFT0ZEZ3TYiN3pYqe50umG
 bgRv5DuhCojxUBKko0UQJH5YDTg5ccWhgWYMXUalAmM+HRfNEimd+EBQL5WIPwN60buH2VE19LH
 SO0Ao5lDC3znImeuY6J+PZuiRLkPE3JgG6PDpnbvbYy0jvyBuumUmyUnoY2k11SCa/nb6r0GL55
 6eOhstf0U93Vf2uK6F7kwWOMNyEZCCvI1r/UINHwFkQ2vY5FT6ApCgbvHArE5tOd7qTf7VSGccQ
 uj1c7bwVPo0JeTD4okjF/pbELNRqrwYPtZu08HxZFvCCdTdyxK3yfhlncpTka/19z0x1PJhJCap
 QglpYZNYVoGNXHgu4pUJ+gXtH7qAG2CTokCeos6T1zjdpS1Z1UeDsD5zPFj229tprJ3IS5bEg94
 uSKnGFQoc1mCem7DVPWFLmUibnlDFPqOwhE6rzn3C4rhI16aH0yjJWpVWDHylOC2lY5Kkp8OvXC
 2QWKatDZEfePrymq4TSiiUqE61HtwGp5AsXNoC6ZynqyQtki9Q3spze+Ou71e/46xowBre6E1j2
 UMrJubkOzgOGTkMotVABnUJNN9j+o4opMXmOanGeqncqugcvjF5IG/Q4+no1gR1PLZzAzUvvaBB
 t5q5i+HHY6g==
X-Received: by 2002:a05:600d:6504:20b0:4bd:ca55:719c with SMTP id
 5b1f17b1804b1-4bdcf85c449mr3900375e9.3.1797898925828; 
 Mon, 21 Dec 2026 16:22:05 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm259671035e9.0.2026.12.21.16.22.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:22:04 -0800 (PST)
Date: Tue, 22 Dec 2026 02:22:02 +0200
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
Message-ID: <aynCqixMmSfBTFm7@michalis-linux>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
 <20261221140439.916486-3-michail.tatas@gmail.com>
 <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <94456797a5a63946194f1a681c07163c68dbe57f.camel@iscas.ac.cn>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +	mipi_dsi_msleep(&dsi_ctx, 50);
> > +	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
> 
> Maybe this could be also converted to mipi_dsi_dcs_set_tear_on_multi .
> 
> Thanks,
> Icenowy

Hi Icenowy,

This is changed to mipi_dsi_dcs_set_tear_on_multi() in patch 3 of the
series. I put it there because it is tied to dropping timed_cmds. If
you prefer it in this patch, I can move it and send a v2.

Best regards,
Michail 
