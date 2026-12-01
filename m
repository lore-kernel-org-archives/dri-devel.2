Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF54606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9ToYfnh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C846110F7FB;
	Tue,  1 Dec 2026 11:26:34 +0000 (UTC)
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7486610F7FB
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
Received: by mail-dl2-f4.google.com with SMTP id
 a92af1059eb24-1b573ae2265so855143c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
 b=s9ToYfnhv6fvhsjKbLLgumUoD1jAdTnAecvd9HJ0nuLq8CtBKX5K9bS53iVoZP8z0d
 iJQ5Otkw3W7DumdHu5J/r/5Yvjz3A3Cgu3b1hl/vybQKas8+g3PgnXV+QUHPR6NSEzqH
 H7JYQFwFZdtoQ/crhUFvfPDZjXPaMlGP8sIOqG/hWWcnfc6t8Fk6H8ORgYK4QKSwymV4
 0IwscjmQYsFgo2CiuCUm/IYsZE6QnZef0ip6IhAhXhdsqupkTeWRM/q5OzMym/tvZ7fQ
 0bI/lurpNyGwCkHhgrWUUzMLvwM6NPvl3NGZPqsUIYO8bwPINtiJNvpuUhTAGTtWmwSD
 R2qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124388; x=1796729188;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
 b=YceKC76WpkVvg29ukttiG/Fe/+FI1vPxQNBHDVg7sEjdfJuZuopno5PLO4EWhgkhMU
 jLtnsEX3W11BcW0SlPaq0SrDoUkhSS8UW1Kqh/hn3uxa+I55jzoXtKZYXktdcu8vCp7K
 P2UK+Gi8Jl+omTUENJ3hPZ2ro7Ym6L6et+7l7U5WLIAEIC+O/OMC83tzTMjywu7a0iDK
 31HvSoZKegCWVuPec0rEivnbE3+G97wSvs/Gtiecp7gRC97qT5BnnYYY5Vs13FW9KSNF
 4NEXqYri/OnUM4WGJBSU+v3XFgdbmTIhXbAJza37IhIy4EJ5M6BRzr/zPWdbHCf+OUrA
 cv5g==
X-Forwarded-Encrypted: i=1;
 AL+hErGf9kKDEoBQlCZijlbVnhng1RAf85/XhSuLLciuypJ281B3ZnjfqQ3T1owOrutk113uBSqyvYYewwE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+pQjNzwRH1xFiBkOWZmJzcOgxT6vBsXwq9PF5YvXx1thQ0BCF+
 iiNKPAZYy4OuUSOlOki8v/VqAIDrFWY+A9+RY96ZZtQeeps6WTwOwRYu
X-Gm-Gg: AZFdTZco7qS4DD4V8RKVEmi1LGZv/c/6fqRqZDwin5DNuHMmZo0wViBhszZeBb9cOI9
 K2FiKaCq/D69tGT+tj73b2GsI120bH8AReMY12YFrFr7pwNd/Hu+rn/7DcipmDTvQaOlnOP0p2u
 Cup1tEUPkj8vxc4TYbVAuZy5q6J6brFT7DiWvrHuqGF7GHb/b1u4owppSSJjILtnTcrVE9qldmR
 AlXLEOeEm59VHZ7jnuoOm9QxVdi8VXacxa+pXZB5SE2Y2Y3sveXWzRGazrysvYLSkxeHo+uijMN
 VNyDYekxJV3ivkJ6pXtpsgxjfhAZ/mJM01HAYqMFkEHFtJisQPLl7uBXsIhlGOOOhtbeFQgz4oy
 tvDuWn9mI274LiZ4woNPZ1JGWOlnkQJAQ82Ykax+58GwAhjCd+2A0zT1fOAWqaOJLNAGU8CAYK5
 dPLZ3NJcWR2Dkee0nlgkikhcghewKjBGvTfnIkuJkLSiS8U2acLxEiuKfj7EKBzi0QJgX/Iwcdr
 CahRSbx7rHCR1BPy28IwoMgFrNq8lsu5jESYf6QBpOje8KTfEq72qmr/Afb/gDEfWzAyqAI1HdK
 Lgr+idUIuwZhMXysPA15otJDtHLHjJlqhHuZlWD7
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id
 a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462; 
 Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody
