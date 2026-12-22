Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE59B606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWxDP68+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EC1F10EC72;
	Tue, 22 Dec 2026 00:28:19 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B205910EA8C
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:28:12 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so1717635e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797899291; x=1798504091; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vv+MZNZ1bdTvPu+6Q7lVTMHcm75NBj8S6dEjVXf260c=;
 b=rWxDP68+FQwQHzk1rqTs0tdJ++1GYf0mK9s1c0/beQJFTwvutrXHYaX3t0tZWUjGn0
 iljVKvEDw+2fxZNVNsGzXIdUD2SJP3Kq3aXjSswh5MZj92rDl+8weNbGxBlqYFifw45e
 MrrW9C/EcZ+U1P4qop4KnbyaKTr3vmdMC2N6j3Vp2R3LZ6VxE/mR+HCOsb3VZSh6foc+
 B2591dmE2VogqqtU5e9pgADYmZaoE9dj7zNlKOM3+PKuCJxtXEqLXWW/7YNEABTUZqTj
 Dgs4yXQEUi2JfbuNEiUYiWVcLNnSXS1IZeC0zlKvzkKbH5kMrKQQO2DU0JLwqF0aIAYx
 lwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797899291; x=1798504091;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vv+MZNZ1bdTvPu+6Q7lVTMHcm75NBj8S6dEjVXf260c=;
 b=Zs4GqMdwLogXzW4GEEiUkcFeqBFy5ui1PXmlw5kMBw8FbOdh97fQ6GAA/R71z3KA85
 9s4Jstjpk1wl4BLxt+FdviYBRuUlZ3OyjTqDLyIouZiIu6pLoDcSIMBmJkFH/X3Vv/5a
 1oV8euO5jnNZ4n+TjL+J9AZkMbE92rmSdXLU1PIhhd6vClxDihkf5sFoQkJeW8LFT9Md
 ktYkyRdYcat9g2v2+5QAMWtDhHOzIv4G/5jje9LQGvBTcDdYynqgqEJhSg0kGW+FF4Pm
 sNqBOU5IvvjAISg4XmLx9b/YNCm8N83aDVLMMM2wgiNbvBsddm5wanh6jflEUxYEakKa
 W1Lw==
X-Forwarded-Encrypted: i=1;
 AL+hErEY2tywu9AtOxlD+pHKyMBvjrozmrfy8yEM6eNtaaCkkSuESFl5qdhCUmutx0jVpZ4ByZl9BsS7pdE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTMRzIN3bqNvXKnK0fhncBL7VNDaOC5QnniARx7+G4XI8jGUpg
 kcKzuRoRBZ2lLuYCBX5CXmmqFctPz4KWEa5hAtPqnC1sRMtALNICAwPJ
X-Gm-Gg: AZFdTZeoYbQltDF3SYoau7tLKCeaXBpdiBJZWjJbq+MLjsKUvTP89QZoPY8Yr3oc73B
 nfg8gCR2t2LNRlGBjVfwwuuseKyvatqg/m+rkuXBrbPtS/H/gfW881ViOzjGTK5jVzhxqL2hOhO
 7APeUnjq0fXeok8ANaFsinodniDbn1EUcck0e2MGGKnH7NcjFHAt75n1j4CqHmjgOniuIwUxiSO
 OC+2guer73BkOcSKld5VnUvfx89zphxlgqeMslM/p804e+DiHeKLa36zy9DO77E36suwEOgfTbt
 RJR9hEEI0v0oTKFfZEgSwCnHDvWqG0jn746bUfdQrQ/jyUzsgKtUGgpIPoc6+Wm7hKoFzJKId6H
 qhfDZjfhJRuqULkwxq/H1TjxJW+3ljo7u6JnHaMb+98mSi08x051QcbA4777pq/o1i4ltI+M+bc
 pBohq1FkoIbZrEgtNeoSsqmEQH8w/PJuqh59LwFCE7G8rETmfI9OJcXuBAoOQ6P9Lz6qaM9tP1G
 C7o79U1hxOFtY0JssXmAFB/BZyjuB/em880Wv+oOC+N9Q6HK5HptzY6FjNqw3EjC/aTjQ4a1S7i
 hhm7oQ+noS0T0LrRb0UowKoa50ttV8q3YHwitYXFeJevYhWsWdADJT3PsJkXmec078GKn6oR2Qq
 8zrThMaF6aPOZpXu0wH/4qJ12dgxezz0=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id
 5b1f17b1804b1-4bdcf8911b6mr6600995e9.10.1797899291036; 
 Mon, 21 Dec 2026 16:28:11 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcf88c139sm11913875e9.9.2026.12.21.16.28.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:28:10 -0800 (PST)
Date: Tue, 22 Dec 2026 02:28:09 +0200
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
Subject: Re: [PATCH 3/3] drm/panel: feixin-k101-im2ba02: Inline init sequence
Message-ID: <aynEGXh-NXlBMBcd@michalis-linux>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
 <20261221140439.916486-4-michail.tatas@gmail.com>
 <402638679fc4936743e6ae3b493f0c8907d8850f.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <402638679fc4936743e6ae3b493f0c8907d8850f.camel@iscas.ac.cn>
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

> > +	mipi_dsi_dcs_write_seq_multi(ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
> 
> Maybe it's worthful to also convert this to a dedicated function call with
> standardized command.
> 
> Thanks,
> Icenowy

Hi Icenowy,

I kept the raw write because mipi_dsi_dcs_exit_sleep_mode_multi() sends
the command without the 0x00 parameter. It probably makes no difference,
but since I don't have the hardware to test it, I matched the original
code exactly. Other drivers do the same, e.g. nt37705. I could do this
with a call to mipi_dsi_dcs_exit_sleep_mode_multi() but I would not feel
too confident with this change without testing on real hardware.

Best regards,
Michail
