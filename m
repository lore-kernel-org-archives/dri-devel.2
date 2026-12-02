Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A959606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=war5jjTF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC52D11214A;
	Wed,  2 Dec 2026 11:41:52 +0000 (UTC)
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97E5611214A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:41:46 +0000 (UTC)
Received: by mail-pj2-f0.google.com with SMTP id
 98e67ed59e1d1-3b094d5f1b4so2320597a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796211706; x=1796816506; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
 b=war5jjTFbqEZa/DMGep95+o2ZkLfs2yguyLwbhNMkPNgJacGsp/avBt9RSqE/wN79E
 cOjYlYi4IMQviWC18wIIQb6ckoN44cri8hwbKdnH9SPLs8w7OrMiLvLzgkEofLmv6tNc
 ssfKipK0NRxsqkKpIzkh4J7abpeEJisIcB3rzDBC/uVV7dLwDZHiAw3c+TQJvih/ZsMA
 MpWA7roJBES16oIV/3HbUUjybixBFD+0Pynr5WDq/eKEeKyAI83vR8QneRFifTu6L78M
 h3/NKBfJepzR8lvazYbNjki+gAzHFWZ3388naT7k9b72X1uzpzec4ikr8ZrV6w5zx8Pl
 R78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796211706; x=1796816506;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
 b=e2vciqWCxZvxfxMlsQGaWbLnp8JwbV6TR3n1pnl2WcxhhRQG8Z4YBFvJteojH9uUEm
 YcVD7PkcVNrjjyi+6zhe2T0Ee6Q3UBLKPv8sQkBVZHYfsBOLT1kHiGyFgspjAFO1t0dE
 q6bphTOUpAHQABXMSO7Bg36gYDh66mpveTz/INy7QJust/6pajxk+op31ubSl840wmlq
 h+aUzfn0pp4YpCqfeU6RBXdfuYAZ+fA6/U4bX88biUjOe37sgxvue0h6RuYoppo/sBN1
 uxE5dJhZCLBGSTll3KG0co8d59DDjWxEPvJVo5UdrCtgajW2t3kLP4MSMPA9GYYDrMOS
 FqKg==
X-Forwarded-Encrypted: i=1;
 AL+hErEUGcE3JEphxROLmles8NS/iBu2A0Y4BxcCovZXOe7RTq19AuyS2Jc/arhOWeqS3HCR4UrnVtGJaoY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9mQgehjNXLRLY6yuYMl2Rxhj6MbssbD9hV8Hv6b8s9p0ksWhhb
 XDleKy9lhypuIg+/d0nR5b8DgoX2Ze4A9+UoQSdmDC4/ONOVAQpbnP4y
X-Gm-Gg: AZFdTZeHaSu9qHpEfjxKtzyiUSGMjE6zFftex9xF7V4284zTKt1snpt70udiXgEOfOY
 8BU6hVtQyQDqkomh87EJ+75VCvLP1gWkDrE2yiKQWRZ3rWSti4EdAz5OJ9UapFRom/6ewFbTlfE
 1DlXZKiHxq/UgPjC0rN5szY6Q5Zvf9Yk1htpzinMyw7MNT82qDriuEwAyx2PT7HNHw6mn43DtW3
 EmsLZxMeYNb1jmgYxYOJsNqCiwiI4SrFXOngxKtDxmS6+J7mFmO+6K2B2s3dPoFVQaLM0u8IDv3
 f6uO8nx0GjHjfkup0Wk9ECPIOnVHE0CqT0cMfOsEq1HI83doevgtt+QFWkQkQf2y+tb0ZTVGsV5
 W7cnO+FvNI1a3cpu7vJG4wCyYrAQ4G94gvtjcG2SPfd4X4PDLb78QaUuwCaPowB2XsJ7nAc6Tb7
 QpL1iEbvwz9Yqv+4CMdeN9frs/eDl3fGo8y2jk0S5X9Smzx51EcP/BccakB3rw7Usq+BxBBBILt
 ARJgVnFzZjG9KZdMoSXeVtyBmrvlluxHy6bnQHS9QZPV7Vcl+MAb278lAtSoWOPWQT4ZuPaOU2l
 jZwaGQtJoCvLvQh96StO25dc/owscq+11AcueWAtqbPi2lE9eqfsRbVxzPNxUg==
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id
 98e67ed59e1d1-3b4d00bd2cemr30988086a91.51.1796211706077; 
 Wed, 02 Dec 2026 03:41:46 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::2032])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b8c2fcesm23931138a91.4.2026.12.02.03.41.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:41:45 -0800 (PST)
Date: Wed, 02 Dec 2026 19:41:37 +0800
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
Message-ID: <98410ce2-7a6f-4645-9081-6dbf41da0164@gmail.com>
In-Reply-To: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
 <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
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

Hi Encrow and all,

On Tue, 01 Dec 2026 19:33:30 +0800, Cody Kang wrote:
> I tried your reproducer on the two monitors I have and cannot
> reproduce it. I would be happy to talk with you off the list, to get
> your logs and to send you a fix to test.

A follow-up for the list. With logs Encrow sent me today, I think the root
cause is clear: when the ViewSonic VX2762-4K-MHDU wakes from standby it
drops HPD for about 1.4 s right after link training starts. The driver
does not start AUX transfers while HPD is low, so the training fails.

I proposed a solution of waiting for HPD 2 seconds (maximum) and train
again in this case. Encrow tested the change on his four monitors, result
pass, no regression, including that ViewSonic one.

Here is a chart of what is observed on ViewSonic with this proposed fix
(not to scale). The first two rows are a monitor without the issue
(majority), to compare:

ms          0       28  30                       1438       1647  1653
            |       |   |                        |          |     |

HPD         ____________________________________________________________
(majority)                      high all the time

driver      enable  trains  video on (about 50 ms)
(with fix)

HPD         ____________                          ______________________
(ViewSonic)             |________________________|
                              low for 1.4 s

driver      enable  trains, fails  waits for HPD   trains again   video on
(with fix)

For a monitor that keeps HPD high the fix adds no time: the wait returns
at once and the enable takes about 50 ms, as the second row shows.

Thanks Encrow for the report and the testing.

Cody
