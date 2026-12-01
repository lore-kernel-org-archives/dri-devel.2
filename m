Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF87606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCsRDD52
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D2C210F817;
	Tue,  1 Dec 2026 11:33:41 +0000 (UTC)
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D3B110E321
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 11:33:35 +0000 (UTC)
Received: by mail-dy2-f8.google.com with SMTP id
 5a478bee46e88-36a6ce64b95so4089060eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
 b=OCsRDD52reqZE2Gi1rWwf/EXC+AWSZXhaaM4ropnhUD8WYFBn+JOXmVZ+5gSW6fL6H
 cNNduChD4s4LQFroEOj6h3dULPoUyCsEG2Th650CUnzz0rGWQQiDTQ/CMRTwm/TKdz7m
 GiEcC+iKoZJx1h3W25agcop87Ii05D+4Zh5nUtO6OvjDWKUtG3hUnR2v8nlvH38GM3aE
 nPdQ5HcuE6tVtGyBAomMp4hzgjSyszc0uY98sPdpNUixXKrzrNd88hxb8eT51U5bDFy+
 ST8p334LYqw7YBk+5w1I3T5d1wsVNLS6mMTVJ0ivMHRnXFSCI4gPkzQp95nwA3kdUKnj
 Q51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124815; x=1796729615;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
 b=U4/CuUvVl59SMOMTjFoigR3phO9B0V8ooevg6s4c7yyNaRq5gRXnLXMp88rVmv1oLs
 RhppIFaka2qg3lS7D/wzLJ9cbL4lJMH7HXz3RDR5ANC0bquA6xm8NXU36Q/3mwRRa1rV
 Rj2xfbKHpK6sWrQwlR3hE/73Jj/6pNtV+1dh45DldVZ0wunruobxC6zK4IkKFpi8goW5
 keTvnAnYlOEC84tBUE6VWVDSw4DE5YMwg7Fvtoou9CwgKmy2EOe95uThS9smK7XHRyA/
 I0Nv06vyMrVSA8PMkkJcQ2bX+y2ahOnyGv85Qi71O/H6/nYbk54YBEudE+X/1uiuc9cH
 S8Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErFwiT7IWFPL18C6Kg2CS6zFzBKTEmPNCqhK3D0lFpAEH1lFm2quSllFeXUbBW2Gn9/UTWFEfzLCnKQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+s0soaWJETndLfGP6lV2joX38nqMM3RjyDtgG81Iks7kfFPONl
 vfRC1pWGgzH1Axs29nuztl7isFdaCGmo2OWOGZWsWLJdBo1RkILKw6Xh
X-Gm-Gg: AZFdTZc+3TI5JPjZihNePF4OYTfjylLLMnJWBQjBqJqx8bXt5kBU9OyFbZprbTpqhQl
 jqxXCO7Mbr+JRuODz40wtB5yiKli9Y1gE5qD1GQuxgHk4mPrgI+ea8juEAudCp4md7lpvH8a5wQ
 uNkaneFyhEj0MJ6AIUmXAnoGscmEQ6p/GNJ6aLcyMsjIrG5LCz6YNC/YHHR196/SH7KFAzsTwmR
 /zn3iTcektAUzZSdiIleK12TwIrklRsbuVKtr6ffWrtwpDuVV7c6x+hyaq4A8T3G4k43oK4p6ac
 eC5QtITrubxVhhi7G3Xsn6ddwg4Q0QbX3agQ/hrq+bGpGdrEqiicESL6jec3CXNedXvfwI8wDM0
 44qiuGFNk6PU/IGCgUHy+lJwgzd6dkKMSjRgGIQix/r0ERnyk7PWThHvC197c1OwbB2fjNLWq6Z
 LTJ0eHjkFhX6gPudltKWYzJ5MEjOAyhWjJZ4cx/YFUjC+LcnOarl07egleBLg2mt5aRcjpH+b2A
 nbnUw+o+4niQDSMGnVegXdOpek2RqDBOlmGveL8etDkbLBhHJ6/KuNDsd/rwvSFMKKAZYoesKsz
 ya9builO0Jm0Oj3mf0GfefSt9Wy/N6df9U7o353R
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id
 a92af1059eb24-1b556903388mr35176350c88.40.1796124814599; 
 Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody
